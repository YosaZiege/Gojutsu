-- name: GetDailyProblem :one
SELECT *
FROM daily_problems
WHERE problem_date = CURRENT_DATE
LIMIT 1;

-- name: GetDailyProblemByDate :one
SELECT *
FROM daily_problems
WHERE problem_date = $1;

-- name: ListDailyProblems :many
SELECT *
FROM daily_problems
ORDER BY problem_date DESC
LIMIT $1
OFFSET $2;

-- name: CreateDailyProblem :one
INSERT INTO daily_problems (
  problem_date,
  title,
  statement,
  difficulty
) VALUES (
  $1, $2, $3, $4
)
RETURNING *;

