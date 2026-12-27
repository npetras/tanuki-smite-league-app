package com.nicolaspetras.tanuki_smite_league.league.repositories;

import com.nicolaspetras.tanuki_smite_league.league.matches.Match;
import com.nicolaspetras.tanuki_smite_league.league.seasons.LeagueDivision;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface MatchRepository extends JpaRepository<Match, Integer> {
    List<Match> findBySeason_IdAndDivisionOrderByPlayedAtDesc(Short seasonId, LeagueDivision division);
}
