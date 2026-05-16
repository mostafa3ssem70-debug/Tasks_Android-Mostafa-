void main() {
  Set<String> names = {};

  void add(String nm) {
    names.add(nm);
  }

  void recP(List<String> list, int idx) {
    if (idx < list.length) {
      print("Recursive print: ${list[idx]}");
      recP(list, idx + 1);
    }
  }

  add("Mostafa");
  add("Mahmoud");

  names.forEach((nm) => print("Lambda print: $nm"));

  recP(names.toList(), 0);

  Set<String> newN = {"Sohila", "Ahmed"};
  names = {...names, ...newN};

  Map<String, List<double>> data = {};

  void addC(String nm, String cName, {double g = 0}) {
    if (!data.containsKey(nm)) {
      data[nm] = [];
    }
    data[nm]!.add(g);
  }

  double avg(String nm) {
    List<double> grads = data[nm] ?? [];
    if (grads.isEmpty) return 0;
    return grads.reduce((a, b) => a + b) / grads.length;
  }

  addC("Mostafa", "Dart", g: 90);
  addC("Mostafa", "Logic", g: 80);
  print("Average Result: ${avg("Mostafa")}");
}
