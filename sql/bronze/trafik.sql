-- Oturum 2 ödevi | Görev 1: trafik verisinin Ocak dosyası bronze katmanına
-- ___ yazan iki yeri doldurun, kaydedin ve DuckDB'de çalıştırın: .read sql/bronze/trafik.sql
-- Dosya her çalıştığında tablo silinir ve baştan kurulur; iki çalıştırma aynı tabloyu verir.
-- Kolon adlarını görmek için: DESCRIBE SELECT * FROM read_csv('veri/trafik_2024_01.csv.gz');

-- 1. Varsa eski/hatalı 19 milyon satırlık tabloyu tamamen siler
DROP TABLE IF EXISTS lake.bronze.trafik;

-- 2. Sadece 957.453 satırlık doğru trafik verisini yükler
CREATE TABLE lake.bronze.trafik
PARTITIONED BY (month(DATE_TIME)) AS
SELECT * EXCLUDE (filename),
       parse_filename(filename) AS _kaynak_dosya,
       now() AS _yukleme_zamani
FROM read_csv('veri/trafik_2024_01.csv.gz', filename = true);


-- Kontrol: satır sayısı
SELECT count(*) AS satir FROM lake.bronze.trafik;
