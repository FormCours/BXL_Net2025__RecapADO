-- ==============================
-- Structrue de la base de donnée
-- ==============================

-- Création de la base de données
CREATE DATABASE [astro_db];
GO


-- Utilisation de la base de données précédement créer
USE [astro_db];
GO


-- Création des tables pour la démo
CREATE TABLE [solar_system] (
    [id] INT IDENTITY NOT NULL,
    [name] VARCHAR(50) NOT NULL,
    CONSTRAINT [PK__solar_system] PRIMARY KEY ([id]),
    CONSTRAINT [UK_solar_system__name] UNIQUE ([name])
);
GO

CREATE TABLE [planet] (
    [id] INT IDENTITY NOT NULL,
    [name] VARCHAR(50) NOT NULL,
    [desc] VARCHAR(5000) NULL,
    [nb_moon] INT NOT NULL,
    [discovery_date] DATE NOT NULL,
    [solar_system_id] INT NOT NULL,
    CONSTRAINT [PK__planet] PRIMARY KEY ([id]),
    CONSTRAINT [UK_planet__name] UNIQUE ([name]),
    CONSTRAINT [FK__planet__solar_system_id]
        FOREIGN KEY ([solar_system_id])
        REFERENCES [solar_system]([id])
);
GO

CREATE TABLE [star] (
    [id] INT IDENTITY NOT NULL,
    [name] VARCHAR(50) NOT NULL,
    [is_dead] BIT NOT NULL,
    [solar_system_id] INT NOT NULL,
    CONSTRAINT [PK__star] PRIMARY KEY ([id]),
    CONSTRAINT [UK_star__name] UNIQUE ([name]),
    CONSTRAINT [FK__star__solar_system_id] 
        FOREIGN KEY ([solar_system_id])
        REFERENCES [solar_system]([id])
);
GO

CREATE TABLE [planetary_scientist] (
    [id] INT IDENTITY NOT NULL,
    [first_name] VARCHAR(50) NOT NULL,
    [last_name] VARCHAR(50) NOT NULL,
    CONSTRAINT [PK__planetary_scientist] PRIMARY KEY ([id])
);
GO

CREATE TABLE [planetary_scientist__planet] (
    [planetary_scientist_id] INT NOT NULL,
    [planet_id] INT NOT NULL,
    CONSTRAINT [PK__planetary_scientist__planet] PRIMARY KEY ([planetary_scientist_id], [planet_id]),
    CONSTRAINT [FK__planetary_scientist__planet__planetary_scientist_id] 
        FOREIGN KEY ([planetary_scientist_id])
        REFERENCES [planetary_scientist]([id]),
    CONSTRAINT [FK__planetary_scientist__planet__planet_id] 
        FOREIGN KEY ([planet_id])
        REFERENCES [planet]([id])
);
GO


-- ==============================
-- Données : systèmes solaires
-- ==============================
INSERT INTO [solar_system] ([name]) VALUES
('solar_system'),              -- notre système solaire
('alpha_centauri_system'),     -- système avec plusieurs étoiles
('elysium_system'),            -- système avec une seule étoile
('thanatos_system');           -- système "mort"
GO

-- Étoiles
INSERT INTO [star] ([name], [is_dead], [solar_system_id]) VALUES
('sun', 0, 1),
('alpha_centauri_a', 0, 2),
('alpha_centauri_b', 0, 2),
('proxima_centauri', 0, 2),
('elysium_star', 0, 3),
('thanatos_star', 1, 4);
GO

-- Planètes du système solaire
INSERT INTO [planet] ([name], [desc], [nb_moon], [discovery_date], [solar_system_id]) VALUES
('mercury', 'Petite planète rocheuse', 0, '0001-01-01', 1),
('venus', 'Planète chaude et dense', 0, '0001-01-01', 1),
('earth', 'Planète bleue, habitée', 1, '0001-01-01', 1),
('mars', 'Planète rouge', 2, '0001-01-01', 1),
('jupiter', 'Géante gazeuse', 79, '0001-01-01', 1),
('saturn', 'Géante gazeuse avec anneaux', 83, '0001-01-01', 1),
('uranus', 'Géante glacée', 27, '0001-01-01', 1),
('neptune', 'Géante glacée bleue', 14, '0001-01-01', 1);
GO

-- Planètes fictives Alpha Centauri
INSERT INTO [planet] ([name], [desc], [nb_moon], [discovery_date], [solar_system_id]) VALUES
('alpha_prime', 'Planète rocheuse fictive', 0, '1980-05-12', 2),
('alpha_minor', 'Planète gazeuse fictive', 3, '1995-07-23', 2),
('alpha_oceanus', 'Planète océanique fictive', 2, '2001-09-14', 2),
('alpha_terra', 'Planète tempérée fictive', 1, '2015-04-20', 2);
GO

-- Planètes fictives Elysium
INSERT INTO [planet] ([name], [desc], [nb_moon], [discovery_date], [solar_system_id]) VALUES
('elysium_one', 'Planète tempérée fictive', 1, '2005-03-15', 3),
('elysium_two', 'Planète désertique fictive', 0, '2008-06-10', 3),
('elysium_three', 'Planète glacée fictive', 4, '2012-12-01', 3);
GO

-- Planètes fictives Thanatos
INSERT INTO [planet] ([name], [desc], [nb_moon], [discovery_date], [solar_system_id]) VALUES
('thanatos_one', 'Planète glacée fictive', 0, '2010-11-02', 4),
('thanatos_two', 'Planète volcanique fictive', 1, '2013-08-19', 4);
GO

-- ==============================
-- Scientifiques
-- ==============================
INSERT INTO [planetary_scientist] ([first_name], [last_name]) VALUES
('Galileo', 'Galilei'),
('Ada', 'Lovelace'),
('Carl', 'Sagan'),
('Marie', 'Curie'),
('Neil', 'Armstrong'),
('Katherine', 'Johnson');
GO

-- ==============================
-- Découvertes
-- ==============================
-- Galileo découvre Mars en solo
INSERT INTO [planetary_scientist__planet]
SELECT 1, [id] FROM [planet] WHERE [name] = 'mars';

-- Ada Lovelace participe à plusieurs découvertes
INSERT INTO [planetary_scientist__planet]
SELECT 2, [id] FROM [planet] WHERE [name] IN ('alpha_prime','elysium_one','jupiter');

-- Groupe (Carl, Marie, Neil) découvre alpha_minor et saturn
INSERT INTO [planetary_scientist__planet]
SELECT 3, [id] FROM [planet] WHERE [name] IN ('alpha_minor','saturn');
INSERT INTO [planetary_scientist__planet]
SELECT 4, [id] FROM [planet] WHERE [name] IN ('alpha_minor','saturn');
INSERT INTO [planetary_scientist__planet]
SELECT 5, [id] FROM [planet] WHERE [name] = 'alpha_minor';

-- Groupe (Ada, Katherine) découvre thanatos_one et neptune
INSERT INTO [planetary_scientist__planet]
SELECT 2, [id] FROM [planet] WHERE [name] IN ('thanatos_one','neptune');
INSERT INTO [planetary_scientist__planet]
SELECT 6, [id] FROM [planet] WHERE [name] IN ('thanatos_one','neptune');

-- Earth attribuée à Carl Sagan
INSERT INTO [planetary_scientist__planet]
SELECT 3, [id] FROM [planet] WHERE [name] = 'earth';

-- Autres planètes du système solaire attribuées
INSERT INTO [planetary_scientist__planet]
SELECT 4, [id] FROM [planet] WHERE [name] = 'mercury';
INSERT INTO [planetary_scientist__planet]
SELECT 5, [id] FROM [planet] WHERE [name] = 'venus';
INSERT INTO [planetary_scientist__planet]
SELECT 1, [id] FROM [planet] WHERE [name] = 'uranus';
GO