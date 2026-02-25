-- name: ListTestCasesByProblemID :many
SELECT *
FROM test_cases
WHERE problem_id = $1
ORDER BY id;

-- name: CreateTestCase :one
INSERT INTO test_cases (
  problem_id,
  position
) VALUES (
  $1, $2
)
RETURNING id, problem_id, position, created_at;

