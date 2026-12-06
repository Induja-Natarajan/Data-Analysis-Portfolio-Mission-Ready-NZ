SELECT * FROM games_description
WHERE genre IN ('Action' , 'Strategy');
SELECT * FROM games.games_description;
SELECT genre FROM games_description;

SELECT
CASE genre
 WHEN genre = 'Actioned' THEN 'Action'
 WHEN genre = 'Strategies' THEN 'Strategy'
 Else genre
 END
 FROM games_description;
 
-- TOTAL REVENUE-- 
-- Total Revenue of each game-- 
SELECT
gd.game_name,
gr.Number_of_Purchases,
gr.Unit_Price,
gr.Number_of_Purchases * gr.Unit_Price AS total_revenue
FROM games_description AS gd
INNER JOIN
games_revenue AS gr
ON gd.game_id = gr.game_id;

-- Top 5 games by revenue-- 

SELECT
gd.game_name,
gr.Number_of_Purchases,
gr.Unit_Price,
gr.Number_of_Purchases * gr.Unit_Price AS total_revenue 
FROM games_description AS gd
INNER JOIN
games_revenue AS gr
ON gd.game_id = gr.game_id
ORDER BY total_revenue DESC
LIMIT 5;

-- Top 3 genres-- 

SELECT
gd.genre,
SUM(gr.Number_of_Purchases * gr.Unit_Price) AS total_revenue 
FROM games_description AS gd
INNER JOIN
games_revenue AS gr
ON gd.game_id = gr.game_id
GROUP BY gd.genre
ORDER BY total_revenue DESC
LIMIT 3;

-- Most generated Revenue year

SELECT
gd.year_released,
SUM(gr.Number_of_Purchases * gr.Unit_Price) AS total_revenue 
FROM games_description AS gd
INNER JOIN
games_revenue AS gr
ON gd.game_id = gr.game_id
GROUP BY gd.year_released
ORDER BY total_revenue DESC
LIMIT 1;

-- Review Percentage

SELECT grv.game_id,
grv.number_of_reviews_from_purchased_people,
gr.Number_of_purchases,
(grv.number_of_reviews_from_purchased_people / gr.Number_of_purchases)*100
AS review_percentage
FROM games_revenue gr
LEFT JOIN games_reviews grv
ON gr.game_id=grv.game_id
ORDER BY review_percentage DESC;

-- English Review Analysis

SELECT gd.game_name,
gr.game_id,
gr.number_of_english_reviews,
gr.number_of_reviews_from_purchased_people,
(gr.number_of_english_reviews/gr.number_of_reviews_from_purchased_people)*100
AS english_review_percentage
FROM games_description gd
LEFT JOIN games_reviews gr
ON gd.game_id=gr.game_id
ORDER BY english_review_percentage DESC;

-- Publisher Insights-- 
SELECT
gd.publisher,
SUM(gr.Number_of_Purchases * gr.Unit_Price) AS total_revenue 
FROM games_description AS gd
INNER JOIN
games_revenue AS gr
ON gd.game_id = gr.game_id
GROUP BY gd.publisher
ORDER BY total_revenue DESC
LIMIT 5;

-- Engagement Ratios

SELECT gd.game_name,
gd.genre,
grv.game_id,
grv.helpful,
grv.funny,
grv.number_of_reviews_from_purchased_people,
(grv.helpful/grv.number_of_reviews_from_purchased_people)*100
AS helpful_percentage,
(grv.funny/grv.number_of_reviews_from_purchased_people)*100
AS funny_percentage
FROM games_description gd
LEFT JOIN games_reviews grv
ON gd.game_id=grv.game_id
ORDER BY helpful_percentage DESC;