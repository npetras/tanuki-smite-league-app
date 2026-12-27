-- Seed Season 6 Harpy league match results.
-- Source: season_6_harpy_league_matches.csv
-- 'The Frost Giants' in the match CSV is normalized to the roster/schema name 'Frost Giants'.
-- The CSV contains no played_at timestamps, so played_at is left NULL.

WITH source_matches(home_team, away_team, home_team_score, away_team_score) AS (
    VALUES
    ('Protectors of Yggdrasil', 'Geb Shield', 0, 2),
    ('Necrodancers', 'Mountain Warriors', 2, 0),
    ('Frost Giants', 'The Middle', 2, 0),
    ('Necrodancers', 'Executed at Base', 1, 2),
    ('Mountain Warriors', 'Eternal Love', 2, 0),
    ('Protectors of Yggdrasil', 'Frost Giants', 2, 1),
    ('Geb Shield', 'The Middle', 2, 0),
    ('Geb Shield', 'Frost Giants', 2, 0),
    ('Necrodancers', 'Eternal Love', 2, 0),
    ('Protectors of Yggdrasil', 'The Middle', 2, 0),
    ('Executed at Base', 'Mountain Warriors', 2, 0),
    ('Geb Shield', 'Executed at Base', 2, 1),
    ('Necrodancers', 'The Middle', 2, 0),
    ('Protectors of Yggdrasil', 'Eternal Love', 2, 0),
    ('Frost Giants', 'Mountain Warriors', 2, 0),
    ('Geb Shield', 'Eternal Love', 2, 0),
    ('Protectors of Yggdrasil', 'Executed at Base', 0, 2),
    ('Necrodancers', 'Frost Giants', 2, 0),
    ('Protectors of Yggdrasil', 'Mountain Warriors', 2, 0),
    ('Frost Giants', 'Eternal Love', 2, 0),
    ('Executed at Base', 'The Middle', 2, 0),
    ('Necrodancers', 'Protectors of Yggdrasil', 2, 0),
    ('Geb Shield', 'Necrodancers', 2, 1),
    ('Eternal Love', 'The Middle', 2, 0),
    ('Executed at Base', 'Frost Giants', 2, 0),
    ('Executed at Base', 'Eternal Love', 2, 0)
)
INSERT INTO matches (season_id, division, match_type, home_team_id, away_team_id, home_team_score, away_team_score)
SELECT s.id, 'HARPY', 'LEAGUE', home.id, away.id, sm.home_team_score, sm.away_team_score
FROM source_matches sm
JOIN seasons s ON s.name = '6'
JOIN teams home ON home.name = sm.home_team
              AND home.season_id = s.id
              AND home.division = 'HARPY'
JOIN teams away ON away.name = sm.away_team
              AND away.season_id = s.id
              AND away.division = 'HARPY'
WHERE NOT EXISTS (
    SELECT 1
    FROM matches existing
    WHERE existing.season_id = s.id
      AND existing.division = 'HARPY'
      AND existing.match_type = 'LEAGUE'
      AND existing.home_team_id = home.id
      AND existing.away_team_id = away.id
      AND existing.home_team_score = sm.home_team_score
      AND existing.away_team_score = sm.away_team_score
);
