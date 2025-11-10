CREATE TABLE Course (
    id SERIAL PRIMARY KEY,
    title VARCHAR(100),
    instructor VARCHAR(50),
    price NUMERIC(10, 2),
    duration INT
);

INSERT INTO Course (title, instructor, price, duration) VALUES
    ('SQL cơ bản cho người mới bắt đầu', 'Trần Văn Mạnh', 499000.00, 20),
    ('Lập trình Python từ A-Z', 'Nguyễn Thị Hoa', 999000.00, 45),
    ('Phân tích dữ liệu với R', 'Lê Đình Anh', 750000.00, 30),
    ('Thiết kế Web Responsive với HTML/CSS', 'Phạm Quốc Hùng', 399000.00, 25),
    ('Kỹ thuật tối ưu hóa truy vấn SQL', 'Trần Văn Mạnh', 899000.00, 15),
    ('Khoa học dữ liệu và Machine Learning', 'Nguyễn Thị Hoa', 1499000.00, 60);

-- Cập nhật giá tăng 15% cho các khóa học có thời lượng trên 30 giờ
    update Course
    set price = price * 1.15
    where duration > 30;

-- Xóa khóa học có tên chứa từ khóa “Demo”
    DELETE FROM Course
    where title ilike 'demo';

-- Hiển thị các khóa học có tên chứa từ “SQL” (không phân biệt hoa thường)
    select id, title, instructor, price, duration
        from Course
    where title ilike '%sql%';

-- Lấy 3 khóa học có giá nằm giữa 500,000 và 2,000,000, sắp xếp theo giá giảm dần
select id, title, instructor, price, duration
from Course
where price between 500000 and 2000000
order by price desc;