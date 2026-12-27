package com.nicolaspetras.tanuki_smite_league.league.matches;

import jakarta.persistence.*;

@Entity
@Table(name = "gods")
public class God {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Short id;
    @Column(nullable = false, unique = true, length = 25)
    private String name;
    protected God() {}
    public God(String name) { this.name = name; }
    public Short getId() { return id; }
    public String getName() { return name; }
}
