-- Таблица подразделений
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    parent_id INTEGER REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Таблица штатных единиц (должностей)
CREATE TABLE positions (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL REFERENCES departments(id),
    position_name VARCHAR(255) NOT NULL,
    position_count INTEGER DEFAULT 1,
    salary_range VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Таблица руководителей подразделений
CREATE TABLE department_managers (
    id SERIAL PRIMARY KEY,
    department_id INTEGER NOT NULL UNIQUE REFERENCES departments(id),
    manager_position_id INTEGER NOT NULL REFERENCES positions(id),
    start_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Таблица сотрудников (дополнительная таблица для полноты системы)
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    position_id INTEGER REFERENCES positions(id),
    hire_date DATE NOT NULL,
    dismissal_date DATE,
    email VARCHAR(100),
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Создание индексов для улучшения производительности
CREATE INDEX idx_departments_parent_id ON departments(parent_id);
CREATE INDEX idx_positions_department_id ON positions(department_id);
CREATE INDEX idx_employees_position_id ON employees(position_id);
CREATE INDEX idx_department_managers_department_id ON department_managers(department_id);

-- Добавление подразделений
INSERT INTO departments (name, parent_id) VALUES 
('Главное управление', NULL),
('Отдел IT', 1),
('Отдел кадров', 1);

-- Добавление должностей
INSERT INTO positions (department_id, position_name, position_count) VALUES 
(1, 'Начальник управления', 1),
(2, 'Руководитель IT отдела', 1),
(2, 'Программист', 3),
(3, 'Менеджер по персоналу', 2);

-- Назначение руководителей
INSERT INTO department_managers (department_id, manager_position_id, start_date) VALUES 
(1, 1, '2024-01-01'),
(2, 2, '2024-01-01'),
(3, 4, '2024-01-01');
