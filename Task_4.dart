class P {
  String nm;
  int _ag;

  static String uni = "Sohag University";

  P(this.nm, this._ag);

  int get ag => _ag;
  set ag(int v) => _ag = v;
}

class Emp extends P {
  double sal = 0;

  Emp(String nm, int ag, double sal) : super(nm, ag) {
    this.sal = sal;
  }

  void info() {
    print("Name: $nm");
    print("Age: $ag");
    print("Salary: ${sal.toInt()}");
  }
}

abstract class Sk {
  void prog();
  void comm();
}

class Dev extends Emp implements Sk {
  Dev(String nm, int ag, double sal) : super(nm, ag, sal);

  @override
  void prog() {
    print("Programming skill: Dart developer");
  }

  @override
  void comm() {
    print("Communication skill: Good team communication");
  }
}

void main() {
  print("University: ${P.uni}");

  Dev d = Dev("Ahmed", 25, 8000);

  d.info();
  d.prog();
  d.comm();
}
