-- 1. Create Database
CREATE DATABASE task_manager;
USE task_manager;

-- 2. Create Tables
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    status ENUM('pending','in-progress','completed') DEFAULT 'pending',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- 3. Insert Data (3 Users + Multiple Tasks Each)
INSERT INTO users (name, email) VALUES
('Alice', 'alice@example.com'),
('Bob', 'bob@example.com'),
('Charlie', 'charlie@example.com');

INSERT INTO tasks (user_id, title, description, status) VALUES
(1, 'Buy groceries', 'Milk, Bread, Eggs', 'pending'),
(1, 'Finish project', 'Complete database module', 'in-progress'),
(1, 'Call doctor', 'Routine checkup', 'completed'),
(2, 'Team meeting', 'Discuss sprint progress', 'pending'),
(2, 'Fix bug', 'Resolve login issue', 'in-progress'),
(3, 'Book tickets', 'Vacation trip booking', 'pending'),
(3, 'Gym session', 'Leg day workout', 'completed');

-- 4. Queries

-- Select all tasks
SELECT * FROM tasks;

-- Update a task’s status
UPDATE tasks SET status = 'completed' WHERE id = 2;

-- Delete a task
DELETE FROM tasks WHERE id = 5;

-- Show tasks with Sorting (by created_at DESC) and Limit (e.g., 5 tasks)
SELECT * FROM tasks ORDER BY created_at DESC LIMIT 5;

-- Aggregator Functions: Show how many tasks each user has
SELECT u.name, COUNT(t.id) AS total_tasks
FROM users u
LEFT JOIN tasks t ON u.id = t.user_id
GROUP BY u.id;

-- Inner Join: Show users with their tasks
SELECT u.name, t.title, t.status
FROM users u
INNER JOIN tasks t ON u.id = t.user_id;

-- Left Join: Show all users and their tasks (if any)
SELECT u.name, t.title, t.status
FROM users u
LEFT JOIN tasks t ON u.id = t.user_id;

-- Right Join: Show all tasks with their users
SELECT u.name, t.title, t.status
FROM users u
RIGHT JOIN tasks t ON u.id = t.user_id;

