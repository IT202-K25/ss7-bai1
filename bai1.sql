/*Toán tử =: Trong SQL, đây là toán tử so sánh đơn trị (scalar comparison)
Nó chỉ có thể so sánh 1 giá trị với 1 giá trị duy nhất.
Nguyên nhân sập hệ thống: Khi ông A chỉ có 1 khóa học, Subquery trả về 1 dòng (ví dụ: 50), câu lệnh chạy đúng. 
Khi ông A có nhiều khóa học với các mức giá khác nhau, Subquery trả về một tập hợp (ví dụ: {50, 100, 150}).*/

SELECT title, price
FROM Courses
WHERE price IN (SELECT price FROM Courses WHERE instructor_id = 5);