package com.nicolaspetras.tanuki_smite_league.league.repositories;

import com.nicolaspetras.tanuki_smite_league.league.matches.MatchGame;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface MatchGameRepository extends JpaRepository<MatchGame, Integer> {
    List<MatchGame> findByMatch_IdOrderByGameNumber(Integer matchId);
}
