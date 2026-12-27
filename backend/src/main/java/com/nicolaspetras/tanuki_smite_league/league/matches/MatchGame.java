package com.nicolaspetras.tanuki_smite_league.league.matches;

import jakarta.persistence.*;

@Entity
@Table(name = "match_games", uniqueConstraints = @UniqueConstraint(columnNames = {"match_id", "game_number"}))
public class MatchGame {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    @ManyToOne(fetch = FetchType.LAZY, optional = false) @JoinColumn(name = "match_id", nullable = false)
    private Match match;
    @Column(name = "game_number", nullable = false)
    private Short gameNumber;

    protected MatchGame() {}
    public MatchGame(Match match, Short gameNumber) { this.match = match; this.gameNumber = gameNumber; }
    public Integer getId() { return id; }
    public Match getMatch() { return match; }
    public Short getGameNumber() { return gameNumber; }
}
