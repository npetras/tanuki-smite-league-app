package com.nicolaspetras.tanuki_smite_league.league.repositories;

import com.nicolaspetras.tanuki_smite_league.league.matches.PlayerStats;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface PlayerStatsRepository extends JpaRepository<PlayerStats, Integer> {
    List<PlayerStats> findByMatchGame_Id(Integer matchGameId);
}
