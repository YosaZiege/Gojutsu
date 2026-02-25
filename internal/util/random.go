package util

import (
	"math/rand"
	"strings"
	"time"

	"github.com/jackc/pgx/v5/pgtype"
)

const alphabet = "abcedfghijklmnopqrstwxyz"

func RandomInt(min, max int64) int64 {
	return min + rand.Int63n(max-min+1)
}

func RandomString(n int) string {
	var sb strings.Builder
	k := len(alphabet)

	for i := 0; i < n; i++ {
		c := alphabet[rand.Intn(k)]
		sb.WriteByte(c)
	}

	return sb.String()
}

func RandomTitle() string {
	return RandomString(10)
}

func RandomStatement() string {
	return RandomString(20)
}

func RandomDifficulty() string {
	Difficulties := []string{"easy", "medium", "hard"}
	return Difficulties[RandomInt(0, 2)]
}

func RandomDate() pgtype.Date {
	daysBack := rand.Intn(365)
	date := time.Now().AddDate(0, 0, -daysBack)

	date = time.Date(date.Year(), date.Month(), date.Day(), 0, 0, 0, 0, time.UTC)

	return pgtype.Date{
		Time:  date,
		Valid: true,
	}
}
