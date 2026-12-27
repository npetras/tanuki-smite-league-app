WITH team_results AS (

    -- Home team results
    SELECT
        m.home_team_id AS team_id,
        m.home_team_score AS score_for,
        m.away_team_score AS score_against
    FROM matches m
    WHERE m.season_id = :seasonId
      AND m.division = :division
      AND m.home_team_score IS NOT NULL
      AND m.away_team_score IS NOT NULL

    UNION ALL

    -- Away team results
    SELECT
        m.away_team_id AS team_id,
        m.away_team_score AS score_for,
        m.home_team_score AS score_against
    FROM matches m
    WHERE m.season_id = :seasonId
      AND m.division = :division
      AND m.home_team_score IS NOT NULL
      AND m.away_team_score IS NOT NULL
),

     standings AS (
         SELECT
             t.id AS team_id,
             t.name AS team_name,

             COUNT(tr.team_id) AS played,

             COUNT(*) FILTER (
            WHERE tr.score_for > tr.score_against
        ) AS wins,

             COUNT(*) FILTER (
            WHERE tr.score_for = tr.score_against
        ) AS draws,

             COUNT(*) FILTER (
            WHERE tr.score_for < tr.score_against
        ) AS losses,

             SUM(
                     CASE
                         WHEN tr.score_for > tr.score_against THEN 3
                         WHEN tr.score_for = tr.score_against THEN 1
                         ELSE 0
                         END
             ) AS points,

             COALESCE(SUM(tr.score_for), 0) AS score_for,
             COALESCE(SUM(tr.score_against), 0) AS score_against,

             COALESCE(SUM(tr.score_for - tr.score_against), 0)
                 AS score_difference

         FROM teams t

                  LEFT JOIN team_results tr
                            ON tr.team_id = t.id

         WHERE t.season_id = :seasonId
           AND t.division = :division

         GROUP BY t.id, t.name
     )

SELECT
    RANK() OVER (
        ORDER BY
            points DESC,
            wins DESC,
            score_difference DESC,
            score_for DESC
    ) AS position,

    team_id,
    team_name,
    played,
    wins,
    draws,
    losses,
    points,
    score_for,
    score_against,
    score_difference

FROM standings

ORDER BY
    points DESC,
    wins DESC,
    score_difference DESC,
    score_for DESC,
    team_name;