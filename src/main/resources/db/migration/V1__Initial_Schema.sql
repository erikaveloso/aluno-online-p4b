-- V1__Initial_Schema.sql
-- ADAPTADO PARA MYSQL
-- As migrações usam AUTO_INCREMENT e DOUBLE (tipos MySQL)

-- Tabela Professor
CREATE TABLE professor (
    id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    email VARCHAR(255) UNIQUE
) ENGINE=InnoDB;

-- Tabela Aluno
CREATE TABLE aluno (
    id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    email VARCHAR(255) UNIQUE
) ENGINE=InnoDB;

-- Tabela Disciplina
CREATE TABLE disciplina (
    id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    carga_horaria INT NOT NULL,

    professor_id BIGINT NOT NULL,
    CONSTRAINT fk_disciplina_professor
        FOREIGN KEY (professor_id)
        REFERENCES professor (id)
        ON DELETE RESTRICT
) ENGINE=InnoDB;

-- Tabela Matrícula do Aluno
CREATE TABLE matricula_aluno (
    id BIGINT NOT NULL AUTO_INCREMENT PRIMARY KEY,

    aluno_id BIGINT NOT NULL,
    disciplina_id BIGINT NOT NULL,

    nota1 DOUBLE,
    nota2 DOUBLE,

    status VARCHAR(50) NOT NULL,

    CONSTRAINT fk_matricula_aluno_aluno
        FOREIGN KEY (aluno_id)
        REFERENCES aluno (id)
        ON DELETE CASCADE,

    CONSTRAINT fk_matricula_aluno_disciplina
        FOREIGN KEY (disciplina_id)
        REFERENCES disciplina (id)
        ON DELETE RESTRICT,

    CONSTRAINT unique_aluno_disciplina
        UNIQUE (aluno_id, disciplina_id)
) ENGINE=InnoDB;