-- name: CreateTestCaseOutput :one
INSERT INTO test_case_outputs (
  test_case_id,
  output
) VALUES (
  $1, $2
)
RETURNING id, test_case_id, output;


-- name: ListOutputsByTestCaseID :many
SELECT *
FROM test_case_outputs
WHERE test_case_id = $1
ORDER BY id;

