package com.nicolaspetras.tanuki_smite_league.league.matches;

import com.nicolaspetras.tanuki_smite_league.league.seasons.LeagueDivision;

import java.time.LocalDate;

public record Match(int id, int season, LeagueDivision division, MatchType matchType, int homeTeamId, int awayTeamId, int homeTeamScore, int awayTeamScore, LocalDate date) {
}
