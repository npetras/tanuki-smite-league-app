package com.nicolaspetras.tanuki_smite_league.league.repositories;

import com.nicolaspetras.tanuki_smite_league.league.seasons.LeagueDivision;
import com.nicolaspetras.tanuki_smite_league.league.teams.Team;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface TeamRepository extends JpaRepository<Team, Short> {
    List<Team> findBySeason_IdAndDivisionOrderByName(Short seasonId, LeagueDivision division);
}
