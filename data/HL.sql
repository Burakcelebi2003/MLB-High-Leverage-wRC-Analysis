USE HighLeverageAnalysis;

CREATE TABLE Players (
    oyuncu_id INT PRIMARY KEY,
    oyuncu_adi VARCHAR(100) NOT NULL
);

CREATE TABLE PlayerSeasons (
    id INT IDENTITY(1,1) PRIMARY KEY,
    oyuncu_id INT NOT NULL,
    sezon INT NOT NULL,
    hl_wrc_plus FLOAT,
    genel_wrc_plus FLOAT,

    FOREIGN KEY (oyuncu_id)
        REFERENCES Players(oyuncu_id),

    CONSTRAINT UQ_PlayerSeason
        UNIQUE (oyuncu_id, sezon)
);

SELECT
    ps.oyuncu_id,
    p.oyuncu_adi,
    ps.sezon,
    ps.hl_wrc_plus,
    ps.genel_wrc_plus,
    next_ps.genel_wrc_plus AS sonraki_sezon_wrc_plus

FROM PlayerSeasons ps

INNER JOIN Players p
    ON ps.oyuncu_id = p.oyuncu_id

LEFT JOIN PlayerSeasons next_ps
    ON ps.oyuncu_id = next_ps.oyuncu_id
    AND next_ps.sezon = ps.sezon + 1

ORDER BY
    ps.oyuncu_id,
    ps.sezon;