PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS yarn_weight (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    meters_from INTEGER NOT NULL,
    meters_to INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS yarn (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    id_yarn_weight INTEGER NOT NULL,
    yardage_m INTEGER NOT NULL,
    weight_g INTEGER NOT NULL,
    price_per_skein REAL NOT NULL,
    machine_wash INTEGER NOT NULL CHECK (machine_wash IN (0, 1)),
    gauge TEXT,
    link TEXT,
    structure TEXT,
    FOREIGN KEY (id_yarn_weight) REFERENCES yarn_weight (id)
        ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS fiber (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    vegan INTEGER NOT NULL CHECK (vegan IN (0, 1)),
    sensitive_skin INTEGER NOT NULL CHECK (sensitive_skin IN (0, 1))
);

CREATE TABLE IF NOT EXISTS season (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS technique (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS project_type (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS skill_level (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    level TEXT
);

CREATE TABLE IF NOT EXISTS composition (
    id_yarn INTEGER NOT NULL,
    id_fiber INTEGER NOT NULL,
    percentage INTEGER NOT NULL,
    PRIMARY KEY (id_yarn, id_fiber),
    FOREIGN KEY (id_yarn) REFERENCES yarn (id)
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    FOREIGN KEY (id_fiber) REFERENCES fiber (id)
        ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS season_fiber (
    id_fiber INTEGER NOT NULL,
    id_season INTEGER NOT NULL,
    PRIMARY KEY (id_fiber, id_season),
    FOREIGN KEY (id_fiber) REFERENCES fiber (id)
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    FOREIGN KEY (id_season) REFERENCES season (id)
        ON UPDATE NO ACTION ON DELETE NO ACTION
);

CREATE TABLE IF NOT EXISTS technique_weight (
    id_weight INTEGER NOT NULL,
    id_technique INTEGER NOT NULL,
    mm_from REAL NOT NULL,
    mm_to REAL NOT NULL,
    PRIMARY KEY (id_weight, id_technique),
    FOREIGN KEY (id_weight) REFERENCES yarn_weight (id)
        ON UPDATE NO ACTION ON DELETE NO ACTION,
    FOREIGN KEY (id_technique) REFERENCES technique (id)
        ON UPDATE NO ACTION ON DELETE NO ACTION
);
