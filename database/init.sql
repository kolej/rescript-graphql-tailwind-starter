CREATE TABLE companies (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL
);

CREATE TABLE categories (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL
);

CREATE TABLE offers (
  id SERIAL PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  company_id INT REFERENCES companies(id),
  category_id INT REFERENCES categories(id)
);

-- Seed data
INSERT INTO companies (name) VALUES ('Google'), ('Microsoft'), ('Apple');
INSERT INTO categories (name) VALUES ('IT'), ('Marketing'), ('Finance');
INSERT INTO offers (title, company_id, category_id) VALUES
  ('Senior Developer', 1, 1),
  ('Marketing Manager', 2, 2),
  ('Financial Analyst', 3, 3);
