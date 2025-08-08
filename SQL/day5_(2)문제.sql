-- 테이블 생성
-- 고객 테이블
CREATE TABLE tbl_customer# (
	customer_id varchar2(20) PRIMARY KEY ,    
	name varchar2(20) NOT NULL,		   
	email varchar2(30),
	age number(3) default 0 ,		
	reg_date date 
);

-- 상품 테이블 
CREATE TABLE tbl_product(
	pcode varchar2(20) PRIMARY KEY ,
	category char(2) ,
	pname varchar2(50) NOT NULL,
	price number NOT NULL 
);

-- 구매테이블
CREATE TABLE tbl_buy(
	buy_seq number PRIMARY KEY ,		
	customer_id varchar2(20) NOT NULL ,			
	pcode varchar2(20) NOT NULL ,
	quantity number NOT NULL ,		
	buy_date timestamp
);

-- 외래키 추가
ALTER TABLE tbl_buy ADD 
CONSTRAINT fk_buy_customer
FOREIGN KEY (customer_id)				
			REFERENCES tbl_customer#(customer_id);	
		
ALTER TABLE tbl_buy ADD 	
CONSTRAINT fk_buy_pcode
	FOREIGN KEY (pcode)
			REFERENCES tbl_product(pcode);


-- 시퀀스 생성
CREATE SEQUENCE seq_tblbuy
START WITH 2001;

-- insert data
-- 고객 테이블 데이터 추가
INSERT INTO 
	TBL_CUSTOMER# 
VALUES
	('mina012', 
	 '김미나', 
	 'kimm@gmail.com', 
	 20, to_date('2025-03-10 14:23:25','yyyy-mm-dd hh24:mi:ss'));
INSERT INTO TBL_CUSTOMER# 
VALUES ('hongGD', '홍길동', 'gil@korea.com', 32, to_date('2023-10-21 11:12:23','yyyy-mm-dd hh24:mi:ss'));
INSERT INTO TBL_CUSTOMER# 
VALUES ( 'twice', '박모모', 'momo@daum.net', 29, to_date('2024-12-25 19:23:45','yyyy-mm-dd hh24:mi:ss'));
INSERT INTO TBL_CUSTOMER# (customer_id,name,email,reg_date)
VALUES ('wonder', 
		'이나나', 
		'lee@naver.com',
		to_date('2024-12-31 23:58:59','yyyy-mm-dd hh24:mi:ss'));
 /*   
		또는 
    VALUES ('wonder', 
		'이나나', 
		'lee@naver.com',
    null,
    to_date('2024-12-31 23:58:59', 'yyyy-mm-dd hh24:mi:ss'));
*/
SELECT * FROM TBL_CUSTOMER# tc ;
	
-- 상품 테이블 데이터 추가
INSERT INTO TBL_PRODUCT  
VALUES ('DOWON123a', 'B2', '동원참치선물세트', 54000);
INSERT INTO TBL_PRODUCT  
VALUES ('CJBAb12g', 'B1', '햇반 12개입', 14500);
INSERT INTO TBL_PRODUCT  
VALUES ('JINRMn5', 'B1', '진라면 5개입', 6350);
INSERT INTO TBL_PRODUCT  
VALUES ('APLE5kg', 'A1', '청송사과 5kg', 66000);
INSERT INTO TBL_PRODUCT  
VALUES ('MANGOTK4r', 'A2', '애플망고 1kg', 32000);

SELECT * FROM TBL_PRODUCT ;

-- 구매 테이블 데이터 추가
INSERT INTO TBL_BUY VALUES 
(seq_tblbuy.nextval, 
'mina012' , 'CJBAb12g' , 5,to_date('2024-07-15 14:33:15','yyyy-mm-dd hh24:mi:ss'));
INSERT INTO TBL_BUY VALUES 
(seq_tblbuy.nextval, 
'mina012' , 'APLE5kg' , 2,to_date('2024-11-10 14:33:15','yyyy-mm-dd hh24:mi:ss'));
INSERT INTO TBL_BUY VALUES 
(seq_tblbuy.nextval, 
'mina012' , 'JINRMn5' , 2,to_date('2025-02-09 14:33:15','yyyy-mm-dd hh24:mi:ss'));
INSERT INTO TBL_BUY VALUES 
(seq_tblbuy.nextval, 
'twice' , 'JINRMn5' , 3 ,to_date('2023-12-21 14:33:15','yyyy-mm-dd hh24:mi:ss'));
INSERT INTO TBL_BUY VALUES 
(seq_tblbuy.nextval, 
'twice' , 'MANGOTK4r' , 2 ,to_date('2025-01-10 14:33:15','yyyy-mm-dd hh24:mi:ss'));
INSERT INTO TBL_BUY VALUES 
(seq_tblbuy.nextval, 
'hongGD' , 'DOWON123a' , 1 ,to_date('2025-01-13 14:33:15','yyyy-mm-dd hh24:mi:ss'));
INSERT INTO TBL_BUY VALUES 
(seq_tblbuy.nextval,  
'hongGD' , 'APLE5kg' , 1 ,to_date('2024-09-09 14:33:15','yyyy-mm-dd hh24:mi:ss'));
INSERT INTO TBL_BUY VALUES 
(seq_tblbuy.nextval, 
'hongGD' , 'DOWON123a' , 1 ,to_date('2025-01-13 09:33:15','yyyy-mm-dd hh24:mi:ss'));
SELECT * FROM TBL_BUY tb ;


commit;

TRUNCATE TABLE tbl_customer#;
--1.  age 가 30세 이상 고객의 '모든' 컬럼 조회
SELECT *
FROM TBL_CUSTOMER#
WHERE AGE >= 30;

--2.  customer_id 'twice' 의 email 조회
SELECT EMAIL
FROM TBL_CUSTOMER#
WHERE CUSTOMER_ID = 'twice';

--3.  category 'A2' 의 pname 조회
SELECT PNAME
FROM tbl_product
WHERE category = 'A2';

--4. 상품  price 의 최고값 조회 ❌
SELECT MAX(PRICE)
FROM TBL_PRODUCT;

--5.  'JINRMn5' 총 구매수량 조회 ❌
SELECT SUM(QUANTITY)
FROM TBL_BUY
WHERE PCODE = 'JINRMn5';

-- 🔥 문제 추가 : (1) pcode 별로 수량합계가 (2) 가장 높은 순서대로 rank 구하기
-- step 1
SELECT pcode, SUM(QUANTITY), COUNT(*)
FROM TBL_BUY
GROUP BY PCODE;

-- step 2
SELECT pcode, SUM(QUANTITY) as "sum", RANK() OVER(ORDER BY SUM(QUANTITY) desc) as "rnk" -- rank 구하는 값이 sum() 함수 결과값.
FROM TBL_BUY
GROUP BY PCODE;

--6.  customer_id 'mina012' 이 구매한 내용 조회 ❌
SELECT *
FROM TBL_BUY
WHERE CUSTOMER_ID = 'mina012';

--7. 구매 상품 중  pcode 가 '0'이 포함된 것 조회
SELECT pcode
FROM TBL_BUY
WHERE PCODE LIKE '%0%';

--8. 구매 상품 중  pcode 에 'on'을 포함하는 것 조회(대소문자 구분없는 조회) ❌
SELECT *
FROM TBL_BUY
WHERE LOWER(PCODE) LIKE '%on%';

-- 조회에 필요한 컬럼(조건식buy과 출력customer) 이 2개 테이블에 있습니다.
--9. 2024년에 상품을 구매한 고객ID, 이름, 구매날짜 조회 ❌
SELECT tb.CUSTOMER_ID, tc.NAME, tb.BUY_DATE -- tc.CUSTOMER_ID도 가능
FROM TBL_CUSTOMER# tc -- 4개 행
JOIN TBL_BUY tb -- 8개 행
ON tc.CUSTOMER_ID = tb.CUSTOMER_ID
and to_char(tb.buy_date, 'yyyy')='2024'; -- extract(year from tb.BUY_DATE)='2024'

-- 문제 추가
-- 1) 년도별 구매 건수(count) 집계하기
SELECT extract(year from tb.BUY_DATE) as "년도", COUNT(QUANTITY) as "건수"
FROM TBL_BUY tb
GROUP BY EXTRACT(YEAR FROM BUY_DATE)
ORDER BY "년도";

-- 2) 년도별 and pcode 상품별(년도가 같을 때) 구매 건수 집계하기
SELECT EXTRACT(YEAR FROM BUY_DATE) AS "년도",PCODE, COUNT(*) AS "년도/상품건수"
FROM TBL_BUY tb
GROUP BY EXTRACT(YEAR FROM BUY_DATE), PCODE -- 년도 같을 때 pcode 로 2차 그룹화
ORDER BY "년도", PCODE;

--10. twice 가 구매한 상품과 가격, 구매금액을 조회하세요. ❌
--단, 구매금액 계산은 가격 * 구매 수량 수식으로 합니다.
SELECT tp.PCODE, tp.PNAME, tp.PRICE , tp.PRICE*tb.QUANTITY AS "구매금액" 
FROM TBL_PRODUCT tp 
JOIN TBL_BUY tb 
ON tp.PCODE= tb.PCODE
and tb.CUSTOMER_ID = 'twice';

-- 구매 행(건수) 중에서 구매 금액이 가장 높은 것을 찾아보자. 10번 문제에 customer_id 컬럼 추가 조회
-- 오라클 FETCH 명령이 있습니다.(12c 버전 이상)
-- FETCH 는 결과 행 집합을 커서로 접근 할 수 있습니다.(first, last 등......)
SELECT tp.PCODE, tp.PNAME, tp.PRICE , tp.PRICE*tb.QUANTITY AS "구매금액" 
FROM TBL_PRODUCT tp 
JOIN TBL_BUY tb 
ON tp.PCODE= tb.PCODE
ORDER BY "구매금액" desc -- 정렬 필수
FETCH FIRST 1 ROWS ONLY;





-- 예상 문제
-- 고객 이름별로 구매한 총 수량과 총 구매금액을 구하시오.
-- 출력: 이름, 총수량, 총금액

SELECT tc.name, 
       SUM(tb.quantity) AS "총수량",
       SUM(tp.price * tb.quantity) AS "총금액"
FROM TBL_CUSTOMER# tc
JOIN TBL_BUY tb ON tc.customer_id = tb.customer_id
JOIN TBL_PRODUCT tp ON tb.pcode = tp.pcode
GROUP BY tc.name;

-- 2024년에만 구매한 고객들의 ID와 구매 건수를 구하시오.
-- (단, 2건 이상만 출력)
SELECT customer_id, COUNT(*) AS "구매건수"
FROM TBL_BUY
WHERE TO_CHAR(buy_date, 'yyyy') = '2024'
GROUP BY customer_id
HAVING COUNT(*) >= 2;

-- 상품별로 총 판매 수량과 순위를 구하시오.
-- 출력: 상품코드, 총수량, 순위 (1등부터)
SELECT pcode, 
       SUM(quantity) AS "총수량",
       RANK() OVER (ORDER BY SUM(quantity) DESC) AS "순위"
FROM TBL_BUY
GROUP BY pcode;

-- 고객 ID가 'mina012'인 사람이 구매한 상품명과 구매금액을 조회하시오.
SELECT tp.pname, tp.price * tb.quantity AS "구매금액"
FROM TBL_BUY tb
JOIN TBL_PRODUCT tp ON tb.pcode = tp.pcode
WHERE tb.customer_id = 'mina012';

-- 가장 비싼 구매 한 건(단가×수량)이 무엇인지 조회하시오.
SELECT tb.customer_id, tp.pname, tp.price * tb.quantity AS "구매금액"
FROM TBL_BUY tb
JOIN TBL_PRODUCT tp ON tb.pcode = tp.pcode
ORDER BY "구매금액" DESC
FETCH FIRST 1 ROWS ONLY;


-- 고객 구매 테이블 TBL_BUY에서,
-- **“상품 코드(pcode)와 구매 연도(year)별로 총 구매 수량(SUM(quantity))”**을 집계하여 조회하시오.
SELECT tb.pcode, EXTRACT(YEAR FROM tb.BUY_DATE ) as "년도", SUM(tb.QUANTITY) as "총구매수량"
FROM TBL_BUY tb
GROUP BY EXTRACT(YEAR FROM tb.BUY_DATE), tb.pcode
ORDER BY "년도", tb.pcode;

