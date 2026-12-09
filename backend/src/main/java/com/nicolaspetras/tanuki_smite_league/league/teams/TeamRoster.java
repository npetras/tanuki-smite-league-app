package com.nicolaspetras.tanuki_smite_league.league.teams;

import com.nicolaspetras.tanuki_smite_league.league.seasons.LeagueDivision;

public record TeamRoster(int teamId, int season, LeagueDivision division, int playerId, SmiteRole role) {
}