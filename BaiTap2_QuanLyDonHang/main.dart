void main() {
  // Test data - Tạo các đơn bán hàng
  SalesOrder order1 = SalesOrder(
    tenSanPham: 'San Pham 1',
    soLuongMua: 2,
    donGia: 25000000,
  );

  SalesOrder order2 = SalesOrder(
    tenSanPham: 'San Pham 2',
    soLuongMua: 3,
    donGia: 800000,
  );

  SalesOrder order3 = SalesOrder(
    tenSanPham: 'San Pham 3',
    soLuongMua: 1,
    donGia: 400000,
  );

  // Hiển thị kết quả
  inHoaDon(order1);
  print('\n');
  inHoaDon(order2);
  print('\n');
  inHoaDon(order3);
}

class SalesOrder {
  String tenSanPham;
  int soLuongMua;
  int donGia;

  SalesOrder({
    required this.tenSanPham,
    required this.soLuongMua,
    required this.donGia,
  });

  // 1. Tính thành tiền = số lượng × đơn giá
  double tinhThanhTien() {
    return soLuongMua * donGia.toDouble();
  }

  // 2. Áp dụng giảm giá
  double tinhGiamGia() {
    double thanhTien = tinhThanhTien();

    // Nếu thành tiền >= 1,000,000, giảm giá 10%
    if (thanhTien >= 1000000) {
      return thanhTien * 0.10;
    }
    // Nếu thành tiền từ 500,000 đến dưới 1,000,000, giảm giá 5%
    else if (thanhTien >= 500000) {
      return thanhTien * 0.05;
    }
    // Nếu dưới 500,000, không giảm giá
    else {
      return 0;
    }
  }

  // Tính số tiền sau khi giảm giá
  double tinhSoTienSauGiamGia() {
    return tinhThanhTien() - tinhGiamGia();
  }

  // 3. Tính thuế VAT 8% trên tổng số tiền sau giảm giá
  double tinhThueVAT() {
    return tinhSoTienSauGiamGia() * 0.08;
  }

  // Tính tổng thanh toán cuối cùng
  double tinhTongThanhToan() {
    return tinhSoTienSauGiamGia() + tinhThueVAT();
  }

  // 4. In hóa đơn bao gồm:
  // - Tên sản phẩm, số lượng, đơn giá
  // - Thành tiền, giảm giá, thuế VAT, và tổng thanh toán cuối cùng
  void inHoaDon() {
    print('           HÓA ĐƠN BÁN HÀNG                  ');
    print('');
    print('Tên sản phẩm: $tenSanPham');
    print('Số lượng mua: $soLuongMua');
    print('Đơn giá: ${donGia.toStringAsFixed(0)} VNĐ');
    print('────────────────────────────────────────────');
    print('Thành tiền: ${tinhThanhTien().toStringAsFixed(0)} VNĐ');
    print('Giảm giá: ${tinhGiamGia().toStringAsFixed(0)} VNĐ');
    print('Số tiền sau giảm giá: ${tinhSoTienSauGiamGia().toStringAsFixed(0)} VNĐ');
    print('────────────────────────────────────────────');
    print('Thuế VAT (8%): ${tinhThueVAT().toStringAsFixed(0)} VNĐ');
    print('════════════════════════════════════════════');
    print('TỔNG THANH TOÁN: ${tinhTongThanhToan().toStringAsFixed(0)} VNĐ');
    print('════════════════════════════════════════════');
  }
}

// Hàm để in hóa đơn
void inHoaDon(SalesOrder order) {
  order.inHoaDon();
}