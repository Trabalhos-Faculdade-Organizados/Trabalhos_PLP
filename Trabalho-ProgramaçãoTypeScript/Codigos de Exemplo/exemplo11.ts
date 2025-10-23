abstract class Animal {
    nome: string;

    constructor(nome: string) {
        this.nome = nome;
    }

    abstract fazer_alguma_coisa(): void;
}

class Mamifero extends Animal {
    especie: string;

    constructor(nome: string, especie: string) {
        super(nome);
        this.especie = especie;
    }

    fazer_alguma_coisa(): void {
        console.log(`${this.nome} está fazendo coisas de mamífero como amamentar e ter pelos.`);
    }
}

// const vira_lata = new Animal("Cachorro");
// Causa erro

const caramelo1 = new Mamifero("Cachorro", "canis familaris");
caramelo1.fazer_alguma_coisa()