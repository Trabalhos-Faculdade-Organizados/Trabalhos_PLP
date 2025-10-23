/**
 * A interface Fábrica Abstrata (Abstract Factory) declara um conjunto de métodos que retornam diferentes produtos abstratos. 
 * 
 * Esses produtos são chamados de família e estão relacionados por um tema ou conceito de alto nível. 
 * 
 * Produtos de uma mesma família geralmente são capazes de colaborar entre si. 
 * 
 * Uma família de produtos pode ter várias variantes, mas os produtos de uma variante são incompatíveis com os de outra.
 */
interface FabricaAbstrata {
    criarProdutoA(): ProdutoAbstratoA;
    criarProdutoB(): ProdutoAbstratoB;
}

// --- FÁBRICAS CONCRETAS ---
class FabricaConcreta1 implements FabricaAbstrata {
    public criarProdutoA(): ProdutoAbstratoA {
        return new ProdutoConcretoA1();
    }

    public criarProdutoB(): ProdutoAbstratoB {
        return new ProdutoConcretoB1();
    }
}

class FabricaConcreta2 implements FabricaAbstrata {
    public criarProdutoA(): ProdutoAbstratoA {
        return new ProdutoConcretoA2();
    }

    public criarProdutoB(): ProdutoAbstratoB {
        return new ProdutoConcretoB2();
    }
}

// --- PRODUTOS ABSTRATOS ---
interface ProdutoAbstratoA {
    funcaoUtilA(): string;
}

interface ProdutoAbstratoB {
    funcaoUtilB(): string;
    outraFuncaoUtilB(colaborador: ProdutoAbstratoA): string;
}

// --- PRODUTOS CONCRETOS ---

class ProdutoConcretoA1 implements ProdutoAbstratoA {
    public funcaoUtilA(): string {
        return 'O resultado do produto A1.';
    }
}

class ProdutoConcretoA2 implements ProdutoAbstratoA {
    public funcaoUtilA(): string {
        return 'O resultado do produto A2.';
    }
}

/**
 * Estes Produtos Concretos são criados pelas Fábricas Concretas correspondentes.
 */
class ProdutoConcretoB1 implements ProdutoAbstratoB {
    public funcaoUtilB(): string {
        return 'O resultado do produto B1.';
    }

    public outraFuncaoUtilB(colaborador: ProdutoAbstratoA): string {
        const resultado = colaborador.funcaoUtilA();
        return `O resultado do B1 colaborando com (${resultado})`;
    }
}

class ProdutoConcretoB2 implements ProdutoAbstratoB {
    public funcaoUtilB(): string {
        return 'O resultado do produto B2.';
    }

    public outraFuncaoUtilB(colaborador: ProdutoAbstratoA): string {
        const resultado = colaborador.funcaoUtilA();
        return `O resultado do B2 colaborando com (${resultado})`;
    }
}

// --- CÓDIGO CLIENTE ---
/*
    O código cliente trabalha com fábricas e produtos apenas através de tipos
    abstratos: FabricaAbstrata e ProdutoAbstrato. 
    Isso permite que você passe qualquer subclasse de fábrica ou produto para o código cliente sem quebrá-lo.
 */
function codigoCliente(fabrica: FabricaAbstrata) {
    const produtoA = fabrica.criarProdutoA();
    const produtoB = fabrica.criarProdutoB();

    console.log(produtoB.funcaoUtilB());
    console.log(produtoB.outraFuncaoUtilB(produtoA));
}

// --- EXECUÇÃO ---
console.log('Cliente: Testando o código cliente com o primeiro tipo de fábrica...');
codigoCliente(new FabricaConcreta1());

console.log('');

console.log('Cliente: Testando o mesmo código cliente com o segundo tipo de fábrica...');
codigoCliente(new FabricaConcreta2());

/*
OUTPUT:

Cliente: Testando o código cliente com o primeiro tipo de fábrica...
O resultado do produto B1.
O resultado do B1 colaborando com o (O resultado do produto A1.)

Cliente: Testando o mesmo código cliente com o segundo tipo de fábrica...
O resultado do produto B2.
O resultado do B2 colaborando com o (O resultado do produto A2.)
*/