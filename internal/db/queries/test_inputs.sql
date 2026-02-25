-- name: CreateTestCaseInput :one
INSERT INTO test_case_inputs (
  test_case_id,
  input
) VALUES (
  $1, $2
)
RETURNING id, test_case_id, input;

-- name: ListInputsByTestCaseID :many
SELECT *
FROM test_case_inputs
WHERE test_case_id = $1
ORDER BY id;

