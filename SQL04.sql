CREATE DATABASE db_ex;
use db_ex;

-- 학생 테이블
CREATE TABLE 학생(
	학번 int PRIMARY KEY,
    이름 VARCHAR(30) NOT NULL,
    학과코드 VARCHAR(30),
    선배 INT,
    성적 INT);
    
-- 학과 테이블
CREATE TABLE 학과(
	학과코드 VARCHAR(30) PRIMARY KEY,
    학과명 VARCHAR(50) not null);
    
-- 성적 등급 테이블
CREATE TABLE 성적등급(
	등급 char PRIMARY KEY,
    최저 int not null,
    최고 int not null
    );
    
desc 학생;
desc 학과;
desc 성적등급;

-- 학생 데이터 
INSERT INTO 학생 VALUES (15, '한다맨', 'com', NULL, 83);
INSERT INTO 학생 VALUES (16, '이서영', 'han', NULL, 96);
INSERT INTO 학생 VALUES (17, '장효정', 'com', 15, 95);
INSERT INTO 학생 VALUES (19, '주연국', 'han', 16, 75);
INSERT INTO 학생 VALUES (37, '신동진', null, 17, 55);

-- 학과 데이터 
INSERT INTO 학과 VALUES ('com', '컴퓨터');
INSERT INTO 학과 VALUES ('han', '국어');
INSERT INTO 학과 VALUES ('eng', '영어');


-- 성적 데이터학과
INSERT INTO 성적등급 VALUES ('A',90,100);
INSERT INTO 성적등급 VALUES ('B',80,89);
INSERT INTO 성적등급 VALUES ('C',60,79);
INSERT INTO 성적등급 VALUES ('D',0,59);

-- INNER JOIN
-- equi join (=)
-- 1) where 
SELECT 학번, 이름, 학생.학과코드, 학과명 FROM 학생, 학과
WHERE 학생.학과코드 = 학과.학과코드;

-- 2) natural join
SELECT 학번, 이름, 학생.학과코드, 학과명 
from 학생  NATURAL JOIN 학과;
-- NATURAL JOIN: 반드시 해당 테이블들에 같은 값이 존재해야 함
-- 조건을 쓰지 않아도 자동으로 같은 것끼리 연결

-- 3) join~using
SELECT 학번, 이름, 학생.학과코드, 학과명
from 학생 JOIN 학과 USING(학과코드);

-- non-equl join
SELECT 학번, 이름, 성적, 등급 from 학생, 성적등급
where 학생.성적 between 성적등급.최저 and 성적등급.최고;


-- OUTER JOIN
-- LEFT OUTER JOIN
SELECT 학번, 이름, 학생.학과코드, 학과명 from 학생 LEFT OUTER JOIN 학과
on 학생.학과코드 = 학과.학과코드;
-- 왼쪽(학생.학과코드)는 무조건 나온다.
-- 왼쪽 테이블(학생) 전부 가져옴,
-- 오른쪽 테이블(학과)는 학과코드가 같은 것만 추출

-- SELECT 학번, 이름, 학생.학과코드, 학과명 from 학생, 학과
-- where 학생.학과코드 = 학과.학과코드(+);

-- RIGHT OUTER JOIN
SELECT 학번, 이름, 학생.학과코드, 학과명 from 학생 RIGHT OUTER JOIN 학과
on 학생.학과코드 = 학과.학과코드;
-- 오른쪽 테이블(학과) 전부 가져오고 왼쪽 테이블은 학과코드 같은 것만 추출

SELECT 학번, 이름, 학생.학과코드, 학과명
FROM 학생
LEFT JOIN 학과 ON 학생.학과코드 = 학과.학과코드
union -- 합집합
SELECT 학번, 이름, 학생.학과코드, 학과명
FROM 학생
RIGHT JOIN 학과 ON 학생.학과코드 = 학과.학과코드;

-- SELF JOIN
-- : 같은 테이블에서 2개의 속성을 연결하여 EQUI JOIN 하는 JOIN 방법
SELECT a.학번, a.이름, b.이름 as 선배
from 학생 a join 학생 b
on a.선배=b.학번;
-- 하나의 테이블로 JOIN
-- 학생 테이블을 가상으로 하나 복사하여 사용하는 것처럼 사용
-- 학생 테이블 a/b
-- 학생 a -> 후배 테이블








