CREATE TABLE IF NOT EXISTS registros (
    id SERIAL PRIMARY KEY,
    descripcion TEXT NOT NULL,
    creado_en TIMESTAMP DEFAULT NOW()
);

INSERT INTO registros (descripcion) VALUES ('Registro inicial en maestro');
