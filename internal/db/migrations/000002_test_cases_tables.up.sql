-- 002_create_test_cases.sql

CREATE TABLE test_cases (
   id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
   problem_id UUID NOT NULL REFERENCES daily_problems(id) ON DELETE CASCADE,
   position INT NOT NULL,
   created_at TIMESTAMP NOT NULL DEFAULT now(),
   UNIQUE (problem_id, position)
);

-- 003_create_test_case_inputs.sql

CREATE TABLE test_case_inputs (
   id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
   test_case_id UUID NOT NULL REFERENCES test_cases(id) ON DELETE CASCADE,
   value TEXT NOT NULL,
   position INT NOT NULL,
   UNIQUE (test_case_id, position)
);

-- 004_create_test_case_outputs.sql
CREATE TABLE test_case_outputs (
   id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
   test_case_id UUID NOT NULL REFERENCES test_cases(id) ON DELETE CASCADE,
   value TEXT NOT NULL
);
