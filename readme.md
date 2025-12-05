# Rappel ADO
```
DbConnection (→ ConnectionString)

DbCommand (→ Query SQL + Parameter)
  ↳ ExecuteNonQuery : Retourne le nombre de ligne modifié
  ↳ ExecuteScalar   : Retourne la valeur de la 1er cellule (A:1)
  ↳ ExecuteReader   : Parcourir chaque ligne de la réponse (DbDataReader)
```

## DB de la démo

### Planet
- id: INT Autoincrement
- name: VARCHAR(50)
- desc: VARCHAR(5_000) NULL
- nb_moon: INT
- discovery_date: DATE
- solar_system_id: INT

### Star
- id: INT Autoincrement
- name: VARCHAR(50)
- is_dead: BOOLEAN
- solar_system_id: INT

### Solar_System
- id: INT Autoincrement
- name: VARCHAR(50)

### Planetary_Scientist
- id: INT Autoincrement
- first_name: VARCHAR(50)
- last_name: VARCHAR(50)

### Planetary_Scientist__Planet
- planetary_scientist_id: INT
- planet_id: INT


## Structure de l'app

### Models
Representation des éléments de l'application sous forme POCO.

### Repositories
Classe "service" qui expose les actions possible sur les données.
  