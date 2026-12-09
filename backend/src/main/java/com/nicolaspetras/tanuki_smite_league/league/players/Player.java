package com.nicolaspetras.tanuki_smite_league.league.players;

import java.time.LocalDate;

public record Player(int id, String smiteUsername, String discordUsername, LocalDate joinDate) {
}