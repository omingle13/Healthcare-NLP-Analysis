SHOW DATABASES;

CREATE DATABASE Healthcare_NLP_Analysis;

USE healthcare_nlp_analysis
;

SHOW DATABASES;
SELECT COUNT(*) AS Total_Records
FROM hospital_feedback;
SELECT *
FROM hospital_feedback
LIMIT 10;



SELECT COUNT(*) AS Total_Records
FROM hospital_feedback;

SELECT * FROM hospital_feedback
LIMIT 10;

#  I Question: Find the total number and percentage of positive, negative, and neutral patient reviews.
SELECT
    Sentiment,
    COUNT(*) AS Total_Reviews,
    ROUND(COUNT(*) * 100.0 /
    (SELECT COUNT(*) FROM hospital_feedback), 2)
    AS Percentage
FROM hospital_feedback
GROUP BY Sentiment
ORDER BY Total_Reviews DESC;

# II Question: Find the total number of patient complaints in each complaint category.
SELECT
    SUM(Facilities) AS Facilities,
    SUM(Doctor_Service) AS Doctor_Service,
    SUM(Waiting_Time) AS Waiting_Time,
    SUM(Staff_Behaviour) AS Staff_Behaviour,
    SUM(Appointment) AS Appointment,
    SUM(Communication) AS Communication,
    SUM(Food) AS Food,
    SUM(Cleanliness) AS Cleanliness
FROM hospital_feedback;

#III Question: Find the top 10 hospitals with the highest number of negative feedback responses.

SELECT Org_Name,
       COUNT(*) AS Total_Reviews,
       SUM(Is_Negative) AS Negative_Reviews
FROM hospital_feedback
GROUP BY Org_Name
ORDER BY Negative_Reviews DESC
LIMIT 10;

# IVQuestion: Find the top 10 hospitals with the highest percentage of negative feedback among non-empty Disliked responses.

SELECT Org_Name,
       COUNT(Disliked) AS Disliked_Responses,
       SUM(Is_Negative) AS Negative_Reviews,
       ROUND(SUM(Is_Negative) * 100.0 / COUNT(Disliked), 2)
       AS Negative_Percentage
FROM hospital_feedback
WHERE TRIM(Disliked) != ''
GROUP BY Org_Name
HAVING COUNT(Disliked) >= 20
ORDER BY Negative_Percentage DESC
LIMIT 10;

# V Question: Find the number of complaints in each complaint category for the top 10 hospitals with the highest negative feedback count.
SELECT Org_Name,
       SUM(Is_Negative) AS Negative_Reviews,
       SUM(Facilities) AS Facilities,
       SUM(Doctor_Service) AS Doctor_Service,
       SUM(Waiting_Time) AS Waiting_Time,
       SUM(Staff_Behaviour) AS Staff_Behaviour,
       SUM(Appointment) AS Appointment,
       SUM(Communication) AS Communication,
       SUM(Food) AS Food,
       SUM(Cleanliness) AS Cleanliness
FROM hospital_feedback
GROUP BY Org_Name
ORDER BY Negative_Reviews DESC
LIMIT 10;

# VI Question: Identify the most common complaint category for each hospital
# 1. Top 10 hospitals with Facilities complaints
SELECT Org_Name,
       SUM(Facilities) AS Total_Complaints
FROM hospital_feedback
GROUP BY Org_Name
ORDER BY Total_Complaints DESC
LIMIT 10;

#2. Top 10 hospitals with Doctor Service complaints
SELECT Org_Name,
       SUM(Doctor_Service) AS Total_Complaints
FROM hospital_feedback
GROUP BY Org_Name
ORDER BY Total_Complaints DESC
LIMIT 10;

#3. Top 10 hospitals with Waiting Time complaints
SELECT Org_Name,
       SUM(Waiting_Time) AS Total_Complaints
FROM hospital_feedback
GROUP BY Org_Name
ORDER BY Total_Complaints DESC
LIMIT 10;

# VII Question: Provide service improvement recommendations based on patient complaint categories.
SELECT Org_Name,
       SUM(Facilities) AS Facility_Complaints,
       CASE
           WHEN SUM(Facilities) >= 15
               THEN 'High Priority Improvement'
           WHEN SUM(Facilities) >= 5
               THEN 'Moderate Priority Improvement'
           ELSE 'Low Priority'
       END AS Recommendation
FROM hospital_feedback
GROUP BY Org_Name
ORDER BY Facility_Complaints DESC
LIMIT 10;