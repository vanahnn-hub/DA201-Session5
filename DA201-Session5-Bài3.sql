CREATE DATABASE SESSION05_Bài3;
USE SESSION05_Bài3;
CREATE TABLE DonHang (
    MaDonHang INT,
    NgayDatHang DATE,
    TongGiaTri INT,
    ThanhPhoGiaoHang VARCHAR(100)
);
INSERT INTO DonHang (MaDonHang, NgayDatHang, TongGiaTri, ThanhPhoGiaoHang) VALUES
(101, '2023-10-15', 1500000, 'Hà Nội'),
(102, '2023-10-18', 800000, 'Đà Nẵng'),
(103, '2023-10-20', 2200000, 'TP. Hồ Chí Minh'),
(104, '2023-10-22', 750000, 'Hà Nội'),
(105, '2023-10-25', 3100000, 'TP. Hồ Chí Minh');
select*
from DonHang s
where s.TongGiaTri > 1000000;
select*
from DonHang s
where s.ThanhPhoGiaoHang = 'TP. Hồ Chí Minh';
select*
from DonHang s
order by s.TongGiaTri, s.TongGiaTri DESC;
select distinct s.ThanhPhoGiaoHang
from DonHang s;