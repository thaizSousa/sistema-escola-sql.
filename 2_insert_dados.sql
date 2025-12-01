USE EscolaAprender;

-- 1. Inserindo Responsáveis
INSERT INTO RESPONSAVEL (nome_completo, cpf, endereco_logradouro, endereco_numero, endereco_bairro, cep) VALUES
('Maria Silva', '111.111.111-11', 'Rua das Flores', '10', 'Centro', '70000-000'),
('Carlos Souza', '222.222.222-22', 'Av. Central', '500', 'Jardim', '71000-000'),
('Ana Paula', '333.333.333-33', 'Rua 10', '4B', 'Norte', '72000-000');

-- 2. Inserindo Telefones
INSERT INTO TELEFONE (numero, tipo, id_responsavel) VALUES
('(61) 99999-1111', 'Celular', 1),
('(61) 3333-2222', 'Fixo', 1),
('(61) 98888-7777', 'Celular', 2);

-- 3. Inserindo Alunos
INSERT INTO ALUNO (nome_completo, data_nascimento, cpf, id_responsavel) VALUES
('João Silva', '2010-05-15', '000.000.000-01', 1),
('Pedro Souza', '2011-08-20', '000.000.000-02', 2),
('Mariana Paula', '2010-02-10', '000.000.000-03', 3);

-- 4. Inserindo Professores
INSERT INTO PROFESSOR (nome_completo, especialidade, email) VALUES
('Roberto Matos', 'Matemática', 'roberto@escola.com'),
('Fernanda Lima', 'Português', 'fernanda@escola.com');

-- 5. Inserindo Turmas
INSERT INTO TURMA (ano_letivo, serie, sigla, turno) VALUES
(2025, '9º Ano', 'A', 'Matutino'),
(2025, '1º Ano EM', 'B', 'Vespertino');

-- 6. Inserindo Disciplinas
INSERT INTO DISCIPLINA (nome_disciplina, carga_horaria) VALUES
('Matemática', 80),
('Português', 80),
('História', 60);

-- 7. Inserindo Matrículas
-- João e Mariana na turma 1, Pedro na turma 2
INSERT INTO MATRICULA (data_matricula, id_aluno, id_turma) VALUES
('2025-01-10', 1, 1),
('2025-01-11', 2, 2),
('2025-01-12', 3, 1);

-- 8. Inserindo Notas (Boletim)
-- Notas para João (Matrícula 1) em Matemática (Disc 1) e Português (Disc 2)
INSERT INTO BOLETIM_NOTAS (nota_b1, nota_b2, faltas, id_matricula, id_disciplina) VALUES
(8.5, 9.0, 2, 1, 1),
(7.0, 7.5, 0, 1, 2);