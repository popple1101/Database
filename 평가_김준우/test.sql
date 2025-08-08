-- ※ 다음과 같이 지정된 테이블에서 조회하는 SQL 명령을 작성하세요.
-- 3. TBL_BUY 테이블에서 2025년의 구매 내역 모든 컬럼 조회하기

SELECT *
FROM TBL_BUY
WHERE EXTRACT(YEAR FROM BUY_DATE) = '2025';

-- 4. TBL_PRODUCT 테이블에서 category 가 ‘B1’ 인 상품명과 가격 조회
SELECT pname, price 
from TBL_PRODUCT
where CATEGORY='B1';

-- 5. TBL_CUSTOMER 테이블에서 email 을  'gmail'  사용하는 고객 이름, 이메일 조회
SELECT name, email
from TBL_CUSTOMER#
where email like '%gmail%';

-- ※ 다음과 같이 테이블 JOIN을 사용하는 SQL 명령을 작성하세요.
-- 6. category ‘B1’ 상품을 구매한 고객ID, 이름, 구매날짜를 조회
SELECT tb.customer_id, tc.NAME , tb.buy_date
from tbl_buy tb
join TBL_CUSTOMER# tc
on tb.CUSTOMER_ID= tc.CUSTOMER_ID
join tbl_product tp
on tb.PCODE = tp.PCODE and tp.CATEGORY = 'B1';


-- 7. CUSTOM_ID  'twice' 의 구매 내역을 상품명,가격, 구매금액, 구매날짜 조회
select tp.pname as "상품명", tp.price as "가격", tp.price*tb.quantity as "구매금액", tb.buy_date as "구매날짜"
FROM TBL_BUY tb
JOIN TBL_PRODUCT tp
ON tb.PCODE = tp.PCODE and tb.CUSTOMER_ID = 'twice';

select * from tbl_customer#;
select * from TBL_buy;
select * from TBL_product;


-- ※ 그룹화 함수를 사용하여 SQL 명령을 작성하세요.
-- 8. 상품별 구매 건수를  상품코드, 구매건수 출력하여 조회하세요.

SELECT pcode, count(*)
FROM  TBL_BUY
GROUP BY pcode;

-- 9. 카테고리별 상품의 평균 가격을 카테고리, 평균가격 출력하여 조회하세요.

select tp.CATEGORY,  avg(tp.PRICE) 
from TBL_PRODUCT tp
GROUP BY tp.CATEGORY, tp.PRICE;




-- ※ 다음과 같이 JOIN과 그룹화 함수를 이용한 SQL 명령을 작성하세요.
-- 10. 년도별 구매 금액 합계를  년도, 구매금액 출력하여 조회하세요.

SELECT EXTRACT(year from tb.BUY_DATE) as "년도", SUM(tp.price*tb.quantity) as "구매금액합계"
FROM TBL_BUY tb
JOIN TBL_PRODUCT tp
ON tp.PCODE= tb.PCODE
GROUP BY '년도';



-- 문제 1.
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

-- 문제 2.
-- 시퀀스 생성
CREATE SEQUENCE tbl_buy#_seq
START WITH 2001;