# Ambiente de prática — Assembly RISC-V (RV64)

Projeto para escrever Assembly RISC-V em um computador Linux x86-64 e executar
o programa como um processo Linux usando QEMU user-mode. Não precisa de
máquina virtual completa, kernel RISC-V nem placa física.

## Dependências (Debian)

    sudo apt install make gcc-riscv64-linux-gnu binutils-riscv64-linux-gnu qemu-user

Se já estiverem instaladas, não precisa repetir a instalação.

## Estrutura

    riscv-pratica/
    ├── Makefile
    ├── README.md
    ├── src/
    │   └── main.s
    ├── lib/        # rotinas auxiliares opcionais
    └── build/      # objetos e executável gerados

## Comandos

    make            # compila e monta build/programa
    make run        # compila, se necessário, e executa no QEMU
    make disasm     # desmonta o executável, sem aliases
    make trace      # executa mostrando as chamadas de sistema
    make clean      # remove os arquivos gerados

Após make run, a saída esperada do exemplo é:

    Ola, RISC-V!

Também pode executar diretamente:

    qemu-riscv64 ./build/programa

## Como escrever seus exercícios

Edite src/main.s. Há uma única entrada _start, sem biblioteca C.
O Makefile inclui arquivos .s (Assembly) e .S (Assembly com pré-processador)
diretamente nas pastas src/ e lib/. Mantenha somente uma definição de _start.
As funções auxiliares podem ficar em lib/ e ser chamadas com call.

O executável é ELF Linux de 64 bits, ligado estaticamente, sem libc.
As instruções ecall do exemplo usam a ABI de chamadas de sistema do Linux
RISC-V: a7 contém o número da chamada; a0-a5 recebem argumentos.
write = 64; exit = 93. O código de saída fica em a0 para exit.
Não confunda isso com a ABI de chamada de funções.

O alvo padrão usa RV64GC (sem extensão vetorial). Quando quiser avançar para
RVV, é possível selecionar a arquitetura RV64GCV:

    make clean
    make run ARCH=rv64gcv QEMU_FLAGS="-cpu rv64,v=true,vlen=256"

O suporte a RVV e às opções de CPU depende da versão instalada do QEMU.
Execute make clean antes de trocar ARCH ou ABI, e depois de remover ou
renomear fontes, para evitar reaproveitar objetos de configurações anteriores.
