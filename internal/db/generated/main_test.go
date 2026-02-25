package db

import (
	"context"
	"log"
	"os"
	"testing"

	"github.com/jackc/pgx/v5/pgxpool"
	"github.com/joho/godotenv"
	"github.com/spf13/viper"
)

var (
	testDB *pgxpool.Pool
	testQ  *Queries
)

func TestMain(m *testing.M) {
	_ = godotenv.Load()

	v := viper.New()
	v.AutomaticEnv()

	dbURL := v.GetString("DATABASE_URL")
	if dbURL == "" {
		log.Fatal("DATABASE_URL is not set")
	}

	pool, err := pgxpool.New(context.Background(), dbURL)
	if err != nil {
		log.Fatalf("cannot connect to db: %v", err)
	}

	testDB = pool
	testQ = New(testDB)

	code := m.Run()

	pool.Close()
	os.Exit(code)
}
