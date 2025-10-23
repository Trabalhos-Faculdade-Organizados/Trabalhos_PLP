class Alvo {
    public requisicao(): string {
        return 'Alvo: Comportamento padrão do alvo';
    }
}

class Adaptado {
    public requisicaoEspecifica(): string {
        return 'odpatpadA od laicepse otnematropmoC';
    }
}

class Adaptador extends Alvo {
    private adaptado: Adaptado;

    constructor(adaptado: Adaptado) {
        super();
        this.adaptado = adaptado;
    }

    public requisicao(): string {
        const result = this.adaptado.requisicaoEspecifica().split('').reverse().join('');
        return `Adaptador: (TRADUZIDO) ${result}`;
    }
}

function Cliente(alvo: Alvo) {
    console.log(alvo.requisicao());
}

console.log('Cliente: Consigo trabalhar bem com o objeto Alvo:');
const alvo = new Alvo();
Cliente(alvo);

console.log('');

const adaptado = new Adaptado();
console.log('Cliente: A classe Adaptada tem uma interface estranha. Veja, não consigo entendê-la:');
console.log(`Adaptado: ${adaptado.requisicaoEspecifica()}`);

console.log('');

console.log('Cliente: Mas eu consigo trabalhar com ela via adaptador:');
const adaptador = new Adaptador(adaptado);
Cliente(adaptador);