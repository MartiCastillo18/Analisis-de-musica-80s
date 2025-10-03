drop database if exists musica_80s;
create database musica_80s;
use musica_80s;

-- TABLA ARTISTA --
CREATE TABLE Artista (
	id_artista INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_artista VARCHAR(100) NOT NULL
);

-- TABLA AÑO --
CREATE TABLE Año ( 
	id_año INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    año INT NOT NULL
);

-- TABLA TIME_SIGNATURE --
CREATE TABLE Time_Signature (
	id_time_sig INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    valor_time_sig INT NOT NULL
);

-- TABLA KEY --
CREATE TABLE Keey (
	id_key INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    valor_key INT NOT NULL
);

-- TABLA MODE --
CREATE TABLE Modee (
	id_mode INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    valor_mode INT NOT NULL
); 

-- TABLA CANCIONES --
CREATE TABLE Cancion (
	id_cancion INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    nombre_cancion VARCHAR(200) NOT NULL,
    id_artista INT NOT NULL,
    id_año INT NOT NULL,
    id_time_sig INT NOT NULL,
    id_key INT NOT NULL,
    id_mode INT NOT NULL,
    duration TIME NOT NULL,
    danceability FLOAT NOT NULL,
    energy FLOAT NOT NULL,
    loadness DECIMAL(10, 8) NOT NULL,
    speechiness FLOAT NOT NULL,
    acousticness FLOAT NOT NULL,
    instrumentalness DECIMAL(10, 9) NOT NULL,
    liveness FLOAT NOT NULL,
    valence FLOAT NOT NULL,
    tempo FLOAT NOT NULL, 
    popularity INT NOT NULL,
    FOREIGN KEY (id_artista) REFERENCES Artista(id_artista),
    FOREIGN KEY (id_año) REFERENCES Año(id_año),
    FOREIGN KEY (id_time_sig) REFERENCES Time_Signature(id_time_sig),
    FOREIGN KEY (id_key) REFERENCES Keey(id_key),
    FOREIGN KEY (id_mode) REFERENCES Modee(id_mode)
);

