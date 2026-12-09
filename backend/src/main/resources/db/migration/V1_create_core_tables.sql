-- top level league models
CREATE TABLE seasons (
    id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    start_date DATE NOT NULL,
    end_date DATE
);

CREATE TABLE league_divisions (
    name VARCHAR(20) NOT NULL UNIQUE
);

INSERT INTO league_divisions (name) 
VALUES ('HARPY'), ('LOWER'), ('MIDDLE'), ('UPPER');

-- player models
CREATE TABLE players (
    id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    smite_username VARCHAR(32) NOT NULL,
    -- discord_username VARCHAR(32) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE player_roles (
    name VARCHAR(20) NOT NULL UNIQUE
);

INSERT INTO player_roles (name) 
VALUES ('SOLO'), ('JUNGLE'), ('MIDDLE'), ('SUPPORT'), ('CARRY'), ('SUBSTITUTE');

-- team models
CREATE TABLE teams (
    id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(32) NOT NULL UNIQUE,
    season SMALLINT NOT NULL REFERENCES seasons(id),
    division VARCHAR(20) NOT NULL REFERENCES league_divisions(name)
    captain SMALLINT NOT NULL REFERENCES players(id)
);

CREATE TABLE team_rosters (
    id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    player_id SMALLINT NOT NULL REFERENCES players(id),
    team_id SMALLINT NOT NULL REFERENCES teams(id),
    player_main_role VARCHAR(20) NOT NULL REFERENCES player_roles(name),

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

-- statistics models

CREATE TABLE match_type (
    name VARCHAR(20) NOT NULL UNIQUE
);

INSERT INTO match_type (name)
VALUES ('LEAGUE'), ('TOURNAMENT');

CREATE TABLE matches (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    season SMALLINT REFERENCES(seasons(id)),
    division VARCHAR(20) REFERENCES(league_divisions(name)),
    type VARCHAR(20) REFERENCES(match_type(name)),
    home_team_id SMALLINT REFERENCES(teams(id)),
    away_team_id SMALLINT REFERENCES(teams(id)),
    home_team_score SMALLINT,
    away_team_score SMALLINT
);

CREATE table match_games (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    match_id,
    game_number,
    winning_team_id
)


CREATE TABLE player_stats (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    player_id SMALLINT NOT NULL REFERENCES players(id),
    team_id SMALLINT NOT NULL REFERENCES teams(id),
    role VARCHAR(20) NOT NULL REFERENCES player_roles(name),  
    god VARCHAR(20),
    kills SMALLINT,
    deaths SMALLINT,
    assists SMALLINT,
    gpm SMALLINT, 
    playerDamage INT,
    minionDamage INT,
    jungleDamage INT,
    structureDamage INT,
    damageTaken INT,
    damageMitigated INT,
    selfHealing INT,
    allyHealing INT,
    wards SMALLINT
)

CREATE INDEX idx_player_stats
    ON player_stats(player_id);

-- index on id, player_id, team_id