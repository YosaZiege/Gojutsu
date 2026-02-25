package db

import (
	"context"
	"testing"

	"github.com/YosaZiege/gojutsu/internal/util"
	"github.com/stretchr/testify/require"
)

func TestCreateDailyProblem(t *testing.T) {
	arg := CreateDailyProblemParams{
		ProblemDate: util.RandomDate(),
		Title:       util.RandomTitle(),
		Statement:   util.RandomStatement(),
		Difficulty:  util.RandomDifficulty(),
	}

	daily_problem, err := testQ.CreateDailyProblem(context.Background(), arg)
	require.NoError(t, err)
	require.NotEmpty(t, daily_problem)
	require.Equal(t, daily_problem.ProblemDate, arg.ProblemDate)
	require.Equal(t, daily_problem.Title, arg.Title)
	require.Equal(t, daily_problem.Statement, arg.Statement)
	require.Equal(t, daily_problem.Difficulty, arg.Difficulty)
	require.NotEmpty(t, daily_problem.ID)
	require.NotEmpty(t, daily_problem.CreatedAt)

	// Query it back to verify it's in the DB
	t.Logf("Created problem with ID: %s", daily_problem.ID.Bytes)

	// Don't delete - leave it in DB for inspection
	// Add cleanup if needed:
	// defer testQ.DeleteDailyProblem(context.Background(), daily_problem.ID)
}
