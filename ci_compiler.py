import sys
import os

# Modelo de saída assembly especificado no PDF 
ASSEMBLY_TEMPLATE = """
.section .text
.globl _start
_start:
    {instruction}
    call imprime_num
    call sair

.include "runtime.s"
"""

def compile_file(input_filename):
    try:
        with open(input_filename, 'r') as f:
            content = f.read().strip()
    except FileNotFoundError:
        print(f"Erro: Arquivo '{input_filename}' não encontrado.")
        sys.exit(1)
    if not content.isdigit():
        print(f"Erro de Sintaxe: O programa deve conter apenas uma constante inteira (dígitos 0-9). Conteúdo encontrado: '{content}'")
        sys.exit(1)
    
    assembly_instruction = f"mov ${content}, %rax"
    
    final_code = ASSEMBLY_TEMPLATE.format(instruction=assembly_instruction)
    
    base_name = os.path.splitext(input_filename)[0]
    output_filename = f"{base_name}.s"
    
    with open(output_filename, 'w') as f:
        f.write(final_code)
        
    print(f"Compilação realizada com sucesso! Arquivo gerado: {output_filename}")

if __name__ == "__main__":
    if len(sys.argv) < 2:
        print("Uso: python3 ci_compiler.py <arquivo_entrada.ci>")
    else:
        compile_file(sys.argv[1])