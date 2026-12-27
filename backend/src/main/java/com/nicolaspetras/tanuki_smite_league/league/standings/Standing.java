package com.nicolaspetras.tanuki_smite_league.league.standings;

public record Standing(
        long position,
        int teamId,
        String teamName,
        long played,
        long wins,
        long draws,
        long losses,
        long points,
        long scoreFor,
        long scoreAgainst,
        long scoreDifference
) {
}