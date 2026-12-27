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