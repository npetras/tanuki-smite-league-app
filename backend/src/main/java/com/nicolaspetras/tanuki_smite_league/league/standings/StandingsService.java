package com.nicolaspetras.tanuki_smite_league.league.standings;

import com.nicolaspetras.tanuki_smite_league.league.seasons.LeagueDivision;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.core.io.Resource;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.jdbc.core.namedparam.MapSqlParameterSource;
import org.springframework.jdbc.core.namedparam.NamedParameterJdbcTemplate;
import org.springframework.stereotype.Service;
import org.springframework.util.FileCopyUtils;

import java.io.IOException;
import java.io.InputStreamReader;
import java.io.UncheckedIOException;
import java.nio.charset.StandardCharsets;
import java.util.List;

@Service
public class StandingsService {
    private final NamedParameterJdbcTemplate jdbcTemplate;
    private final String standingsSql;

    public StandingsService(
            NamedParameterJdbcTemplate jdbcTemplate,
            @Value("classpath:db/queries/standings.sql") Resource standingsQuery
    ) {
        this.jdbcTemplate = jdbcTemplate;
        try (var reader = new InputStreamReader(standingsQuery.getInputStream(), StandardCharsets.UTF_8)) {
            this.standingsSql = FileCopyUtils.copyToString(reader);
        } catch (IOException exception) {
            throw new UncheckedIOException("Could not load standings query", exception);
        }
    }

    public List<Standing> getStandings(int seasonId, LeagueDivision division) {
        var parameters = new MapSqlParameterSource()
                .addValue("seasonId", seasonId)
                .addValue("division", division.name());

        return jdbcTemplate.query(standingsSql, parameters, standingRowMapper());
    }

    private RowMapper<Standing> standingRowMapper() {
        return (resultSet, rowNumber) -> new Standing(
                resultSet.getLong("position"),
                resultSet.getInt("team_id"),
                resultSet.getString("team_name"),
                resultSet.getLong("played"),
                resultSet.getLong("wins"),
                resultSet.getLong("draws"),
                resultSet.getLong("losses"),
                resultSet.getLong("points"),
                resultSet.getLong("score_for"),
                resultSet.getLong("score_against"),
                resultSet.getLong("score_difference")
        );
    }
}