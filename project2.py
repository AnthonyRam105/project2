import mysql.connector

conn = mysql.connector.connect(
    host="localhost",
    user="root",
    password="Ramirez1$",
    database="project2"
)

cursor = conn.cursor()
file = open("output.txt", "w")

def run_query(title, query):
    print(f"\n--- {title} ---")
    file.write(f"\n--- {title} ---\n")

    cursor.execute(query)
    rows = cursor.fetchall()

    for row in rows:
        print(row)
        file.write(str(row) + "\n")

run_query("Function 1", "SELECT * FROM titles")

run_query("Function 4", """
SELECT p.pubID, p.pname
FROM publishers p
JOIN titles t ON p.pubID = t.pubID
GROUP BY p.pubID, p.pname
HAVING COUNT(t.titleID) = (
    SELECT MIN(title_count)
    FROM (
        SELECT COUNT(*) AS title_count
        FROM titles
        GROUP BY pubID
    ) AS counts
)
""")

run_query("Function 5", """
SELECT a.auID, a.aName, COUNT(ta.titleID)
FROM authors a
JOIN titleauthors ta ON a.auID = ta.auID
GROUP BY a.auID, a.aName
ORDER BY COUNT(ta.titleID) DESC
""")

run_query("Function 6", """
SELECT t.title
FROM titles t
JOIN titleauthors ta ON t.titleID = ta.titleID
GROUP BY t.titleID, t.title
HAVING COUNT(ta.auID) = 1
""")

run_query("Function 7", """
SELECT DISTINCT p.pname
FROM publishers p
JOIN titles t ON p.pubID = t.pubID
WHERE t.cover = 'HARD COVER'
AND t.price > 450
""")

run_query("Function 8", """
SELECT DISTINCT a.aName
FROM authors a
JOIN titleauthors ta ON a.auID = ta.auID
JOIN titles t ON ta.titleID = t.titleID
JOIN subjects s ON t.subID = s.subID
WHERE s.sName = 'VISUAL BASIC.NET'
AND a.auID NOT IN (
    SELECT DISTINCT a2.auID
    FROM authors a2
    JOIN titleauthors ta2 ON a2.auID = ta2.auID
    JOIN titles t2 ON ta2.titleID = t2.titleID
    JOIN subjects s2 ON t2.subID = s2.subID
    WHERE s2.sName = 'JAVA LANGUAGE'
)
""")

run_query("Function 9", """
SELECT aName, email
FROM authors
WHERE email LIKE '%@GMAIL.COM'
""")

run_query("Function 10", "SELECT titleID, title, pubDate, price FROM titles")

file.close()
cursor.close()
conn.close()

print("\nOutput saved to output.txt")