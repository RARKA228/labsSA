CREATE TABLE tasks(
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    set_minutes INTEGER DEFAULT 0
);

CREATE TABLE time_logs(
    logs_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    spent_minutes INTEGER NOT NULL,
    record TIMESTAMP DEFAULT NOW(),

    CONSTRAINT fk_task FOREIGN KEY (task_id) REFERENCES tasks(id) ON DELETE CASCADE
);

CREATE INDEX IF NOT EXISTS time_logs_task_id ON time_logs(task_id);
CREATE INDEX IF NOT EXISTS time_logs_user_id ON time_logs(user_id);