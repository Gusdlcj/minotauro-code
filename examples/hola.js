const rl = require("readline").createInterface({ input: process.stdin, output: process.stdout });
rl.question("¿Cómo te llamas? ", n => { console.log(`Hola, ${n}. Bienvenido a Minotauro Code.`); rl.close(); });
