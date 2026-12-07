BEGIN;

CREATE TABLE IF NOT EXISTS sistema_agua.ativo_linear (
    latitude numeric(10, 7) GENERATED ALWAYS AS (st_y(st_pointonsurface(geom))) STORED,
    longitude numeric(10, 7) GENERATED ALWAYS AS (st_x(st_pointonsurface(geom))) STORED,
    geom GEOMETRY (LINESTRING, 4674) NOT NULL,
    comprimento numeric GENERATED ALWAYS AS (round(st_length(geom::geography)::numeric, 2)) STORED
)
INHERITS (
    sistema_agua.ativo
);

CREATE INDEX ON sistema_agua.ativo_linear USING gist (geom);
CREATE INDEX ON sistema_agua.ativo_linear (comprimento);

COMMIT;
