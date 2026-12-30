USE federacao;

DROP PROCEDURE IF EXISTS gerar_classificacao;

DELIMITER //
CREATE PROCEDURE gerar_classificacao(
    IN p_sigla_campeonato VARCHAR(8),
    IN p_edicao_campeonato INT
)
BEGIN
    DECLARE v_fim, v_contador_partida, v_gols_mandante, v_gols_visitante, v_pontos_visitante, v_pontos_mandante INT DEFAULT 0;
    DECLARE v_num_partida, v_gols_prol, v_gols_contra INT;
    DECLARE v_cnpj_visitante, v_cnpj_visitante_antes, v_cnpj_mandante, v_cnpj_mandante_antes, v_cnpj_jogador CHAR(14);
    DECLARE v_cpf_jogador CHAR(11);
    DECLARE v_nome_visitante, v_nome_mandante VARCHAR(64);

    DECLARE c_partidas CURSOR FOR
        SELECT p.num_partida, p.cnpj_time_visitante, p.cnpj_time_mandante, 
            p_j.cpf_jogador, p_j.gols_prol, p_j.gols_contra
        FROM partida AS p JOIN partida_jogador AS p_j ON 
            p.num_partida = p_j.num_partida 
            AND p.sigla_campeonato = p_j.sigla_campeonato 
            AND p.edicao_campeonato = p_j.edicao_campeonato
        WHERE p_sigla_campeonato = p.sigla_campeonato
            AND p_edicao_campeonato = p.edicao_campeonato
        ORDER BY p.num_partida;
    
    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET v_fim = 1;

    OPEN c_partidas;

    DROP TEMPORARY TABLE IF EXISTS classificacao;

    CREATE TEMPORARY TABLE classificacao (
        nome_time VARCHAR(64),
        pontos INT DEFAULT 0,

        CONSTRAINT pk_classificação
            PRIMARY KEY (nome_time)
    );

    INSERT INTO classificacao(nome_time)
    SELECT nome
    FROM time AS t
    WHERE t.cnpj_time IN (
        SELECT p.cnpj_time_visitante
        FROM partida AS p
        WHERE p_sigla_campeonato = p.sigla_campeonato AND p_edicao_campeonato = p.edicao_campeonato
    ) OR t.cnpj_time IN (
        SELECT p.cnpj_time_mandante
        FROM partida AS p
        WHERE p_sigla_campeonato = p.sigla_campeonato AND p_edicao_campeonato = p.edicao_campeonato
    );

    leitura: LOOP
        FETCH c_partidas INTO v_num_partida, v_cnpj_visitante, v_cnpj_mandante, v_cpf_jogador, v_gols_prol, v_gols_contra;

        IF v_contador_partida = 0 AND v_fim = 0 THEN
            SET v_contador_partida = v_num_partida;
            SET v_cnpj_visitante_antes = v_cnpj_visitante;
            SET v_cnpj_mandante_antes = v_cnpj_mandante;
        END IF;

        IF (v_num_partida <> v_contador_partida OR v_fim = 1) AND v_contador_partida <> 0 THEN
            SET v_nome_visitante = (SELECT nome FROM time AS t WHERE t.cnpj_time = v_cnpj_visitante_antes);
            SET v_nome_mandante = (SELECT nome FROM time AS t WHERE t.cnpj_time = v_cnpj_mandante_antes);

            IF v_gols_visitante > v_gols_mandante THEN
                UPDATE classificacao AS c
                SET c.pontos = c.pontos + 3
                WHERE c.nome_time = v_nome_visitante;
            ELSEIF v_gols_visitante < v_gols_mandante THEN
                UPDATE classificacao AS c
                SET c.pontos = c.pontos + 3
                WHERE c.nome_time = v_nome_mandante;
            ELSE
                UPDATE classificacao AS c
                SET c.pontos = c.pontos + 1
                WHERE c.nome_time = v_nome_visitante;
                UPDATE classificacao AS c
                SET c.pontos = c.pontos + 1
                WHERE c.nome_time = v_nome_mandante;
            END IF;

            SET v_gols_visitante = 0;
            SET v_gols_mandante = 0;
            SET v_contador_partida = v_num_partida;
            SET v_cnpj_visitante_antes = v_cnpj_visitante;
            SET v_cnpj_mandante_antes = v_cnpj_mandante;
        END IF;

        IF v_fim = 1 THEN
            LEAVE leitura;
        END IF;

        SET v_cnpj_jogador = (SELECT cnpj_time FROM time_jogador AS t_j WHERE t_j.cpf_jogador =  v_cpf_jogador);
        IF v_cnpj_jogador = v_cnpj_visitante THEN
            SET v_gols_visitante = v_gols_visitante + v_gols_prol;
            SET v_gols_mandante = v_gols_mandante + v_gols_contra;
        ELSE
            SET v_gols_mandante = v_gols_mandante + v_gols_prol;
            SET v_gols_visitante = v_gols_visitante + v_gols_contra;
        END IF;
    END LOOP;

    CLOSE c_partidas;

    SELECT nome_time, pontos
    FROM classificacao
    ORDER BY pontos DESC;
END
DELIMITER ;

CALL gerar_classificacao('BAIANO', 2026);
