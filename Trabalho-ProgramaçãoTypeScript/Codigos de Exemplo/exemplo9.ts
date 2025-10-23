class Funcionario {
    protected nome: string;

    constructor(nome: string) {
        this.nome = nome;
    }
}

class Gerente extends Funcionario {
    apresentar(): string {
        return `Olá, meu nome é ${this.nome} e sou gerente.`;
    }
}

