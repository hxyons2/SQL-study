create database my_shop; -- 데이터베이스 생성 <-정의
use my_shop; -- 생성된 데이터베이스 사용
-- 테이블정의(설계) : 필드 => 상품id, 가격, 상품이름, 재고수량, 출시일
create table sample ( -- (테이블=표) 관계데이터베이스 표 생성 
   pro_id int primary key, -- primary key: 기본키
    p_name varchar(100), --  varchar : 가변길이, 최대 100
    price int,
    quan int,
    re_date date -- date : 날짜타입
    );
desc sample; -- 테이블 구조 확인
show databases; -- 데이터베이스 보기 (s가 있어서 여러개)
show tables; -- 테이블 보기 (s가 있어서 여러개)
-- drop table sample; -- drop : 삭제, 테이블 삭제
-- drop database my_shop; -- 데이터베이스 삭제

-- CRUD(넣다/읽다/수정/삭제) :기본작업 <-조작
-- c(입력) : insert
insert into sample (pro_id, p_name, price, quan, re_date)
value (1, '새우깡',3000,100, '2025-5-3');
-- r(읽기) : select
select * from sample;

insert into sample (pro_id, p_name, price, quan, re_date)
values (2, '양파링',2500, 300, '2026-4-1');
select * from sample;
select pro_id, p_name from sample;

-- u(갱신, 수정) : update

update sample set price = 5000 where pro_id=1;
select * from sample;

-- 양파링의 수량 1000개 수정
update sample set price = 1000 where pro_id=2;
select * from sample;

-- d(삭제) : delete
delete from sample where pro_id=2;
select * from sample; 

-- <쇼핑몰 테이블>
/*쇼핑몰 테이블 실전 설계
고객 (customers)
- 고객 id, 이름, 이메일, 비밀번호, 주소, 가입 시각 
상품 (products)
- 상품 id, 상품명, 설명, 가격, 재고 수량 
주문 (orders)
- 주문 id, 주문 고객, 주문 상품, 주문 수량, 주문 시각, 주문 상태  */

use my_shop;
-- 고객 테이블
create table customers(
   customer_id int auto_increment primary key, -- 고객 id
      -- auto_increment: 자동 번호 부여 primary key:기본키
    c_name varchar(50) not null, -- varchar(50):가변 , 최대 50 / char(50):고정
    email varchar(100) not null unique, 
      -- not null: 공백 안됨(꼭 입력), unique: 중복 안됨(고유의 하나)
    passward varchar(255) not null,
    address varchar(200) not null,
    join_date datetime default current_timestamp -- 가입일시
      -- date: 날짜 , datetime: 날짜/시간
        -- default: 기본값(입력하지 않으면 기본으로 들어가 있는 값)
        -- current_timestamp: 현재 지금 날짜/시간
    );
desc customers; -- desc: 구조
-- drop table customers;

-- 상품 테이블
create table products(
   product_id int auto_increment primary key,
    p_name varchar(100) not null,
   descr text, -- 긴 문자열 (설명)
    price int not null,
    stock_quantity int not null default 0 -- 재고 수량
    );
desc products;

-- 주문 테이블
create table orders(
   order_id int auto_increment primary key,
    customer_id int not null,
    product_id int not null,
    
    quantity int not null, -- 주문 수량
    constraint chk_order_quan check(quantity >= 1),
    -- constraint: 제약조건/ chk_order_quan,
    -- check(quantity >= 1): 수량이 1개 이상 체크
    
    order_date datetime default current_timestamp, 
    o_status varchar(20) not null default '주문접수', 
    
    constraint fk_orders_customers foreign key (customer_id)
      references customers(customer_id)
        on update cascade,
        -- cascade : 부모 테이블이 갱신(수정)/삭제되면 다른 자식테이블도 같이 수정/삭제
        
   constraint fk_orders_products foreign key (product_id)
      references products(product_id)
      -- 주문테이블의 product_id(외래키) - 상품테이블의 product_id 연결
      -- fk_orders_products : 제약 조건마다 이름을 정함(우리가 만든 이름)
        on update cascade
   );
desc orders;

use my_shop;
desc customers;
desc products;
desc orders;

-- alter table: 이미 만든 테이블 구조 변경
-- 열 추가: add column
alter table customers
add column point int not null default 0; -- 속성 추가
desc customers;
select * from customers;

-- 열(속성, 필드) 변경: modify column
alter table customers
modify column address varchar(300) not null;
desc customers;

-- 열 삭제: drop column
alter table customers
drop column point;
desc customers;

alter table orders
alter o_status set default '주문접수 완료';
desc orders;

insert into customers 
 (c_name, email, password, address, join_date) values
('이순신', 'sunsin@naver.com', 'password123', '서울특별시 중구 세종대로', '2026-05-01 10:30:00'),
('세종대왕', 'sejong@naver.com', 'password456', '서울특별시 종로구 사직로', '2025-04-01'),
('장영실', 'young@naver.com', 'password789', '부산광역시 동래구 복천동', '2026-03-10');

desc customers;

-- select * from customers;
-- alter table customers
-- rename column name to c_name;
-- alter table customers
-- rename column password to pass;
-- desc customers

select * from customers;
desc customers;

insert into customers
(c_name, email, password, address) values
('강감찬', 'kang@naver.com', 'password777', '인천 남동구 구월동'); 

select * from customers;
desc products;

insert into products
(p_name, descr, price, stock_quantity) values
('갤럭시', '최신 AI 기능이 탑재된 고성능 스마트폰', 1000000, 55);
select * from products;

insert into products 
(p_name, descr, price, stock_quantity) values
('LG 그램', '초경량 디자인과 강력한 성능을 자랑하는 노트북', 500000, 35),
('아이폰', '직관적인 사용자 경험을 제공하는 스마트폰', 800000, 55),
('에어팟', '편리한 사용성의 무선 이어폰', 200000, 110),
('알뜰폰', NULL, 300000, 100);
select * from products;

truncate table products;
desc orders;

insert into orders
(customer_id, product_id, quantity) value
(1, 1, 1);
select * from orders;

 -- 1. 외래키 체크 비활성화
SET FOREIGN_KEY_CHECKS = 0;

-- 2. 테이블 비우기
TRUNCATE TABLE products;

insert into customers 
 (c_name, email, passward, address, join_date) values
 ('이순신', 'sunsin@naver.com', 'password123', '서울특별시 중구 세종대로', '2026-05-01 10:30:00'),
('세종대왕', 'sejong@naver.com', 'password456', '서울특별시 종로구 사직로', '2025-04-01'),
('장영실', 'young@naver.com', 'password789', '부산광역시 동래구 복천동', '2026-03-10');

insert into customers 
 (c_name, email, passward, address) values
 ('강감찬', 'kang@naver.com', 'password777', '인천 남동구 구월동');
 
INSERT INTO products (p_name, descr, price, stock_quantity) VALUES
('갤럭시', '최신 AI 기능이 탑재된 고성능 스마트폰', 1000000, 55),
('LG 그램', '초경량 디자인과 강력한 성능을 자랑하는 노트북', 500000, 35),
('아이폰', '직관적인 사용자 경험을 제공하는 스마트폰', 800000, 55),
('에어팟', '편리한 사용성의 무선 이어폰', 200000, 110),
('알뜰폰', NULL, 300000, 100);

INSERT INTO orders (customer_id, product_id, quantity) VALUES
(1, 1, 1), -- 이순신 고객이 갤럭시 1개 주문
(2, 2, 1), -- 세종대왕 고객이 LG 그램 1개 주문
(3, 3, 1), -- 장영실 고객이 아이폰 1개 주문
(1, 4, 2), -- 이순신 고객이 에어팟 2개 추가 주문
(2, 2, 1); -- 세종대왕 고객이 LG 그램 1개 주문(추가 주문)

select * from customers;
select * from products;
select * from orders;

update customers set customer_id=10
where customer_id=4;
select * from customers;

update customers set pass = 'password100'
where customer_id=10;
select * from customers;

/*delete from customers
where customer_id=10;*/

insert into customers (email, pass, address)
values ('aaa@naver.com', 'pass111', '인천 미추출구 용현동');
desc customers;
select * from customers;

desc orders;
insert into orders (customer_id, product_id, quantity)
values (12, 1, 1);

update customers set pass= 'password333'
where c_name= '장영실';
SET SQL_SAFE_UPDATES = 1; -- 안전 모드 해제 (0 = OFF)

-- 인덱스 생성
create index i_pricee on products(price);
select * from products where price >= 500000;

-- view(뷰): 데이터를 따로 저장 X, 필요한 것만 꺼내와서 사용자에게 보여줌
create view v_masking as
	select 
    customer_id, 
    c_name,
    email,
    join_date
    from customers;
select * from v_masking;

create view v_seoul as
	select customer_id, c_name, address
    from customers
    where address like '%서울%'; -- 서울 포함
    -- like 와 같다, %(=*): 모든 문자 대체(공백 포함)
select * from v_seoul;
-- p_name, descr, price 조건: 설명(descr) 중 AI

create view v_desc as
	select p_name, descr, price
    from products
    where descr like '%ai%';
    
select * from v_desc;


create view v_order_details as
select
	o.order_id,
    c.c_name as 고객이름,
    p.p_name as 상품명,
    o.order_date as 주문일시,
    o.o_status as 주문상태
    from orders o 
	join customers c on o.customer_id = c.customer_id
    join products p on o.product_id = p.product_id;

select * from v_order_details;

-- orders => a		customers => b
-- order_id, customer_id, c_name, quantity
   -- => 주문 번호, 고객 번호, 고객명, 수량
   -- 주문 테이블의 고객 번호 = 고객 테이블의 고객 번호
   
select * from v_orders_customers;
create view v_orders_customers as
select
	a.order_id as 주문번호,
    b.customer_id as 고객번호,
    b.c_name as 고객명,
    a.quantity as 수량
    from orders a
    join customers b on a.customer_id = b.customer_id;
    
select * from v_orders_customers;
desc orders;
desc customers;

drop view v_masking;


select c_name, address from customers;
select * from products where price >= 700000;
-- customers => join_date 가 2026-1-1 이후만 조회
select * from customers where join_date >= '2026-1-1';

-- 가격(price)이 50만 원 이상이면서, 재고수량(stock_quantity)이 50 이상인 경우
select * from products where price >= 500000 and stock_quantity >= 50;

-- where 조건, between 0 and 10: 범위, not between: 현재의 반대
select * from products where price not between 500000 and 1000000;

-- in: 포함, not in: 포함X
select * from products where p_name not in ('갤럭시', '아이폰', '아이폰18');

select * from customers where c_name like '%윤%';

-- _(밑줄): 개당 글자로 취급
select * from customers where c_name like '세___';

select * from customers where address not like '서울특별시%';

use my_shop;
select * from customers;
select * from products;
select * from orders;

-- products 테이블에서 상품명이 아로 시작하면서 3글자 조회
select * from products where p_name like '아__'; -- 밑줄(언더바) = 글자 한 자리

-- products 테이블에서ㅓ 상품명이 아로 시작하는 모든 데이터 조회
select * from products where p_name like '아%';

-- produtcs 테이블에서 price가 500000 미만이거나 800000 초과일 경우만 조회
select * from products where price < 500000 or price > 800000;

-- between 이용 between 300000 and 500000 (300000~500000)
select * from products where price not between 500000 and 800000;

-- 상품명이 ('갤럭시', '아이폰', '에어팟') 일치하면 조회
select * from products where p_name in ('갤럭시', '아이폰', '에어팟');

-- 정렬(order by): asc(오름차순, 기본=생략가능), desc(내림차순)
-- desc(내림차순)

-- customers -> join_date(가입일시) 최근 순으로 나열
select * from customers 
order by join_date desc;

-- products -> price이 작은 금액부터 나오게 나열
select * from products order by price; -- asc는 기본이라 생략도 가능함
-- 다중 열 정렬(stock_quantity(재고수량) 큰것부터=> 가격(price) 작은것부터)
select * from products
order by stock_quantity desc, price asc;
-- 가격이 가장 비싼 상품 나열
select * from products
order by price desc limit 2; -- limit: 개수 제한
-- 재고수량이 작은 상품 3개 조회
select * from products order by stock_quantity asc limit 3;

select * from products
order by product_id asc limit 2,2; -- limit 2,2 : 2개 건너뜀 2개 보여줌
-- limit 5,3 => 6,7,8 (5개 건너뛰고 그 뒤에 3개만 보여줌)

-- DISTINCT - 중복 제거, 속성명(열이름) 앞
select DISTINCT customer_id from orders;
SELECT DISTINCT product_id from orders; -- 원래 에약어는 대문자, 사용자가 만든건 소문자
-- 상품설명이 없는(빈칸) 찾기
select * from products where descr is NULL; -- null : 알수 없음 (빈칸 x)
-- null값을 검사하기 위해서는 is null 사용
-- null값이 (빈칸이) 아닌걸 찾기
select * from products where descr is not NULL;

SELECT product_id, p_name, descr is null from products;
-- descr is null : (null)참이면 1, 거짓이면 0

-- descr(설명)을 오름차순으로 정렬
select * from products
order by descr asc;
-- null 같은 크기순으로 가장 작은 값

-- 주소가 인천인 고객에 대해 고객테이블에서 이름과 주소 검색
select p_name, address from customers where c_name in (select c_name from customers where address like '인천%');

-- 상품명, 가격 (상품테이블 products)-> 조건 상품코드 일치
-- 주문테이블(orders)에서 상품코드 3인 것의 상품코드
SELECT p_name, price from products
WHERE product_id IN
(SELECT product_id from orders where product_id =3);

SELECT p_name, price, stock_quantity
from product
where p_name not in ('갤럭시', '아이패드');
-- 상품테이블-> 조건 상품테이블의 싱품코드와 주문테이블의 상품코드와 일치(하는것만 
SELECT * from products
where product_id
in (select product_id from orders);



    











































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































































;
select * from sample;
