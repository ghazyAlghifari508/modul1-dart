int go(int n) {
  int s = 0;
  int f = 1;

  for (int i = 2; i <= n; i++) {
    if (n % i == 0) {
      if (i - f > s) {
        s = i - f;
      }
      f = i;
    }
  }
  return s;
}

void main() {
  print("Hasil go(30) = ${go(30)}");

  int N = 12;
  int hasil = go(N);

  if (hasil >= N / 2) {
    print("BENAR, karena $hasil >= ${N / 2}");
  } else {
    print("SALAH, karena $hasil < ${N / 2}");
  }
}
