void main() {
  // Test data
  Employee employee1 = Employee(
    hoTen: 'Nguyễn Văn Nam',
    soGioLamViec: 45,
    luongMoiGio: 150000,
  );

  Employee employee2 = Employee(
    hoTen: 'Trần Thị Nữ',
    soGioLamViec: 38,
    luongMoiGio: 200000,
  );

  // Calculate and display results
  displayEmployeeInfo(employee1);
  print('');
  displayEmployeeInfo(employee2);
}

class Employee {
  String hoTen;
  int soGioLamViec;
  int luongMoiGio;

  Employee({
    required this.hoTen,
    required this.soGioLamViec,
    required this.luongMoiGio,
  });

  // 1. Tính tổng lương = số giờ làm × lương mỗi giờ
  double getTongLuong() {
    return soGioLamViec * luongMoiGio.toDouble();
  }

  // 2. Thêm phụ cấp: Nếu làm hơn 40 giờ, nhân viên nhận thêm 20% tổng lương
  double getPhoCap() {
    double tongLuong = getTongLuong();
    if (soGioLamViec > 40) {
      return tongLuong * 0.20;
    }
    return 0;
  }

  // 3. Trừ thuế thu nhập
  double getThueSuat() {
    double tongLuongVaPhoCap = getTongLuong() + getPhoCap();

    // Lương trên 10 triệu: trừ 10%
    if (tongLuongVaPhoCap > 10000000) {
      return tongLuongVaPhoCap * 0.10;
    }
    // Lương từ 7 đến 10 triệu: trừ 5%
    else if (tongLuongVaPhoCap >= 7000000) {
      return tongLuongVaPhoCap * 0.05;
    }
    // Lương dưới 7 triệu: không trừ
    else {
      return 0;
    }
  }

  // 4. Tính lương thực lãnh
  double getLuongThucLanh() {
    return getTongLuong() + getPhoCap() - getThueSuat();
  }

  // In kết quả
  void inKetQua() {
    print('Họ tên: $hoTen');
    print('Số giờ làm việc: $soGioLamViec giờ');
    print('Lương mỗi giờ: ${luongMoiGio.toStringAsFixed(0)} VNĐ');
    print('-----------------------------------');
    print('Tổng lương: ${getTongLuong().toStringAsFixed(0)} VNĐ');
    print('Phụ cấp: ${getPhoCap().toStringAsFixed(0)} VNĐ');
    print('Thuế thu nhập: ${getThueSuat().toStringAsFixed(0)} VNĐ');
    print('-----------------------------------');
    print('Lương thực lãnh: ${getLuongThucLanh().toStringAsFixed(0)} VNĐ');
  }
}

// Hàm để hiển thị thông tin nhân viên
void displayEmployeeInfo(Employee employee) {
  employee.inKetQua();
}