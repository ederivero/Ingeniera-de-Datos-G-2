
DROP TABLE IF EXISTS productos;
DROP TABLE IF EXISTS sucursales;

CREATE TABLE sucursales (
    cod_sucursal VARCHAR(10) PRIMARY KEY,
    nombre       VARCHAR(80) NOT NULL,
    distrito     VARCHAR(60) NOT NULL
);

CREATE TABLE productos (
    sku       VARCHAR(12) PRIMARY KEY,
    nombre    VARCHAR(120) NOT NULL,
    categoria VARCHAR(60) NOT NULL,
    precio    NUMERIC(8,2) NOT NULL CHECK (precio > 0)
);

INSERT INTO sucursales (cod_sucursal, nombre, distrito) VALUES
('SUC-01', 'Misti Centro',         'Arequipa'),
('SUC-02', 'Misti Cayma',          'Cayma'),
('SUC-03', 'Misti Yanahuara',      'Yanahuara'),
('SUC-04', 'Misti Cerro Colorado', 'Cerro Colorado');

INSERT INTO productos (sku, nombre, categoria, precio) VALUES
('MED-01', 'Paracetamol 500 mg x 10 tab',      'Analgésicos',  3.50),
('MED-02', 'Ibuprofeno 400 mg x 10 tab',       'Analgésicos',  5.20),
('MED-03', 'Naproxeno 550 mg x 10 tab',        'Analgésicos',  8.90),
('MED-04', 'Panadol Antigripal x 12 tab',      'Antigripales', 18.90),
('MED-05', 'Jarabe para la tos 120 ml',        'Antigripales', 22.00),
('MED-06', 'Pastillas para la garganta x 16',  'Antigripales',  9.80),
('MED-07', 'Vitamina C 1 g x 10',              'Vitaminas',    16.50),
('MED-08', 'Multivitamínico x 30 cap',         'Vitaminas',    45.00),
('MED-09', 'Omega 3 x 60 cáp',                 'Vitaminas',    52.90),
('MED-10', 'Protector solar FPS 50 120 ml',    'Cuidado personal', 69.90),
('MED-11', 'Alcohol en gel 500 ml',            'Cuidado personal',  9.90),
('MED-12', 'Pasta dental 90 g',                'Cuidado personal',  6.50);

SELECT 'sucursales' AS tabla, COUNT(*) FROM sucursales
UNION ALL SELECT 'productos', COUNT(*) FROM productos;
