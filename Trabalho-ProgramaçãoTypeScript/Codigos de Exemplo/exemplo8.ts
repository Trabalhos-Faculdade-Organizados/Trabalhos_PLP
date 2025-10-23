class Conta {
    private saldo: number;

    constructor(saldoInicial: number) {
        this.saldo = saldoInicial;
    }

    depositar(valor: number): void {
        if (valor > 0) {
            this.saldo += valor;
        } else {
            console.log("Valor de depósito inválido.");
        }
    }

    consultarSaldo(): number {
        return this.saldo;
    }
}

const minhaConta = new Conta(1000);
minhaConta.depositar(500); // 1500

console.log("Saldo atual:", minhaConta.consultarSaldo()); 
// minhaConta.saldo = 99999; --- Erro: Invalido