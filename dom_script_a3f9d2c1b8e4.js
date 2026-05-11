// Script JavaScript para manipulação do DOM
// Altera o texto de um elemento HTML

document.addEventListener('DOMContentLoaded', function() {
    // Seleciona o elemento pelo ID
    const elemento = document.getElementById('meuElemento');
    
    // Verifica se o elemento existe
    if (elemento) {
        // Altera o texto do elemento
        elemento.textContent = 'Texto alterado via JavaScript!';
        
        // Alternativamente, pode usar innerText ou innerHTML
        // elemento.innerText = 'Texto alterado via JavaScript!';
        // elemento.innerHTML = '<strong>Texto alterado via JavaScript!</strong>';
        
        console.log('Texto do elemento alterado com sucesso!');
    } else {
        console.error('Elemento não encontrado no DOM.');
    }
});

// Função adicional para alterar texto de elementos por classe
function alterarTextoPorClasse(nomeClasse, novoTexto) {
    const elementos = document.getElementsByClassName(nomeClasse);
    
    if (elementos.length > 0) {
        for (let i = 0; i < elementos.length; i++) {
            elementos[i].textContent = novoTexto;
        }
        console.log(`Texto alterado em ${elementos.length} elemento(s) da classe "${nomeClasse}".`);
    } else {
        console.error(`Nenhum elemento encontrado com a classe "${nomeClasse}".`);
    }
}

// Função adicional para alterar texto de elementos por tag
function alterarTextoPorTag(nomeTag, novoTexto) {
    const elementos = document.getElementsByTagName(nomeTag);
    
    if (elementos.length > 0) {
        for (let i = 0; i < elementos.length; i++) {
            elementos[i].textContent = novoTexto;
        }
        console.log(`Texto alterado em ${elementos.length} elemento(s) da tag "${nomeTag}".`);
    } else {
        console.error(`Nenhum elemento encontrado com a tag "${nomeTag}".`);
    }
}
