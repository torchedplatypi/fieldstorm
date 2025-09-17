package main

import (
	"os"
	"fmt"
	"log"
	"net/http"
	"database/sql"
	"encoding/json"

	_ "github.com/lib/pq"
)

var db *sql.DB

func main() {

	var connStr string
	connStr = fmt.Sprintf("host=%s port=%s user=%s password=%s dbname=%s sslmode=disable",
		os.Getenv("DB_HOST"),
		os.Getenv("DB_PORT"),
		os.Getenv("DB_USER"),
		os.Getenv("DB_PASSWORD"),
		os.Getenv("DB_NAME"),
	)

	var err error
	db, err = sql.Open("postgres", connStr)
	if err != nil {
		log.Fatalf("Failed to open DB: %v", err)
	}

	http.HandleFunc("/api/health", healthCheck)


	http.HandleFunc("/api/games", gamesHandler)

	addr := ":8080" // Internal port
	log.Printf("Go API listening on %s", addr)
	log.Fatal(http.ListenAndServe(addr, nil))
}

func healthCheck(w http.ResponseWriter, r *http.Request) {
	resp := map[string]string{"status": "ok"}
	w.Header().Set("Content-Type", "application/json")
	json.NewEncoder(w).Encode(resp)
}

type game struct {
	//these member names NEEDING to be capitalized to get exported by the JSON library is the most asinine shit I've ever wasted 30 minutes on
    Id          int     
    Home_team_id  int   
    Away_team_id  int   
    Home_score   int    
    Away_score   int    
    Game_date    string	
    Week        int     
    Season      int     
}


func gamesHandler(w http.ResponseWriter, r *http.Request) {
	rows, err := db.Query("SELECT id, home_team_id, away_team_id, home_score, away_score, game_date, week, season FROM games")
	if(err != nil){
		http.Error(w, err.Error(), 500)
		return
	}
	defer rows.Close()

	var games []game
	for rows.Next() {
		var g game
		err := rows.Scan(&g.Id, &g.Home_team_id, &g.Away_team_id, &g.Home_score, &g.Away_score, &g.Game_date, &g.Week, &g.Season); 
		if (err != nil){
			http.Error(w, err.Error(), 500)
			return
		}
		games = append(games, g)
	}

	w.Header().Set("Content-Type", "application/json")
	data, err := json.Marshal(games)
	if(err!=nil){
		http.Error(w, fmt.Sprintf("failed to encode json"), 500)
		return
	}
	w.Write(data)
	//json.NewEncoder(w).Encode(games)
}
