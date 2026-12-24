


-- SELECT * FROM people;

-- SELECT * FROM people;














CREATE TABLE departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);














ALTER TABLE people ADD COLUMN department_id INT unsigned;










INSERT INTO departments (name)
VALUES
('営業'),
('開発')
(経理)
(人事)
(情報システム);







INSERT INTO people (name,department_id)
VALUES
('イーブイ','1'),
('ピカチュウ','1'),
('ココドラ','1');





INSERT INTO people (name,department_id)
VALUES
('グレイシア','2'),
('ミズゴロウ','2'),
('ニンフィア','2'),
('アチャモ','2'),









INSERT INTO people (name,department_id)
VALUES
('クレセリア','3');

INSERT INTO people (name,department_id)
VALUES
('ブースター','4');




INSERT INTO people (name,department_id)
VALUES
('パチリス','5');




INSERT INTO reports (person_id,content)
VALUES('2','本日はおやつを食べました。');

INSERT INTO reports (person_id,content)
VALUES('3','本日も自家発電中です。');


INSERT INTO reports(person_id,content)
VALUES('4','本日も穴掘り中です。');

INSERT INTO reports (person_id,content)
VALUES('6','かき氷が好きです。');

INSERT INTO reports(person_id,content)
VALUES('7','本日も池を散策中です。');

INSERT INTO reports(person_id,content)
VALUES('5','本日も大好きなマカロンを食べました。');

INSERT INTO reports(person_id,content)
VALUES('10','本日も焚き火に火を灯しました。');

INSERT INTO reports(person_id,content)
VALUES('12','本日も月を見てました。');

INSERT INTO reports(person_id,content)
VALUES('14','本日もグレイシアとは相性悪めです。');

INSERT INTO reports(person_id,content)
VALUES('15','本日もピカチュウと一緒に自家発電中です。');





UPDATE people SET department_id= 1 WHERE department_id IS NULL;

SELECT name,age FROM people WHERE gender=1 ORDER BY age DESC;



SELECT
  `name`, `email`, `age`
Q1 テーブルから必要なカラムを取得する
FROM
  `people`
Q2 作成したテーブルを指定する
WHERE
  `department_id` = 1
Q3 特定条件のレコードを絞り込みする構文
ORDER BY
  `created_at`;
Q4 取得したカラム対して行を並び替える



SELECT name FROM people WHERE (gender='2'AND age BETWEEN 20 AND 29 )OR(gender='1'AND age BETWEEN 40 AND 49);


SELECT name age FROM people WHERE department_id='1' ORDER BY age ASC;


SELECT AVG(age) AS average_age FROM people WHERE department_id='2' AND gender='2';


INSERT INTO people (name,department_id,gender,age)
VALUES
('ビビ','2','2','27'),
('ロビン','2','2','30');


SELECT people.name,departments.name,reports.content FROM people  LEFT OUTER JOIN departments ON people.person_id=departments.id RIGHT OUTER JOIN reports ON reports.person_id=people.person_id;

SELECT p.name FROM people AS p LEFT JOIN reports AS r ON p.person_id = r.person_id WHERE r.person_id IS NULL;