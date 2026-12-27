package com.nicolaspetras.tanuki_smite_league.league.matches;

import com.nicolaspetras.tanuki_smite_league.league.seasons.LeagueDivision;
import com.nicolaspetras.tanuki_smite_league.league.seasons.Season;
import com.nicolaspetras.tanuki_smite_league.league.teams.Team;
import jakarta.persistence.*;
import java.time.OffsetDateTime;

@Entity
@Table(name = "matches")
public class Match {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    @ManyToOne(fetch = FetchType.LAZY, optional = false) @JoinColumn(name = "season_id", nullable = false)
    private Season season;
    @Enumerated(EnumType.STRING) @Column(nullable = false, length = 20)
    private LeagueDivision division;
    @Enumerated(EnumType.STRING) @Column(name = "match_type", length = 20)
    private MatchType matchType;
    @ManyToOne(fetch = FetchType.LAZY, optional = false) @JoinColumn(name = "home_team_id", nullable = false)
    private Team homeTeam;
    @ManyToOne(fetch = FetchType.LAZY, optional = false) @JoinColumn(name = "away_team_id", nullable = false)
    private Team awayTeam;
    @Column(name = "home_team_score") private Short homeTeamScore;
    @Column(name = "away_team_score") private Short awayTeamScore;
    @Column(name = "played_at") private OffsetDateTime playedAt;

    protected Match() {}
    public Match(Season season, LeagueDivision division, MatchType matchType, Team homeTeam, Team awayTeam, Short homeTeamScore, Short awayTeamScore, OffsetDateTime playedAt) {
        this.season = season; this.division = division; this.matchType = matchType; this.homeTeam = homeTeam; this.awayTeam = awayTeam; this.homeTeamScore = homeTeamScore; this.awayTeamScore = awayTeamScore; this.playedAt = playedAt;
    }
    public Integer getId() { return id; }
    public Season getSeason() { return season; }
    public LeagueDivision getDivision() { return division; }
    public MatchType getMatchType() { return matchType; }
    public Team getHomeTeam() { return homeTeam; }
    public Team getAwayTeam() { return awayTeam; }
    public Short getHomeTeamScore() { return homeTeamScore; }
    public Short getAwayTeamScore() { return awayTeamScore; }
    public OffsetDateTime getPlayedAt() { return playedAt; }
}
