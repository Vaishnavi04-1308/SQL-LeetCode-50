-- LeetCode 1341: Movie Rating
-- Difficulty: Medium (LeetCode)
-- Pattern: Window Function + Aggregation + UNION
-- Concept: Ranking + Aggregation
-- Approach: Rank users by rating count and movies by average rating, then select top results using ROW_NUMBER

SELECT results FROM (
    SELECT r.user_id, u.name as results, 
        ROW_NUMBER() OVER (ORDER BY COUNT(r.rating) DESC, u.name )as u_rnk
    FROM MovieRating r INNER JOIN Users u   
    ON r.user_id=u.user_id
    GROUP BY r.user_id,u.name
    )
WHERE u_rnk=1

UNION ALL

SELECT results FROM (
        SELECT r.movie_id, m.title as results,
            ROW_NUMBER() OVER (ORDER BY AVG(r.rating) DESC, m.title ) as m_rnk
        FROM MovieRating r INNER JOIN Movies m
        ON r.movie_id=m.movie_id
        WHERE created_at>=DATE'2020-02-01'
        AND created_at<DATE'2020-03-01'
        GROUP BY r.movie_id, m.title
        )
WHERE m_rnk=1;
