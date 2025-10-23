class Individuo {
    nome: string;
    constructor(nome: string) {
        this.nome = nome;
    }
}

class Estudante extends Individuo {
    disciplina: string;
    constructor(nome: string, disciplina: string) {
        super(nome);
        this.disciplina = disciplina;
    }
}

class Funcionario extends Individuo {
    salario: number;
    constructor(nome: string, salario: number) {
        super(nome);
        this.salario = salario;
    }
}