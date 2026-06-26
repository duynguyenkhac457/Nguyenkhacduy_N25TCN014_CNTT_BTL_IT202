-- =======================================================
-- HỆ THỐNG QUẢN LÝ KHÓA HỌC TRUNG TÂM ĐÀO TẠO
-- =======================================================

-- -------------------------------------------------------
-- YÊU CẦU 1 & 2: THIẾT KẾ VÀ TẠO BẢNG CSDL
-- -------------------------------------------------------
CREATE DATABASE IF NOT EXISTS CourseManagement;
USE CourseManagement;

-- Tạo bảng students
CREATE TABLE IF NOT EXISTS students (
    student_id VARCHAR(20) PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    gender VARCHAR(10),
    age INT
);

-- Tạo bảng courses
CREATE TABLE IF NOT EXISTS courses (
    course_id VARCHAR(20) PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    tuition_fee DECIMAL(10, 2)
);

-- Tạo bảng enrollments (Quan hệ N-1 với students và courses)
CREATE TABLE IF NOT EXISTS enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id VARCHAR(20),
    course_id VARCHAR(20),
    enroll_date DATE,
    score DECIMAL(4, 2),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(course_id) ON DELETE CASCADE
);

-- -------------------------------------------------------
-- YÊU CẦU 3: NHẬP DỮ LIỆU
-- -------------------------------------------------------

-- Xóa dữ liệu cũ (nếu chạy lại script nhiều lần)
DELETE FROM enrollments;
DELETE FROM students;
DELETE FROM courses;

-- Nhập dữ liệu 10 sinh viên
INSERT INTO students (student_id, full_name, gender, age) VALUES
('n25dtcn014', 'Nguyễn  khắc Duy', 'Nam', 19),
('SV002', 'Nguyễn Văn Minh Tín', 'Nam', 19),
('SV003', 'Lâm Nhựt Hải Đăng', 'Nam', 19),
('SV004', 'Trần Thị Mai', 'Nữ', 20),
('SV005', 'Lê Hải Nguyên', 'Nam', 19),
('SV006', 'Phạm Việt Trung', 'Nam', 21),
('SV007', 'Huỳnh Khoa', 'Nam', 19),
('SV008', 'Nguyễn Phát Đạt', 'Nam', 19),
('SV009', 'Đỗ Lan Anh', 'Nữ', 18),
('SV010', 'Vũ Tuấn Kiệt', 'Nam', 20);

-- Nhập dữ liệu 5 khóa học
INSERT INTO courses (course_id, course_name, tuition_fee) VALUES
('C01', 'Java', 2500000),
('C02', 'Python', 2000000),
('C03', 'MySQL', 1500000),
('C04', 'ReactJS', 2200000),
('C05', 'Testing', 1800000);

-- Nhập 15 bản ghi đăng ký học
INSERT INTO enrollments (student_id, course_id, enroll_date, score) VALUES
('n25dtcn020', 'C01', '2026-06-01', 9.0),
('n25dtcn020', 'C03', '2026-06-02', 8.5),
('SV002', 'C01', '2026-06-01', 7.5),
('SV003', 'C02', '2026-06-03', 8.0),
('SV003', 'C04', '2026-06-04', 9.5),
('SV004', 'C01', '2026-06-05', 6.5),
('SV004', 'C05', '2026-06-06', 7.0),
('SV005', 'C03', '2026-06-02', 8.0),
('SV006', 'C02', '2026-06-07', 5.5),
('SV007', 'C04', '2026-06-08', 8.5),
('SV008', 'C05', '2026-06-09', 9.0),
('SV009', 'C02', '2026-06-10', 7.5),
('SV009', 'C01', '2026-06-11', 8.0),
('SV010', 'C03', '2026-06-12', 6.0),
('SV010', 'C04', '2026-06-13', 7.5);

-- -------------------------------------------------------
-- TRUY VẤN DỮ LIỆU
-- -------------------------------------------------------

-- Câu 1: Hiển thị toàn bộ sinh viên.
SELECT * FROM students;

-- Câu 2: Hiển thị Tên sinh viên, Tuổi sử dụng Alias.
SELECT full_name AS 'Tên sinh viên', age AS 'Tuổi' FROM students;

-- Câu 3: Cập nhật tuổi của một sinh viên bất kỳ theo mã sinh viên.
UPDATE students SET age = 22 WHERE student_id = 'SV004';

-- Câu 4: Xóa một bản ghi đăng ký học (xóa theo mã sinh viên và mã khóa học để an toàn).
DELETE FROM enrollments WHERE student_id = 'SV010' AND course_id = 'C03';

-- Câu 5: Đếm số lượng sinh viên.
SELECT COUNT(student_id) AS total_students FROM students;

-- Câu 6: Tính Điểm cao nhất, Điểm thấp nhất, Điểm trung bình.
SELECT 
    MAX(score) AS max_score, 
    MIN(score) AS min_score, 
    AVG(score) AS avg_score 
FROM enrollments;

-- Câu 7: Tính tổng học phí của tất cả khóa học.
SELECT SUM(tuition_fee) AS total_tuition FROM courses;

-- Câu 8 & 17: Đếm số sinh viên theo từng khóa học.
SELECT 
    c.course_name, 
    COUNT(e.student_id) AS total_student 
FROM courses c
LEFT JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- Câu 9 & 18: Tính điểm trung bình của từng khóa học.
SELECT 
    c.course_name, 
    AVG(e.score) AS average_score 
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name;

-- Câu 10: Tìm khóa học có trên 2 sinh viên.
SELECT 
    c.course_name,
    COUNT(e.student_id) AS total_student
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING COUNT(e.student_id) > 2;

-- Câu 11: Tìm sinh viên có điểm cao nhất.
SELECT s.full_name, e.score 
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.score = (SELECT MAX(score) FROM enrollments);

-- Câu 12: Tìm sinh viên có điểm thấp nhất.
SELECT s.full_name, e.score 
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.score = (SELECT MIN(score) FROM enrollments);

-- Câu 13: Tìm sinh viên có điểm cao hơn điểm trung bình.
SELECT DISTINCT s.full_name 
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
WHERE e.score > (SELECT AVG(score) FROM enrollments);

-- Câu 14: Tìm khóa học có học phí cao nhất.
SELECT * FROM courses 
WHERE tuition_fee = (SELECT MAX(tuition_fee) FROM courses);

-- Câu 15: Hiển thị Tên sinh viên, Tên khóa học, Điểm.
SELECT 
    s.full_name AS 'Tên sinh viên', 
    c.course_name AS 'Tên khóa học', 
    e.score AS 'Điểm'
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Câu 16: Hiển thị Tên sinh viên, Tên khóa học, Ngày đăng ký.
SELECT 
    s.full_name AS 'Tên sinh viên', 
    c.course_name AS 'Tên khóa học', 
    e.enroll_date AS 'Ngày đăng ký'
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

-- Câu 19: Tìm khóa học có nhiều sinh viên nhất.
SELECT 
    c.course_name, 
    COUNT(e.student_id) AS total_student 
FROM courses c
JOIN enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
ORDER BY total_student DESC
LIMIT 1;

-- Câu 20: Tìm sinh viên học nhiều khóa học nhất.
SELECT 
    s.full_name, 
    COUNT(e.course_id) AS total_courses 
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.student_id, s.full_name
ORDER BY total_courses DESC
LIMIT 1;

-- Câu 21: Hiển thị danh sách sinh viên có điểm cao hơn điểm trung bình của khóa học đang học.
SELECT 
    s.full_name, 
    c.course_name, 
    e.score 
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id
WHERE e.score > (
    SELECT AVG(score) 
    FROM enrollments e2 
    WHERE e2.course_id = e.course_id
);
