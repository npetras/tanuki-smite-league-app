CREATE TABLE seasons (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    start_date DATE NOT NULL,
    end_date DATE
);

CREATE TABLE league_divisions (
    name VARCHAR(20) NOT NULL UNIQUE
);

INSERT INTO league_divisions (name) 
VALUES ('HARPY'), ('LOWER'), ('MIDDLE'), ('UPPER');

CREATE TABLE players (
    id SMALLINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    smite_username VARCHAR(32) NOT NULL,
    discord_username VARCHAR(32) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE player_roles (
    name VARCHAR(20) NOT NULL UNIQUE
);

INSERT INTO player_roles (name) 
VALUES ('SOLO'), ('JUNGLE'), ('MIDDLE'), ('SUPPORT'), ('CARRY');

CREATE TABLE teams (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(32) NOT NULL UNIQUE,
    season SMALLINT NOT NULL REFERENCES seasons(id),
    division VARCHAR(20) NOT NULL REFERENCES league_divisions(name)
);


CREATE TABLE team_rosters (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    player_id BIGINT NOT NULL REFERENCES players(id),
    team_id BIGINT NOT NULL REFERENCES teams(id),
    player_role VARCHAR(20) NOT NULL REFERENCES player_roles(name),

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