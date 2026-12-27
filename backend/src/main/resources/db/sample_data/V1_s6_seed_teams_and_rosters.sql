-- Seed Season 6 Harpy teams and player roster memberships.
-- Source: teams-and-players-s6(1).csv
-- Frost Giants is the canonical team name (not 'The Frost Giants').
-- Captain information is retained in comments below because the current schema
-- has no captain flag/column. All imported roster entries are STARTERs;
-- player_main_role is NULL because no roles were supplied in the CSV.

INSERT INTO seasons (name, start_date)
VALUES ('6', DATE '2026-10-19')
ON CONFLICT (name) DO NOTHING;

WITH team_names(name) AS (
    VALUES
    ('Frost Giants'),
    ('Executed at Base'),
    ('Necrodancers'),
    ('Protectors of Yggdrasil'),
    ('Geb Shield'),
    ('Eternal Love'),
    ('Mountain Warriors'),
    ('The Middle')
)
INSERT INTO teams (name, season_id, division)
SELECT tn.name, s.id, 'HARPY'
FROM team_names tn
JOIN seasons s ON s.name = '6'
ON CONFLICT (name, season_id, division) DO NOTHING;

-- Captain notes from the source CSV (not stored in the current schema):
-- AppleToast — Frost Giants: captain
-- flesheater — Executed at Base: captain
-- Vileblood — Necrodancers: captain
-- GhøstRyder — Protectors of Yggdrasil: captain, has a special 0 in his name
-- Retsos — Geb Shield: captain
-- Hot Honey Pockets — Eternal Love: captain
-- high — Mountain Warriors: captain
-- Papoose225 — The Middle: captain

WITH source_roster(smite_username, team_name) AS (
    VALUES
    ('Xenico', 'Frost Giants'),
    ('AppleToast', 'Frost Giants'),
    ('Fwog', 'Frost Giants'),
    ('WRTN Rozzarious', 'Frost Giants'),
    ('Chulo', 'Frost Giants'),
    ('Chapuxero', 'Frost Giants'),
    ('OmegaXI', 'Frost Giants'),
    ('angeldg2000', 'Executed at Base'),
    ('flesheater', 'Executed at Base'),
    ('plumpballs', 'Executed at Base'),
    ('Twisted latex', 'Executed at Base'),
    ('KRESKOVO', 'Executed at Base'),
    ('TillyGB', 'Necrodancers'),
    ('StormingShadows', 'Necrodancers'),
    ('GingerArcher', 'Necrodancers'),
    ('Vileblood', 'Necrodancers'),
    ('Bxnsheee', 'Necrodancers'),
    ('ice_wolf05', 'Protectors of Yggdrasil'),
    ('GhøstRyder', 'Protectors of Yggdrasil'),
    ('SiickAddiction', 'Protectors of Yggdrasil'),
    ('threadus', 'Protectors of Yggdrasil'),
    ('bombboy21096', 'Protectors of Yggdrasil'),
    ('lucifer1263', 'Geb Shield'),
    ('Galaxir', 'Geb Shield'),
    ('Niqqle', 'Geb Shield'),
    ('設LR', 'Geb Shield'),
    ('TTVDUCKOTW', 'Geb Shield'),
    ('Retsos', 'Geb Shield'),
    ('Mister F s K', 'Eternal Love'),
    ('DredaDiora', 'Eternal Love'),
    ('Hot Honey Pockets', 'Eternal Love'),
    ('Honey', 'Eternal Love'),
    ('Ordered Mess', 'Eternal Love'),
    ('Marsh', 'Eternal Love'),
    ('Maesh', 'Eternal Love'),
    ('CambleJamble', 'Mountain Warriors'),
    ('Mydrae1', 'Mountain Warriors'),
    ('C0dillac', 'Mountain Warriors'),
    ('zbt', 'Mountain Warriors'),
    ('CoG Aeros', 'Mountain Warriors'),
    ('Gluttonous Grimoire', 'Mountain Warriors'),
    ('high', 'Mountain Warriors'),
    ('Papoose225', 'The Middle'),
    ('Valikai-_-', 'The Middle'),
    ('Herbie316', 'The Middle'),
    ('TwoFlyz', 'The Middle'),
    ('ArenaOneTrick', 'The Middle'),
    ('Dreuio', 'The Middle')
)
INSERT INTO team_rosters (player_id, team_id, player_main_role, roster_status, joined_at)
SELECT p.id, t.id, NULL, 'STARTER', DATE '2026-10-19'
FROM source_roster sr
JOIN players p ON p.smite_username = sr.smite_username
JOIN seasons s ON s.name = '6'
JOIN teams t ON t.name = sr.team_name
               AND t.season_id = s.id
               AND t.division = 'HARPY'
WHERE NOT EXISTS (
    SELECT 1
    FROM team_rosters existing
    WHERE existing.player_id = p.id
      AND existing.team_id = t.id
      AND existing.joined_at = DATE '2026-10-19'
);
