CREATE DATABASE Session05_Bài6;
USE Session05_Bài6;
CREATE TABLE SanPham (
    MaSP VARCHAR(10),
    TenSP VARCHAR(255),
    DanhMuc VARCHAR(100),
    SoLuongTon INT,
    NhaCungCap VARCHAR(100),
    NgayNhapKho DATE,
    TrangThai VARCHAR(50)
);
INSERT INTO SanPham (MaSP, TenSP, DanhMuc, SoLuongTon, NhaCungCap, NgayNhapKho, TrangThai) VALUES
('DB001', 'Nồi chiên không dầu', 'Đồ bếp', 25, 'Sunhouse Group', '2023-03-15', 'Bán chạy'),
('DD002', 'Máy sấy tóc', 'Điện gia dụng', 50, 'Philips VN', '2023-09-05', 'Hàng mới'),
('DB003', 'Bộ dao làm bếp', 'Đồ bếp', 15, 'Elmich', '2023-02-20', 'Bán chạy'),
('TT004', 'Bàn ủi hơi nước', 'Thiết bị tiện ích', 30, 'Philips VN', '2023-08-10', 'Bán chạy'),
('DB005', 'Máy xay sinh tố', 'Đồ bếp', 8, 'Sunhouse Group', '2023-04-01', 'Tồn kho');
update SanPham
set NhaCungCap = 'Tập đoàn SunHouse'
where NhaCungCap = 'SunHouse Group';
select*
from SanPham
where DanhMuc = 'Đồ bếp' and NgayNhapKho < '2023-05-01';
update SanPham
set TrangThai = 'Xả hàng tồn kho'
where DanhMuc = 'Đồ bếp' and NgayNhapKho < '2023-05-01';
select*
from SanPham
where TrangThai = 'Xả hàng tồn kho' or SoLuongTon < 10
order by SoLuongTon ASC;
