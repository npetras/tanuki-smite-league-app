package com.nicolaspetras.tanuki_smite_league.league.teams;

import com.nicolaspetras.tanuki_smite_league.league.players.Player;
import jakarta.persistence.*;
import java.time.LocalDate;

@Entity
@Table(name = "team_rosters", uniqueConstraints = @UniqueConstraint(columnNames = {"player_id", "team_id", "joined_at"}))
public class TeamRoster {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Short id;
    @ManyToOne(fetch = FetchType.LAZY, optional = false) @JoinColumn(name = "player_id", nullable = false)
    private Player player;
    @ManyToOne(fetch = FetchType.LAZY, optional = false) @JoinColumn(name = "team_id", nullable = false)
    private Team team;
    @Enumerated(EnumType.STRING) @Column(name = "player_main_role", length = 20)
    private SmiteRole playerMainRole;
    @Enumerated(EnumType.STRING) @Column(name = "roster_status", length = 20)
    private RosterStatus rosterStatus;
    @Column(name = "joined_at", nullable = false)
    private LocalDate joinedAt;
    @Column(name = "left_at")
    private LocalDate leftAt;

    protected TeamRoster() {}
    public TeamRoster(Player player, Team team, SmiteRole playerMainRole, RosterStatus rosterStatus, LocalDate joinedAt, LocalDate leftAt) {
        this.player = player; this.team = team; this.playerMainRole = playerMainRole; this.rosterStatus = rosterStatus; this.joinedAt = joinedAt; this.leftAt = leftAt;
    }
    public Short getId() { return id; }
    public Player getPlayer() { return player; }
    public Team getTeam() { return team; }
    public SmiteRole getPlayerMainRole() { return playerMainRole; }
    public RosterStatus getRosterStatus() { return rosterStatus; }
    public LocalDate getJoinedAt() { return joinedAt; }
    public LocalDate getLeftAt() { return leftAt; }
}
