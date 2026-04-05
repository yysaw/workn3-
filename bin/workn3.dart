void main() {
  print(formatName("Иван", "Иванов"));
  print(formatName("Иван", "Иванов", "Иванович"));

  print(calculate(10, 5, "+"));
  print(calculate(10, 5, "-"));
  print(calculate(10, 5, "*"));
  print(calculate(10, 5, "/"));
  print(calculate(10, 0, "/"));

  countSigns([1, -2, 0, 5, -7, 0, 3]);

  var result = transformList([1, 2, 3, 4], (x) => x * 2);
  print(result);

  print(sumDigits(12345));
}

String formatName(String name, String surname, [String? patronymic]) {
  if (patronymic == null) {
    return "$surname $name";
  }
  return "$surname $name $patronymic";
}

double? calculate(double a, double b, String operation) {
  switch (operation) {
    case "+":
      return a + b;
    case "-":
      return a - b;
    case "*":
      return a * b;
    case "/":
      if (b == 0) return null;
      return a / b;
    default:
      return null;
  }
}

void countSigns(List<int> numbers) {
  int positive = 0;
  int negative = 0;
  int zero = 0;

  for (var num in numbers) {
    if (num > 0) {
      positive++;
    } else if (num < 0) {
      negative++;
    } else {
      zero++;
    }
  }

  print("$positive");
  print("$negative");
  print("$zero");
}

List<int> transformList(List<int> list, int Function(int) transform) {
  return list.map(transform).toList();
}

int sumDigits(int n) {
  if (n == 0) return 0;
  return n % 10 + sumDigits(n ~/ 10);
}