package com.nicolaspetras.tanuki_smite_league.league.teams;

import com.nicolaspetras.tanuki_smite_league.league.seasons.LeagueDivision;

public record Team(int id, String teamName, int season, LeagueDivision division) {
}