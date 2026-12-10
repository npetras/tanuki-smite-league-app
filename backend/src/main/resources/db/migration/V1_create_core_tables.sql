-- top level league models
CREATE TABLE seasons (
    id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(32) NOT NULL UNIQUE,
    start_date DATE NOT NULL,
    end_date DATE,
    
    CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE league_divisions (
    name VARCHAR(20) NOT NULL UNIQUE
);

INSERT INTO league_divisions (name) 
VALUES ('HARPY'), ('LOWER'), ('MIDDLE'), ('UPPER');

-- player models
CREATE TABLE players (
    id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    smite_username VARCHAR(32) NOT NULL UNIQUE,
    discord_user_id VARCHAR(32) UNIQUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE player_roles (
    name VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE roster_statuses (
    name VARCHAR(20) NOT NULL UNIQUE
);

INSERT INTO player_roles (name) 
VALUES ('SOLO'), ('JUNGLE'), ('MIDDLE'), ('SUPPORT'), ('CARRY');

INSERT INTO roster_statuses(name)
VALUES ('STARTER'), ('SUBSTITUTE');


-- team models
CREATE TABLE teams (
    id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(32) NOT NULL,
    season_id SMALLINT NOT NULL REFERENCES seasons(id),
    division VARCHAR(20) NOT NULL REFERENCES league_divisions(name),

    UNIQUE(name, season_id, division),
    UNIQUE(id, season_id, division)
);

CREATE TABLE team_rosters (
    id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    player_id SMALLINT NOT NULL REFERENCES players(id),
    team_id SMALLINT NOT NULL REFERENCES teams(id),
    player_main_role VARCHAR(20) REFERENCES player_roles(name),
    roster_status VARCHAR(20) REFERENCES roster_statuses(name),

    joined_at DATE NOT NULL,
    left_at DATE,

    CHECK (left_at IS NULL OR left_at >= joined_at)
);

CREATE INDEX idx_rosters_player
    ON team_rosters(player_id);

CREATE INDEX idx_rosters_team
    ON team_rosters(team_id);

CREATE UNIQUE INDEX idx_player_active_team
    ON team_rosters(player_id)
    WHERE left_at IS NULL;

CREATE UNIQUE INDEX idx_player_team_roster
    ON team_rosters(player_id, team_id, joined_at);

-- statistics models

CREATE TABLE match_types (
    name VARCHAR(20) NOT NULL UNIQUE
);

INSERT INTO match_types (name)
VALUES ('LEAGUE'), ('TOURNAMENT');

CREATE TABLE matches (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    
    season_id SMALLINT NOT NULL REFERENCES seasons(id),
    division VARCHAR(20) NOT NULL REFERENCES league_divisions(name),
    match_type VARCHAR(20) REFERENCES match_types(name),
    
    home_team_id SMALLINT NOT NULL,
    away_team_id SMALLINT NOT NULL,

    FOREIGN KEY (home_team_id, season_id, division)
        REFERENCES teams(id, season_id, division),

    FOREIGN KEY (away_team_id, season_id, division)
        REFERENCES teams(id, season_id, division),
    
    home_team_score SMALLINT,
    away_team_score SMALLINT,

    played_at TIMESTAMPTZ,

    CHECK (home_team_score IS NULL OR home_team_score >= 0),
    CHECK (away_team_score IS NULL OR away_team_score >= 0),
    CHECK (home_team_id <> away_team_id)
);

CREATE table match_games (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    match_id INT NOT NULL REFERENCES matches(id),
    game_number SMALLINT NOT NULL,

    UNIQUE (match_id, game_number),
    CHECK (game_number > 0)
);

CREATE TABLE gods (
    id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(25) NOT NULL UNIQUE
);


CREATE TABLE player_stats (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    match_game_id INT NOT NULL REFERENCES match_games(id),

    player_id SMALLINT NOT NULL REFERENCES players(id),
    team_id SMALLINT NOT NULL REFERENCES teams(id),

    role VARCHAR(20) NOT NULL REFERENCES player_roles(name),

    god_id SMALLINT REFERENCES gods(id),

    kills SMALLINT,
    deaths SMALLINT,
    assists SMALLINT,

    gpm SMALLINT, 

    player_damage INT,
    minion_damage INT,
    jungle_damage INT,
    structure_damage INT,

    damage_taken INT,
    damage_mitigated INT,

    self_healing INT,
    ally_healing INT,

    wards SMALLINT,

    UNIQUE (match_game_id, player_id)
);

-- Matches by season and division
CREATE INDEX idx_matches_season_division
    ON matches(season_id, division);

-- Matches involving a team
CREATE INDEX idx_matches_home_team
    ON matches(home_team_id);

CREATE INDEX idx_matches_away_team
    ON matches(away_team_id);

-- Player statistics
CREATE INDEX idx_player_stats_player
    ON player_stats(player_id);

-- Player statistics by team
CREATE INDEX idx_player_stats_team
    ON player_stats(team_id);

-- Player statistics by god
CREATE INDEX idx_player_stats_god
    ON player_stats(god_id);
