class SinhVien {
  String name; double gpa;
  SinhVien(this.name, this.gpa);
}

void main() {
  // BÀI 4 & 10: Khởi tạo danh sách nhanh
  final svList = [
    SinhVien("An", 8.5), SinhVien("Bình", 4.0), SinhVien("Chi", 7.2)
  ];

  // BÀI 6 & 8: Arrow function lồng trong hàm in
  void printHeader() => print("=== PHONG CÁCH FUNCTIONAL ===");
  printHeader();

  // BÀI 3 & 9: Dùng 'where' để lọc và 'forEach' để in (Thay cho if-else và for)
  print("Các SV đậu:");
  svList.where((sv) => sv.gpa >= 5.0).forEach((sv) => print("${sv.name}: ${sv.gpa}"));

  // BÀI 2 & 7: Dùng 'fold' để tính tổng (Thay cho toán tử + thông thường)
  double tongDiem = svList.fold(0, (prev, sv) => prev + sv.gpa);
  print("GPA Trung bình: ${(tongDiem / svList.length).toStringAsFixed(2)}");

  // BÀI 5: Map thống kê nhanh bằng Collection if
  var stats = {
    "count": svList.length,
    "hasHighAchiever": svList.any((sv) => sv.gpa > 9.0)
  };
  print("Thống kê: $stats");
}
