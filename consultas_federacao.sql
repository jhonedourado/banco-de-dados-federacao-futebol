USE federacao;

-- jogadores que participaram do Campeonato Baiano 2026
SELECT j.nome
FROM jogador AS j
WHERE j.cpf_jogador IN (
    SELECT p_j.cpf_jogador
    FROM partida_jogador AS p_j
    WHERE p_j.sigla_campeonato = 'BAIANO' AND p_j.edicao_campeonato = 2026
);

-- clubes profissionais patrocinados pelo Banco Nacional
SELECT t.nome
FROM time AS t
WHERE t.cnpj_time IN (
    SELECT t_p.cnpj_time
    FROM time_patrocinador AS t_p JOIN patrocinador AS p
        ON t_p.cnpj_patrocinador = p.cnpj_patrocinador
    WHERE p.nome = 'Banco Nacional'
);

-- jogadores que nunca marcaram gols
SELECT j.nome
FROM jogador AS j JOIN partida_jogador AS p_j
    ON j.cpf_jogador = p_j.cpf_jogador
GROUP BY j.cpf_jogador
HAVING SUM(p_j.gols_prol) = 0;

-- clubes que nunca participaram de uma partidas como mandante
SELECT t.nome
FROM time AS t
WHERE t.cnpj_time NOT IN (
    SELECT p.cnpj_time_mandante
    FROM partida AS p
);

-- jogadores que atuam como goleiros
SELECT j.nome
FROM jogador AS j
WHERE j.cpf_jogador IN (
    SELECT j_p.cpf_jogador
    FROM jogador_posicao AS j_p
    WHERE j_p.sigla_posicao = 'GOL'
);

-- clubes que nunca participaram de uma partida
SELECT t.nome
FROM time AS t
WHERE NOT EXISTS (
    SELECT 1
    FROM partida AS p
    WHERE t.cnpj_time = p.cnpj_time_visitante
)
AND NOT EXISTS (
    SELECT 1
    FROM partida AS p
    WHERE t.cnpj_time = p.cnpj_time_mandante
);

-- jogadores qua já atuaram em pelo menos 2 clubes diferentes
SELECT cpf_jogador, nome
FROM jogador
WHERE EXISTS (
    SELECT cpf_jogador
    FROM time_jogador
    WHERE cpf_jogador = cpf_jogador
    GROUP BY cpf_jogador
    HAVING COUNT(*) >= 2
);


-- clubes que possuem jogadores que nunca participaram de partidas
SELECT cnpj_time, nome
FROM time
WHERE cnpj_time IN (
    SELECT cnpj_time
    FROM time_jogador
    WHERE cpf_jogador NOT IN (
        SELECT cpf_jogador
        FROM partida_jogador
    )
);
