class Animal {
    locomover(): void {
        console.log("O animal está se locomovendo...");
    }
}

class Panda extends Animal {
    locomover(): void {
        console.log("Anda na terra");
    }
}

class Peixe extends Animal {
    locomover(): void {
        console.log("Nadar pelo mar");
    }
}

class Passaro extends Animal {
    locomover(): void {
        console.log("voar pelo ceu");
    }
}

const animais: Animal[] = [
    new Panda(), new Peixe(), new Passaro()
];

for (const animal of animais){
    animal.locomover();
}