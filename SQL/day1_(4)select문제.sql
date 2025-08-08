/*
    TBL_CARCO2 테이블의 데이터를 조회하는 예시를 만들어보세요.
    (SELECT ~ FROM TBL_CARCO2 WHERE 조건)
    각자 7개씩
*/


-- 💥 내가 만든 문제 💥
-- 1. MODEL 에 "!" 가 들어가는 컬럼 조회
SELECT * FROM TBL_CARCO2 
		 WHERE MODEL LIKE '%!%';

-- 2. CAR 에 i 가 들어가지만 MODEL 에는 i가 안들어가는 컬럼 조회
SELECT * FROM TBL_CARCO2 
		 WHERE CAR LIKE '%i%' and MODEL NOT LIKE '%i%';

-- 3. Hyundai I20 보다 VOLUME이 크고 CO2가 적은 컬럼 조회
SELECT * FROM TBL_CARCO2
        WHERE VOLUME > 1100 and CO2 <99;

-- 4. VOLUME 평균(1615) 이상인 컬럼 조회
SELECT * FROM TBL_CARCO2
        WHERE VOLUME > 1615;

-- 5. MODEL에 -Class가 들어가는 컬럼 조회
SELECT * FROM TBL_CARCO2 
		 WHERE MODEL LIKE '%-Class%';

-- 6. CO2 평균(101) 미만인 컬럼 조회
SELECT * FROM TBL_CARCO2
        WHERE CO2 < 101;

-- 7. CAR 에 H로 시작하는 컬럼 조회
SELECT CAR FROM TBL_CARCO2 
 		 WHERE CAR LIKE 'H%' ;

-- distinct 키워드 : 컬럼값 하나 조회할 때, 중복을 제거한 결과
SELECT CAR FROM TBL_CARCO2; -- 31행 조회
SELECT distinct CAR FROM TBL_CARCO2; -- 18행 조회. CAR 가 무엇이 있나요? 

-- 테이블 정의(create table) 와 데이터 행 추가(insert)
CREATE TABLE TBL_CARCO2 (
    CAR VARCHAR2(20),
    MODEL VARCHAR2(20),
    VOLUME NUMBER(8), -- 8은 전체 자리수
    WEIGHT NUMBER(8),
    CO2 NUMBER(8)
);

INSERT INTO TBL_CARCO2 VALUES (
    'Toyota',
    'Aygo',
    1000,
    790,
    99
);

INSERT INTO TBL_CARCO2 VALUES (
    'Mitsubishi',
    'Space Star',
    1200,
    1160,
    95
);

INSERT INTO TBL_CARCO2 VALUES (
    'Skoda',
    'Citigo',
    1000,
    929,
    95
);

INSERT INTO TBL_CARCO2 VALUES (
    'Mini',
    'Cooper',
    1500,
    1140,
    105
);

INSERT INTO TBL_CARCO2 VALUES (
    'VW',
    'Up!',
    1000,
    929,
    105
);

INSERT INTO TBL_CARCO2 VALUES (
    'Skoda',
    'Fabia',
    1400,
    1109,
    90
);

INSERT INTO TBL_CARCO2 VALUES (
    'Mercedes',
    'A-Class',
    1500,
    1365,
    92
);

INSERT INTO TBL_CARCO2 VALUES (
    'Ford',
    'Fiesta',
    1500,
    1365,
    92
);

INSERT INTO TBL_CARCO2 VALUES (
    'Audi',
    'A1',
    1600,
    1150,
    99
);

INSERT INTO TBL_CARCO2 VALUES (
    'Hyundai',
    'I20',
    1100,
    980,
    99
);

INSERT INTO TBL_CARCO2 VALUES ('Suzuki   ', 'Swift     ', 1300,   990, 101);
INSERT INTO TBL_CARCO2 VALUES ('Ford     ', 'Fiesta    ', 1000,  1112,  99);
INSERT INTO TBL_CARCO2 VALUES ('Honda    ', 'Civic     ', 1600,  1252,  94);
INSERT INTO TBL_CARCO2 VALUES ('Hundai   ', 'I30       ', 1600,  1326,  97);
INSERT INTO TBL_CARCO2 VALUES ('Opel     ', 'Astra     ', 1600,  1330,  97);
INSERT INTO TBL_CARCO2 VALUES ('Skoda    ', 'Rapid     ', 1600,  1119, 104);
INSERT INTO TBL_CARCO2 VALUES ('Ford     ', 'Focus     ', 2000,  1328, 105);
INSERT INTO TBL_CARCO2 VALUES ('Ford     ', 'Mondeo    ', 1600,  1584,  94);
INSERT INTO TBL_CARCO2 VALUES ('Opel     ', 'Insignia  ', 2000,  1428,  99);
INSERT INTO TBL_CARCO2 VALUES ('Mercedes ', 'C-Class   ', 2100,  1365,  99);
INSERT INTO TBL_CARCO2 VALUES ('Skoda    ', 'Octavia   ', 1600,  1415,  99);
INSERT INTO TBL_CARCO2 VALUES ('Volvo    ', 'S60       ', 2000,  1415,  99);
INSERT INTO TBL_CARCO2 VALUES ('Mercedes ', 'CLA       ', 1500,  1465, 102);
INSERT INTO TBL_CARCO2 VALUES ('Audi     ', 'A4        ', 2000,  1490, 104);
INSERT INTO TBL_CARCO2 VALUES ('Audi     ', 'A6        ', 2000,  1725, 114);
INSERT INTO TBL_CARCO2 VALUES ('Volvo    ', 'V70       ', 1600,  1523, 101);
INSERT INTO TBL_CARCO2 VALUES ('Mercedes ', 'E-Class   ', 2100,  1605, 115);
INSERT INTO TBL_CARCO2 VALUES ('Volvo    ', 'XC70      ', 2000,  1746, 100);
INSERT INTO TBL_CARCO2 VALUES ('Ford     ', 'B-Max     ', 1600,  1235, 104);
INSERT INTO TBL_CARCO2 VALUES ('Opel     ', 'Zafira    ', 1600,  1405, 109);
INSERT INTO TBL_CARCO2 VALUES ('Mercedes ', 'SLK       ', 2500,  1395, 120);

SELECT * FROM TBL_CARCO2;

-- TRUNCATE TABLE TBL_CARCO2;

COMMIT;
