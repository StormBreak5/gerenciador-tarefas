CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS tasks (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id) ON DELETE CASCADE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    is_completed BOOLEAN DEFAULT false,
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert a default demo user
-- The password is '123456' hashed with bcrypt (cost 10)
INSERT INTO users (name, email, password_hash) 
VALUES ('Usuário Demo', 'demo@exemplo.com', '$2b$10$VpmMbj23n/cJuvOA3XFoOOeW849yZ3iELVZB154L0/gMHq51GitXO')
ON CONFLICT (email) DO NOTHING;
