package com.nicolaspetras.tanuki_smite_league.league.players;

import jakarta.persistence.*;
import java.time.OffsetDateTime;

@Entity
@Table(name = "players")
public class Player {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Short id;
    @Column(name = "smite_username", nullable = false, unique = true, length = 32)
    private String smiteUsername;
    @Column(name = "discord_user_id", unique = true, length = 32)
    private String discordUserId;
    @Column(name = "created_at", nullable = false, insertable = false, updatable = false)
    private OffsetDateTime createdAt;

    protected Player() {}
    public Player(String smiteUsername, String discordUserId) { this.smiteUsername = smiteUsername; this.discordUserId = discordUserId; }
    public Short getId() { return id; }
    public String getSmiteUsername() { return smiteUsername; }
    public String getDiscordUserId() { return discordUserId; }
    public OffsetDateTime getCreatedAt() { return createdAt; }
}
