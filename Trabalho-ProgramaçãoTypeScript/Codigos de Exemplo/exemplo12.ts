interface Inseto {
    nome: string;
    especie: string;
    numero_de_pernas: number;
    imposto_de_renda?: number; // atributo opcional
    comer(): void;
}

class Libelula implements Inseto {
    nome: string;
    especie: string;
    numero_de_pernas: number;
    imposto_de_renda?: number;

    constructor(nome_n: string){
        this.nome = nome_n;
        this.especie = "orthemis ferruginea";
        this.numero_de_pernas = 6;
        this.imposto_de_renda = 4000;
    }

    comer(): void {
        console.log(`${this.nome} comeu um mosquito` );
    }
}

