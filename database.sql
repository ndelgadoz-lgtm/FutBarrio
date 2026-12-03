-- 1. Crear la base de datos y seleccionarla
CREATE DATABASE IF NOT EXISTS futbarrio CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE futbarrio;

-- 2. Tabla de Usuarios (conectada con Google OAuth)
CREATE TABLE Usuaris (
    id INT AUTO_INCREMENT PRIMARY KEY,
    google_id VARCHAR(100) UNIQUE NOT NULL,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    avatar_url VARCHAR(255),
    dorsal_preferit INT DEFAULT 10,
    creat_el TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Tabla de Pistas (s'Arenal de Palma y Llucmajor)
CREATE TABLE Pistes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(150) NOT NULL,
    barri VARCHAR(100) NOT NULL,
    latitud DECIMAL(10, 7) NOT NULL,
    longitud DECIMAL(10, 7) NOT NULL
);

-- 4. Tabla de Partidos
CREATE TABLE Partits (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pista_id INT NOT NULL,
    creador_id INT NOT NULL,
    data_hora DATETIME NOT NULL,
    places_totals INT NOT NULL DEFAULT 10,
    estat ENUM('Obert', 'Complet', 'Finalitzat') DEFAULT 'Obert',
    avis_1h_enviat BOOLEAN DEFAULT FALSE,
    avis_puntuacio_enviat BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (pista_id) REFERENCES Pistes(id) ON DELETE CASCADE,
    FOREIGN KEY (creador_id) REFERENCES Usuaris(id) ON DELETE CASCADE
);

-- 5. Tabla de Inscripciones (Equipos y Dorsales)
CREATE TABLE Inscripcions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    partit_id INT NOT NULL,
    usuari_id INT NOT NULL,
    equip ENUM('A', 'B') NOT NULL,
    dorsal INT NOT NULL,
    UNIQUE KEY unic_usuari_partit (partit_id, usuari_id),
    UNIQUE KEY unic_dorsal_equip (partit_id, equip, dorsal),
    FOREIGN KEY (partit_id) REFERENCES Partits(id) ON DELETE CASCADE,
    FOREIGN KEY (usuari_id) REFERENCES Usuaris(id) ON DELETE CASCADE
);

-- 6. Tabla de Valoraciones (Puntuación 1-10 post-partido)
CREATE TABLE Valoracions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    partit_id INT NOT NULL,
    evaluador_id INT NOT NULL,
    evaluat_id INT NOT NULL,
    puntuacio TINYINT NOT NULL CHECK (puntuacio BETWEEN 1 AND 10),
    UNIQUE KEY unic_vot (partit_id, evaluador_id, evaluat_id),
    FOREIGN KEY (partit_id) REFERENCES Partits(id) ON DELETE CASCADE,
    FOREIGN KEY (evaluador_id) REFERENCES Usuaris(id) ON DELETE CASCADE,
    FOREIGN KEY (evaluat_id) REFERENCES Usuaris(id) ON DELETE CASCADE
);

-- 7. Insertar las 6 pistas reales de s'Arenal (Palma y Llucmajor)
INSERT INTO Pistes (nom, barri, latitud, longitud) VALUES
('Pista de Fútbol Av. d''Amèrica', 's''Arenal  Ses Cadenes', 39.5038000, 2.7544000),
('Pista Municipal Polideportiva S''Arenal', 's''Arenal', 39.5005000, 2.7532000),
('Campo de Fútbol de s''Arenal', 's''Arenal', 39.4988000, 2.7585000),
('Poliesportiu Municipal S''Arenal', 's''Arenal', 39.5021000, 2.7568000),
('Polideportivo Municipal Toni Servera', 'Platja de Palma', 39.5142000, 2.7478000),
('Polideportivo Municipal de Llucmajor', 'Llucmajor', 39.4882000, 2.8915000);