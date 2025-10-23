class BadGreeter {
    name: string;
}

class GoodGreeter {
  name: string;
 
  constructor() {
    this.name = "hello";
  }
}

class OKGreeter {
  // Diz ao TypeScript:
  // "Confia em mim, eu vou inicializar isso"
  name!: string;
}