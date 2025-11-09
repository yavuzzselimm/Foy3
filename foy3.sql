CREATE DATABASE FOY3;
GO

USE FOY3;
GO

CREATE TABLE Birimler (
    birim_id INT NOT NULL PRIMARY KEY,
    birim_ad CHAR(25) NOT NULL
);

CREATE TABLE Calisanlar (
    calisan_id INT NOT NULL PRIMARY KEY,
    ad CHAR(25),
    soyad CHAR(25),
    maas INT,
    katilma_tarihi DATETIME,
    calisan_birim_id INT NOT NULL,
    FOREIGN KEY (calisan_birim_id) REFERENCES Birimler(birim_id)
);

CREATE TABLE Ikramiye (
    ikramiye_calisan_id INT NOT NULL,
    ikramiye_ucret INT,
    ikramiye_tarih DATETIME,
    FOREIGN KEY (ikramiye_calisan_id) REFERENCES Calisanlar(calisan_id)
);

CREATE TABLE Unvan (
    unvan_calisan_id INT NOT NULL,    
    unvan_calisan CHAR(25),  
    unvan_tarih DATETIME,    
    FOREIGN KEY (unvan_calisan_id) REFERENCES Calisanlar(calisan_id) 
);


INSERT INTO Birimler (birim_id, birim_ad)
VALUES
(1, 'Yazýlým'),
(2, 'Donaným'),
(3, 'Güvenlik');


SELECT * FROM Birimler;


INSERT INTO Calisanlar (calisan_id, ad, soyad, maas, katilma_tarihi, calisan_birim_id)
VALUES
(1, 'Ýsmail', 'Ýþeri',   100000, '2014-02-20', 1),
(2, 'Hami',    'Satýlmýþ', 80000, '2014-06-11', 1),
(3, 'Durmuþ',  'Þahin',   300000, '2014-02-20', 2),
(4, 'Kaðan',   'Yazar',   500000, '2014-02-20', 3),
(5, 'Meryem',  'Soysalý', 500000, '2014-06-11', 3),
(6, 'Duygu',   'Akþehir', 200000, '2014-06-11', 2),
(7, 'Kübra',   'Seyhan',   75000, '2014-01-20', 1),
(8, 'Gülcan',  'Yýldýz',   90000, '2014-04-11', 3);


SELECT * FROM Calisanlar;


INSERT INTO Ikramiye (ikramiye_calisan_id, ikramiye_ucret, ikramiye_tarih)
VALUES
(1, 5000, '2016-02-20'),
(2, 3000, '2016-06-11'),
(3, 4000, '2016-02-20'),
(1, 4500, '2016-02-20'),
(2, 3500, '2016-06-11');

SELECT * FROM Ikramiye;

INSERT INTO Unvan (unvan_calisan_id, unvan_calisan, unvan_tarih)
VALUES
(1, 'Yönetici', '2016-02-20'),
(2, 'Personel', '2016-06-11'),
(8, 'Personel', '2016-06-11'),
(5, 'Müdür', '2016-06-11'),
(4, 'Yönetici Yardýmcýsý', '2016-06-11'),
(7, 'Personel', '2016-06-11'),
(6, 'Takým Lideri', '2016-06-11'),
(3, 'Takým Lideri', '2016-06-11');

SELECT * FROM Unvan;


--3
SELECT 
    C.ad, 
    C.soyad, 
    C.maas
FROM 
    Calisanlar AS C
    INNER JOIN Birimler AS B 
        ON C.calisan_birim_id = B.birim_id
WHERE 
    B.birim_ad IN ('Yazýlým', 'Donaným');

--4
SELECT 
    ad, 
    soyad, 
    maas
FROM 
    Calisanlar
WHERE 
    maas = (SELECT MAX(maas) FROM Calisanlar);

--5
SELECT 
    B.birim_ad AS [Birim Adý],
    COUNT(C.calisan_id) AS [Çalýþan Sayýsý]
FROM 
    Birimler AS B
    INNER JOIN Calisanlar AS C 
        ON B.birim_id = C.calisan_birim_id
GROUP BY 
    B.birim_ad;

--6
SELECT 
    unvan_calisan AS [Unvan Adý],
    COUNT(unvan_calisan_id) AS [Çalýþan Sayýsý]
FROM 
    Unvan
GROUP BY 
    unvan_calisan
HAVING 
    COUNT(unvan_calisan_id) > 1;

--7
SELECT 
    ad,
    soyad,
    maas
FROM 
    Calisanlar
WHERE 
    maas BETWEEN 50000 AND 100000;

--8
SELECT 
    C.ad AS [Ad],
    C.soyad AS [Soyad],
    B.birim_ad AS [Birim],
    U.unvan_calisan AS [Unvan],
    I.ikramiye_ucret AS [Ýkramiye Ücreti]
FROM 
    Calisanlar AS C
    INNER JOIN Birimler AS B 
        ON C.calisan_birim_id = B.birim_id
    INNER JOIN Unvan AS U 
        ON C.calisan_id = U.unvan_calisan_id
    INNER JOIN Ikramiye AS I 
        ON C.calisan_id = I.ikramiye_calisan_id;

--9
SELECT 
    C.ad AS [Ad],
    C.soyad AS [Soyad],
    U.unvan_calisan AS [Unvan]
FROM 
    Calisanlar AS C
    INNER JOIN Unvan AS U 
        ON C.calisan_id = U.unvan_calisan_id
WHERE 
    U.unvan_calisan IN ('Yönetici', 'Müdür');

--9
SELECT 
    C.ad AS [Ad],
    C.soyad AS [Soyad],
    C.maas AS [Maaþ],
    B.birim_ad AS [Birim]
FROM 
    Calisanlar AS C
    INNER JOIN Birimler AS B 
        ON C.calisan_birim_id = B.birim_id
WHERE 
    C.maas = (
        SELECT MAX(C2.maas)
        FROM Calisanlar AS C2
        WHERE C2.calisan_birim_id = C.calisan_birim_id
    );
