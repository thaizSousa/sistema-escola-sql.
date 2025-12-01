USE EscolaAprender;

-- === ATUALIZAÇÕES (UPDATE) ===

-- 1. Atualizar o endereço de um responsável
UPDATE RESPONSAVEL 
SET endereco_logradouro = 'Rua Nova, 200', endereco_bairro = 'Sul' 
WHERE id_responsavel = 1;

-- 2. Corrigir a nota do bimestre 1 de um aluno específico na disciplina 1
UPDATE BOLETIM_NOTAS 
SET nota_b1 = 9.5 
WHERE id_matricula = 1 AND id_disciplina = 1;

-- 3. Mudar o turno de uma turma
UPDATE TURMA 
SET turno = 'Matutino' 
WHERE id_turma = 2;


-- === REMOÇÕES (DELETE) ===

-- 1. Deletar um telefone específico
DELETE FROM TELEFONE 
WHERE id_telefone = 2;

-- 2. Deletar uma disciplina que foi criada errado (exemplo hipotético com ID alto)
-- Vamos criar uma disciplina teste só para deletar
INSERT INTO DISCIPLINA (nome_disciplina) VALUES ('Teste');
DELETE FROM DISCIPLINA 
WHERE nome_disciplina = 'Teste';

-- 3. Remover notas de faltas zeradas (limpeza) - CUIDADO: Exemplo didático
DELETE FROM BOLETIM_NOTAS 
WHERE faltas = 0 AND id_nota = 999; -- Condição segura para não apagar dados reais sem querer