-- 001_create_daily_problems.sql


CREATE EXTENSION IF NOT EXISTS "uuid-ossp";


CREATE TABLE daily_problems (
id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
problem_date DATE NOT NULL ,


title TEXT NOT NULL,
statement TEXT NOT NULL,


difficulty TEXT NOT NULL CHECK (difficulty IN ('easy', 'medium', 'hard')),


created_at TIMESTAMP NOT NULL DEFAULT now()
);
