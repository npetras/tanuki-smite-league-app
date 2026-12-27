package com.nicolaspetras.tanuki_smite_league.league.matches;

import com.nicolaspetras.tanuki_smite_league.league.players.Player;
import com.nicolaspetras.tanuki_smite_league.league.teams.SmiteRole;
import com.nicolaspetras.tanuki_smite_league.league.teams.Team;
import jakarta.persistence.*;

@Entity
@Table(name = "player_stats", uniqueConstraints = @UniqueConstraint(columnNames = {"match_game_id", "player_id"}))
public class PlayerStats {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    @ManyToOne(fetch = FetchType.LAZY, optional = false) @JoinColumn(name = "match_game_id", nullable = false)
    private MatchGame matchGame;
    @ManyToOne(fetch = FetchType.LAZY, optional = false) @JoinColumn(name = "player_id", nullable = false)
    private Player player;
    @ManyToOne(fetch = FetchType.LAZY, optional = false) @JoinColumn(name = "team_id", nullable = false)
    private Team team;
    @Enumerated(EnumType.STRING) @Column(nullable = false, length = 20)
    private SmiteRole role;
    @ManyToOne(fetch = FetchType.LAZY) @JoinColumn(name = "god_id")
    private God god;
    private Short kills;
    private Short deaths;
    private Short assists;
    private Short gpm;
    @Column(name = "player_damage") private Integer playerDamage;
    @Column(name = "minion_damage") private Integer minionDamage;
    @Column(name = "jungle_damage") private Integer jungleDamage;
    @Column(name = "structure_damage") private Integer structureDamage;
    @Column(name = "damage_taken") private Integer damageTaken;
    @Column(name = "damage_mitigated") private Integer damageMitigated;
    @Column(name = "self_healing") private Integer selfHealing;
    @Column(name = "ally_healing") private Integer allyHealing;
    private Short wards;

    protected PlayerStats() {}
    public PlayerStats(MatchGame matchGame, Player player, Team team, SmiteRole role, God god,
                       Short kills, Short deaths, Short assists, Short gpm,
                       Integer playerDamage, Integer minionDamage, Integer jungleDamage, Integer structureDamage,
                       Integer damageTaken, Integer damageMitigated, Integer selfHealing, Integer allyHealing, Short wards) {
        this.matchGame = matchGame; this.player = player; this.team = team; this.role = role; this.god = god;
        this.kills = kills; this.deaths = deaths; this.assists = assists; this.gpm = gpm;
        this.playerDamage = playerDamage; this.minionDamage = minionDamage; this.jungleDamage = jungleDamage;
        this.structureDamage = structureDamage; this.damageTaken = damageTaken; this.damageMitigated = damageMitigated;
        this.selfHealing = selfHealing; this.allyHealing = allyHealing; this.wards = wards;
    }
    public Integer getId() { return id; }
    public MatchGame getMatchGame() { return matchGame; }
    public Player getPlayer() { return player; }
    public Team getTeam() { return team; }
    public SmiteRole getRole() { return role; }
    public God getGod() { return god; }
    public Short getKills() { return kills; }
    public Short getDeaths() { return deaths; }
    public Short getAssists() { return assists; }
    public Short getGpm() { return gpm; }
    public Integer getPlayerDamage() { return playerDamage; }
    public Integer getMinionDamage() { return minionDamage; }
    public Integer getJungleDamage() { return jungleDamage; }
    public Integer getStructureDamage() { return structureDamage; }
    public Integer getDamageTaken() { return damageTaken; }
    public Integer getDamageMitigated() { return damageMitigated; }
    public Integer getSelfHealing() { return selfHealing; }
    public Integer getAllyHealing() { return allyHealing; }
    public Short getWards() { return wards; }
}
