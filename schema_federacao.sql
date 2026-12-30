DROP DATABASE IF EXISTS federacao;

CREATE DATABASE federacao;

USE federacao;

CREATE TABLE tipo (
    id_tipo INT,
    descricao VARCHAR(12) NOT NULL,

    CONSTRAINT pk_tipo
        PRIMARY KEY (id_tipo)
);

CREATE TABLE time (
    cnpj_time CHAR(14),
    nome VARCHAR(64) NOT NULL,
    cidade VARCHAR(32) NOT NULL,
    ano CHAR(4) NOT NULL,
    id_tipo INT,

    CONSTRAINT pk_time
        PRIMARY KEY (cnpj_time),
    CONSTRAINT fk_time_tipo
        FOREIGN KEY (id_tipo) REFERENCES tipo(id_tipo)
);

CREATE TABLE patrocinador (
    cnpj_patrocinador CHAR(14),
    nome VARCHAR(64) NOT NULL,

    CONSTRAINT pk_patrocinador
        PRIMARY KEY (cnpj_patrocinador)
);

CREATE TABLE time_patrocinador (
    cnpj_time CHAR(14),
    cnpj_patrocinador CHAR(14),

    CONSTRAINT pk_time_patrocinador
        PRIMARY KEY (cnpj_time, cnpj_patrocinador),
    CONSTRAINT fk_time_patrocinador_time
        FOREIGN KEY (cnpj_time) REFERENCES time(cnpj_time),
    CONSTRAINT fk_time_patrocinador_patrocinador
        FOREIGN KEY (cnpj_patrocinador) REFERENCES patrocinador(cnpj_patrocinador)
);

CREATE TABLE diretor (
    cpf_diretor CHAR(11),
    nome VARCHAR(64) NOT NULL,
    sobre VARCHAR(256),
    cnpj_time CHAR(14),

    CONSTRAINT pk_diretor
        PRIMARY KEY (cpf_diretor),
    CONSTRAINT fk_diretor_time
        FOREIGN KEY (cnpj_time) REFERENCES time(cnpj_time)
);

CREATE TABLE uniforme (
    num_uniforme INT,
    descricao VARCHAR(256),
    cnpj_time CHAR(14),

    CONSTRAINT pk_uniforme
        PRIMARY KEY (num_uniforme, cnpj_time),
    CONSTRAINT fk_uniforme_time
        FOREIGN KEY (cnpj_time) REFERENCES time(cnpj_time)
);

CREATE TABLE cor (
    id_cor INT AUTO_INCREMENT,
    nome VARCHAR(32) NOT NULL,
    descricao VARCHAR(256),

    CONSTRAINT pk_cor
        PRIMARY KEY (id_cor)
);

CREATE TABLE uniforme_cor (
    num_uniforme INT,
    cnpj_time CHAR(14),
    id_cor INT,

    CONSTRAINT pk_uniforme_cor
        PRIMARY KEY (num_uniforme, cnpj_time, id_cor),
    CONSTRAINT fk_uniforme_cor_uniforme
        FOREIGN KEY (num_uniforme, cnpj_time) REFERENCES uniforme(num_uniforme, cnpj_time),
    CONSTRAINT fk_uniforme_cor_cor
        FOREIGN KEY (id_cor) REFERENCES cor(id_cor)
);

CREATE TABLE jogador (
    cpf_jogador CHAR(11),
    nome VARCHAR(64) NOT NULL,

    CONSTRAINT pk_jogador
        PRIMARY KEY (cpf_jogador)
);

CREATE TABLE time_jogador (
    cnpj_time CHAR(14),
    cpf_jogador CHAR(11),

    CONSTRAINT pk_time_jogador
        PRIMARY KEY (cnpj_time, cpf_jogador),
    CONSTRAINT fk_time_jogador_time
        FOREIGN KEY (cnpj_time) REFERENCES time(cnpj_time),
    CONSTRAINT fk_time_jogador_jogador
        FOREIGN KEY (cpf_jogador) REFERENCES jogador(cpf_jogador)
);

CREATE TABLE posicao (
    sigla_posicao VARCHAR(4),
    nome VARCHAR(32) NOT NULL,

    CONSTRAINT pk_posicao
        PRIMARY KEY (sigla_posicao)
);

CREATE TABLE jogador_posicao (
    cpf_jogador CHAR(11),
    sigla_posicao VARCHAR (4),

    CONSTRAINT pk_jogador_posicao
        PRIMARY KEY (cpf_jogador, sigla_posicao),
    CONSTRAINT fk_jogador_posicao_jogador
        FOREIGN KEY (cpf_jogador) REFERENCES jogador(cpf_jogador),
    CONSTRAINT fk_jogador_posicao_posicao
        FOREIGN KEY (sigla_posicao) REFERENCES posicao(sigla_posicao)
);

CREATE TABLE federacao (
    cnpj_federacao CHAR(14),
    nome VARCHAR(64) NOT NULL,

    CONSTRAINT pk_federacao
        PRIMARY KEY (cnpj_federacao)
);

CREATE TABLE campeonato (
    sigla_campeonato VARCHAR(8),
    nome VARCHAR(64) NOT NULL,
    edicao_campeonato INT,
    cnpj_federacao CHAR(14),

    CONSTRAINT pk_campeonato
        PRIMARY KEY (sigla_campeonato, edicao_campeonato),
    CONSTRAINT fk_campeonato_federacao
        FOREIGN KEY (cnpj_federacao) REFERENCES federacao(cnpj_federacao)
);

CREATE TABLE arbitro (
    rg_arbitro VARCHAR(9),
    nome VARCHAR(64) NOT NULL,

    CONSTRAINT pk_arbitro
        PRIMARY KEY (rg_arbitro)
);

CREATE TABLE habilitacao (
    tipo_habilitacao INT,
    nome VARCHAR(32) NOT NULL,
    descricao VARCHAR(256),

    CONSTRAINT pk_habilitacao
        PRIMARY KEY (tipo_habilitacao)
);

CREATE TABLE arbitro_habilitacao (
    rg_arbitro VARCHAR(9),
    tipo_habilitacao INT,

    CONSTRAINT pk_arbitro_habilitacao
        PRIMARY KEY (rg_arbitro, tipo_habilitacao),
    CONSTRAINT fk_arbitro_habilitacao_arbitro
        FOREIGN KEY (rg_arbitro) REFERENCES arbitro(rg_arbitro),
    CONSTRAINT fk_arbitro_habilitacao_habilitacao
        FOREIGN KEY (tipo_habilitacao) REFERENCES habilitacao(tipo_habilitacao)
);

CREATE TABLE partida (
    num_partida INT,
    data DATE NOT NULL,
    local VARCHAR(64) NOT NULL,
    sigla_campeonato VARCHAR(8),
    edicao_campeonato INT,
    rg_arbitro VARCHAR(9),
    cnpj_time_visitante CHAR(14),
    cnpj_time_mandante CHAR(14),

    CONSTRAINT pk_partida
        PRIMARY KEY (num_partida, sigla_campeonato, edicao_campeonato),
    CONSTRAINT fk_partida_campeonato
        FOREIGN KEY (sigla_campeonato, edicao_campeonato) REFERENCES campeonato(sigla_campeonato, edicao_campeonato),
    CONSTRAINT fk_partida_arbitro
        FOREIGN KEY (rg_arbitro) REFERENCES arbitro(rg_arbitro),
    CONSTRAINT fk_partida_time_visitante
        FOREIGN KEY (cnpj_time_visitante) REFERENCES time(cnpj_time),
    CONSTRAINT fk_partida_time_mandante
        FOREIGN KEY (cnpj_time_mandante) REFERENCES time(cnpj_time)
);

CREATE TABLE partida_jogador (
    num_partida INT,
    sigla_campeonato VARCHAR(8),
    edicao_campeonato INT,
    cpf_jogador CHAR(11),
    gols_prol INT DEFAULT 0,
    gols_contra INT DEFAULT 0,

    CONSTRAINT pk_partida_jogador
        PRIMARY KEY (num_partida, sigla_campeonato, edicao_campeonato, cpf_jogador),
    CONSTRAINT fk_partida_jogador_partida
        FOREIGN KEY (num_partida, sigla_campeonato, edicao_campeonato) REFERENCES partida(num_partida, sigla_campeonato, edicao_campeonato),
    CONSTRAINT fk_partida_jogador_jogador
        FOREIGN KEY (cpf_jogador) REFERENCES jogador(cpf_jogador)
);
