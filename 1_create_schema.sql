-- Criação do Banco de Dados
CREATE DATABASE EscolaAprender;
USE EscolaAprender;

-- Tabela Responsável
CREATE TABLE RESPONSAVEL (
    id_responsavel INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    endereco_logradouro VARCHAR(150),
    endereco_numero VARCHAR(10),
    endereco_bairro VARCHAR(50),
    cep VARCHAR(9)
);

-- Tabela Telefone
CREATE TABLE TELEFONE (
    id_telefone INT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(15) NOT NULL,
    tipo ENUM('Celular', 'Fixo', 'Comercial'),
    id_responsavel INT,
    FOREIGN KEY (id_responsavel) REFERENCES RESPONSAVEL(id_responsavel)
);

-- Tabela Aluno
CREATE TABLE ALUNO (
    id_aluno INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    id_responsavel INT,
    FOREIGN KEY (id_responsavel) REFERENCES RESPONSAVEL(id_responsavel)
);

-- Tabela Professor
CREATE TABLE PROFESSOR (
    id_professor INT AUTO_INCREMENT PRIMARY KEY,
    nome_completo VARCHAR(100) NOT NULL,
    especialidade VARCHAR(50),
    email VARCHAR(100)
);

-- Tabela Turma
CREATE TABLE TURMA (
    id_turma INT AUTO_INCREMENT PRIMARY KEY,
    ano_letivo INT NOT NULL,
    serie VARCHAR(20),
    sigla VARCHAR(5),
    turno ENUM('Matutino', 'Vespertino', 'Noturno')
);

-- Tabela Disciplina
CREATE TABLE DISCIPLINA (
    id_disciplina INT AUTO_INCREMENT PRIMARY KEY,
    nome_disciplina VARCHAR(50) NOT NULL,
    carga_horaria INT
);

-- Tabela Matrícula (Associativa Aluno-Turma)
CREATE TABLE MATRICULA (
    id_matricula INT AUTO_INCREMENT PRIMARY KEY,
    data_matricula DATE DEFAULT (CURRENT_DATE),
    id_aluno INT,
    id_turma INT,
    FOREIGN KEY (id_aluno) REFERENCES ALUNO(id_aluno),
    FOREIGN KEY (id_turma) REFERENCES TURMA(id_turma)
);

-- Tabela Boletim (Notas)
CREATE TABLE BOLETIM_NOTAS (
    id_nota INT AUTO_INCREMENT PRIMARY KEY,
    nota_b1 DECIMAL(4,2),
    nota_b2 DECIMAL(4,2),
    faltas INT DEFAULT 0,
    id_matricula INT,
    id_disciplina INT,
    FOREIGN KEY (id_matricula) REFERENCES MATRICULA(id_matricula),
    FOREIGN KEY (id_disciplina) REFERENCES DISCIPLINA(id_disciplina)
);