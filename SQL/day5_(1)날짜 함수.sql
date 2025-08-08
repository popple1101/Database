-- dual 테이블 : 수식, 함수 연산 테스트할 때 사용하는 임시 테이블
SELECT 2 + 3 from dual;

-- 날짜 함수
SELECT sysdate from dual;

-- 출력 형식은 to_char() 변경
SELECT to_char(sysdate,'yyyy-mm-dd hh24:mi:ss') from dual; -- 24시 기준
SELECT to_char(sysdate,'yyyy-mm-dd hh:mi:ss am') from dual; -- 12시 기준
-- to_char() 함수 패턴은 위의 포맷에서 년도, 월, 일, 시, 분, 초 각각을 출력도 가능합니다.
-- extract(year from sysdate), extract(month from sysdate) 는 년도, 월 추출

-- 소수점 3자리로 초(ms 단위까지) 값 생성. +09:00 는 표준시와의 차이
SELECT systimestamp from dual; -- 2025-08-04T10:38:09.894+09:00

-- '날짜 타입'의 연산 :  날짜 사이의 차이
-- 문자열을 날짜 타입으로 변환 : to_date()

-- 1) 일 단위
-- '2025-08-04' 과 '2025-12-25' 의 차이
SELECT TO_DATE('2025-12-25', 'yyyy-mm-dd') - TO_DATE('2025-08-04', 'yyyy-mm-dd')
FROM dual; -- 시간이 0시 기준

SELECT TO_DATE('2025-12-25', 'yyyy-mm-dd') - SYSDATE
FROM dual; -- 142.582847222222222222222222222222222222

SELECT TRUNC(TO_DATE('2025-12-25', 'yyyy-mm-dd') - SYSDATE) -- TRUNC(SYSDATE) : 날짜에서 시분초 잘라내고 날짜만 남김
FROM dual; -- 142

SELECT TRUNC(TO_DATE('2025-12-25', 'yyyy-mm-dd') - SYSDATE + 1)
FROM dual; -- 143

SELECT TRUNC(TO_DATE('2025-08-06', 'yyyy-mm-dd') - SYSDATE + 1)
FROM dual; -- 2

-- 뺄셈 대신에 DATEDIFF 함수 : 다른 DBMS 함수

-- 2) 날짜 사이의 차이를 구할 때 : 개월 수 단위(월 값만 가지고 뺼셈으로 못함.)
SELECT MONTHS_BETWEEN(SYSDATE, TO_DATE('2026-02-01', 'YYYY-MM-DD'))
FROM DUAL; -- -5.88953255675029868578255675029868578256

-- 날짜 더하기 연산
SELECT SYSDATE + 3 FROM dual; -- 07/08/25
SELECT ADD_MONTHS(SYSDATE, 15) 
FROM DUAL; -- 04/11/26

