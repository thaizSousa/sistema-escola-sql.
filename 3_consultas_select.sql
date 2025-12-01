USE EscolaAprender;

-- Consulta 1: Listar nome do aluno e nome do responsável
-- (Uso de JOIN básico)
SELECT 
    A.nome_completo AS Aluno, 
    R.nome_completo AS Responsavel, 
    R.cpf AS CPF_Responsavel
FROM ALUNO A
INNER JOIN RESPONSAVEL R ON A.id_responsavel = R.id_responsavel;

-- Consulta 2: Listar alunos matriculados na turma do '9º Ano'
-- (Uso de WHERE e JOIN triplo)
SELECT 
    A.nome_completo, 
    T.serie, 
    T.turno
FROM ALUNO A
JOIN MATRICULA M ON A.id_aluno = M.id_aluno
JOIN TURMA T ON M.id_turma = T.id_turma
WHERE T.serie = '9º Ano';

-- Consulta 3: Boletim escolar do aluno 'João Silva'
-- (Uso de JOIN para trazer matéria e notas)
SELECT 
    D.nome_disciplina, 
    B.nota_b1, 
    B.nota_b2, 
    B.faltas
FROM BOLETIM_NOTAS B
JOIN DISCIPLINA D ON B.id_disciplina = D.id_disciplina
JOIN MATRICULA M ON B.id_matricula = M.id_matricula
JOIN ALUNO A ON M.id_aluno = A.id_aluno
WHERE A.nome_completo LIKE 'João Silva%';

-- Consulta 4: Média de carga horária das disciplinas
-- (Função de Agregação)
SELECT AVG(carga_horaria) AS media_horas FROM DISCIPLINA;