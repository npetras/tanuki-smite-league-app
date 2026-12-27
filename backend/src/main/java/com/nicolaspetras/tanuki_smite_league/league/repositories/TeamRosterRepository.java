package com.nicolaspetras.tanuki_smite_league.league.repositories;

import com.nicolaspetras.tanuki_smite_league.league.teams.TeamRoster;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface TeamRosterRepository extends JpaRepository<TeamRoster, Short> {
    List<TeamRoster> findByTeam_IdAndLeftAtIsNull(Short teamId);
}
