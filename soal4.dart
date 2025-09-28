import 'dart:io';

const int MOD = 1000000007;

void main() {
  String? line1 = stdin.readLineSync();
  if (line1 == null) return;
  int B = int.parse(line1.trim());

  String? line2 = stdin.readLineSync();
  if (line2 == null) return;
  String Y = line2.trim();

  int n = Y.length;

  int maxLen = (B - 1).toString().length;

  List<int> dp = List<int>.filled(n + 1, 0);
  dp[0] = 1;

  for (int i = 0; i < n; i++) {
    if (dp[i] == 0) continue;

    if (Y[i] == '0') {
      dp[i + 1] = (dp[i + 1] + dp[i]) % MOD;
      continue;
    }

    int val = 0;
    for (int l = 1; l <= maxLen && i + l <= n; l++) {
      int digit = Y.codeUnitAt(i + l - 1) - 48;
      val = val * 10 + digit;
      if (val >= B) break;
      dp[i + l] = (dp[i + l] + dp[i]) % MOD;
    }
  }

  print(dp[n] % MOD);
}
