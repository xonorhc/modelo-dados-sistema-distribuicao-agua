BEGIN;

CREATE TABLE IF NOT EXISTS sistema_agua.ativo_poligonal (
    latitude numeric(10, 7) GENERATED ALWAYS AS (st_y(st_centroid(geom))) STORED,
    longitude numeric(10, 7) GENERATED ALWAYS AS (st_x(st_centroid(geom))) STORED,
    geom GEOMETRY (POLYGON, 4674),
    area numeric GENERATED ALWAYS AS (round(st_area(geom::geography)::numeric, 2)) STORED,
    perimetro numeric GENERATED ALWAYS AS (round(st_perimeter(geom::geography)::numeric, 2)) STORED
)
INHERITS (
    sistema_agua.ativo
);

CREATE INDEX ON sistema_agua.ativo_poligonal USING gist (geom);
CREATE INDEX ON sistema_agua.ativo_poligonal (area);
CREATE INDEX ON sistema_agua.ativo_poligonal (perimetro);

COMMIT;
