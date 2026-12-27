package com.nicolaspetras.tanuki_smite_league.league.teams;

import com.nicolaspetras.tanuki_smite_league.league.seasons.LeagueDivision;
import com.nicolaspetras.tanuki_smite_league.league.seasons.Season;
import jakarta.persistence.*;

@Entity
@Table(name = "teams", uniqueConstraints = @UniqueConstraint(columnNames = {"name", "season_id", "division"}))
public class Team {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Short id;
    @Column(nullable = false, length = 32)
    private String name;
    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "season_id", nullable = false)
    private Season season;
    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 20)
    private LeagueDivision division;

    protected Team() {}
    public Team(String name, Season season, LeagueDivision division) { this.name = name; this.season = season; this.division = division; }
    public Short getId() { return id; }
    public String getName() { return name; }
    public Season getSeason() { return season; }
    public LeagueDivision getDivision() { return division; }
}
