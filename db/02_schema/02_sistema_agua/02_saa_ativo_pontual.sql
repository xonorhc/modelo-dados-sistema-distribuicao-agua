BEGIN;

CREATE TABLE IF NOT EXISTS sistema_agua.ativo_pontual (
    latitude numeric(10, 7) GENERATED ALWAYS AS (st_y(geom)) STORED,
    longitude numeric(10, 7) GENERATED ALWAYS AS (st_x(geom)) STORED,
    geom GEOMETRY (POINT, 4674),
    rotacao_simbolo smallint DEFAULT 0,
    CONSTRAINT chk_ativo_pontual_rotacao_simbolo_limite CHECK (rotacao_simbolo BETWEEN 0 AND 359)
)
INHERITS (
    sistema_agua.ativo
);

CREATE INDEX ON sistema_agua.ativo_pontual USING gist (geom);

COMMIT;
