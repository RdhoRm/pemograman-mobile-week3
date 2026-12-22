
void cariPosisiNilai(int target) {
  // Membuat isi dari List sesuai aturan
  List<List<int>> list2D = [
    [5, 10, 15],             
    [2, 4, 6, 8],            
    [1, 4, 9, 16, 25],       
    [3, 4, 5, 6, 7, 8]      
  ];

  print("Isi List:");
  for (var baris in list2D) {
    print(baris.join(" "));
  }
  
  print("Bilangan yang dicari: $target");

  bool ditemukan = false;
  for (int i = 0; i < list2D.length; i++) {
    for (int j = 0; j < list2D[i].length; j++) {
      if (list2D[i][j] == target) {
        print("$target berada di:");
        print("baris ${i + 1} kolom ${j + 1}");
        ditemukan = true;
      }
    }
  }

  if (!ditemukan) {
    print("$target tidak ditemukan di dalam List.");
  }
}


int cariFPB(int a, int b) {
  while (b != 0) {
    int t = b;
    b = a % b;
    a = t;
  }
  return a;
}

void tampilkanKPK(int bil1, int bil2) {
  int kpk = (bil1 * bil2) ~/ cariFPB(bil1, bil2);
  
  print("Bilangan 1: $bil1");
  print("Bilangan 2: $bil2");
  print("KPK $bil1 dan $bil2 = $kpk");
}


void tampilkanFPB(int bil1, int bil2) {
  int a = bil1;
  int b = bil2;
  
  // Menggunakan algoritma Euclidean
  while (b != 0) {
    int t = b;
    b = a % b;
    a = t;
  }
  
  int fpb = a;
  
  print("Bilangan 1: $bil1");
  print("Bilangan 2: $bil2");
  print("FPB $bil1 dan $bil2 = $fpb");
}


void main() {
  print("Mencari Posisi Nilai");
  cariPosisiNilai(2);
  print("");
  cariPosisiNilai(11);
  print("----------------------\n");
  
  print("KPK");
  tampilkanKPK(12, 8);
  print("");
  tampilkanKPK(15, 20);
  print("----------------------\n");

  print("FPB");
  tampilkanFPB(48, 18);
  print("");
  tampilkanFPB(27, 18);
  print("----------------------");
}