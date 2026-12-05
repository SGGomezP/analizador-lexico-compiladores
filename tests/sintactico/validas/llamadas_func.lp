// "func" es un prefijo opcional de llamada; tambien puede ser un identificador normal
int suma(int a, int b) { return a + b; }
void saludar() { println("hola"); }
void main() {
    int func;
    int r, k = 3;
    func = 4;
    r = func suma(func, k);
    func saludar();
    saludar();
    r = suma(1, 2) * -3 + func suma(r, 1);
    println("r = ", func suma(r, k));
    return;
}
