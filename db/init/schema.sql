CREATE TABLE conferences (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    abbrev TEXT UNIQUE
);

CREATE TABLE teams (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    conference_id INT REFERENCES conferences(id)
);

CREATE TABLE games (
    id SERIAL PRIMARY KEY,
    home_team_id INT NOT NULL REFERENCES teams(id),
    away_team_id INT NOT NULL REFERENCES teams(id),
    home_score INT NOT NULL,
    away_score INT NOT NULL,
    game_date DATE NOT NULL,
    week INT,
    season INT NOT NULL
);

