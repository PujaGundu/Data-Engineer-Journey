-- Week 5 Day 4: Indexes
-- Index makes searching faster.
-- Primary key already has automatic index.
-- Too many indexes take space and slow INSERT/UPDATE.

CREATE INDEX IF NOT EXISTS idx_students_name ON students(name);
CREATE INDEX IF NOT EXISTS idx_students_score ON students(score);

EXPLAIN SELECT * FROM students WHERE name = 'Meena';