package com.nicolaspetras.tanuki_smite_league.league.standings;

import com.nicolaspetras.tanuki_smite_league.league.seasons.LeagueDivision;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

@RestController
@RequestMapping("/api/standings")
public class StandingsController {
    private final StandingsService standingsService;

    public StandingsController(StandingsService standingsService) {
        this.standingsService = standingsService;
    }

    @GetMapping
    public List<Standing> getStandings(
            @RequestParam(name = "seasonId", defaultValue = "1") int seasonId,
            @RequestParam(name = "division", defaultValue = "HARPY") LeagueDivision division
    ) {
        return standingsService.getStandings(seasonId, division);
    }
}