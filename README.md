# Compilador CI (Constantes Inteiras)

Atividade 2  
Disciplina: Construção de Compiladores I     
Professor: Andrei de Araujo Formiga  
Universidade Federal da Paraíba  

## Sobre o Projeto
Este projeto implementa um compilador para a linguagem CI. O compilador lê um arquivo fonte contendo uma constante inteira e gera um executável em Assembly x86-64 (Linux) que imprime esse valor na tela.

## Estrutura do Projeto
* `ci_compiler.py`: Código fonte do compilador (Python).
* `runtime.s`: Biblioteca de tempo de execução (Assembly) para impressão e saída.
* `teste_sucesso.ci`: Caso de teste válido.
* `teste_erro.ci`: Caso de teste inválido (erro de sintaxe).
* `Dockerfile`: Configuração para execução em ambiente isolado.

## Como Executar (Via Docker)

Certifique-se de ter o Docker instalado.

1. **Construir a imagem:**
   ```bash
   docker build -t compilador-ci .

2. **Iniciar o ambiente:**  
   ```bash
    docker run --rm -it -v "${PWD}:/app" compilador-ci

3. **Compilar e Executar (Dentro do Container): Execute a sequência de comandos abaixo para compilar o exemplo de sucesso:**
   ```bash
    # 1. Compilar (Gera o arquivo .s)
    python3 ci_compiler.py teste_sucesso.ci

    # 2. Montar (Gera o arquivo objeto .o)
    as --64 -o teste_sucesso.o teste_sucesso.s

    # 3. Ligar (Gera o executável final)
    ld -o teste_sucesso teste_sucesso.o

    # 4. Executar
    ./teste_sucesso

4. **Tratamento de Erros:**  
Para testar o tratamento de erros de sintaxe (caracteres não numéricos), execute: 
   ```bash
   python3 ci_compiler.py teste_erro.ci

O compilador exibirá uma mensagem de erro e interromperá a geração do código.
