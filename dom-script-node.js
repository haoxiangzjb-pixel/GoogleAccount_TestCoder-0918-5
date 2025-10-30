// Script para demonstrar manipulação de DOM e salvamento em arquivo com nome aleatório
// Este script simula a manipulação de DOM e gera um arquivo com conteúdo alterado

// Gerar nome de arquivo aleatório
function generateRandomFileName(extension = 'txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + '.' + extension;
}

// Simular um objeto DOM simples para demonstração
const simulatedDOM = {
    elements: {
        title: { textContent: 'Original Title' },
        content: { textContent: 'This is the original content.' }
    },
    
    getElementById: function(id) {
        return this.elements[id] || null;
    }
};

// Função para alterar o texto de elementos (simulando manipulação de DOM)
function changeElementText(elementId, newText) {
    const element = simulatedDOM.getElementById(elementId);
    if (element) {
        element.textContent = newText;
        console.log(`Element '${elementId}' text changed to: ${newText}`);
        return true;
    }
    console.error(`Element with ID '${elementId}' not found.`);
    return false;
}

// Função para simular a manipulação de DOM e salvar conteúdo
function simulateDOMManipulationAndSave() {
    console.log('Simulating DOM manipulation...');
    
    // Alterar o texto de alguns elementos
    changeElementText('title', 'Updated Title - DOM Manipulated!');
    changeElementText('content', 'This content has been updated through DOM manipulation.');
    
    // Simular o conteúdo HTML atualizado
    const htmlContent = `<!DOCTYPE html>
<html>
<head>
    <title>DOM Manipulation Test</title>
</head>
<body>
    <h1 id="title">${simulatedDOM.elements.title.textContent}</h1>
    <p id="content">${simulatedDOM.elements.content.textContent}</p>
    <button id="changeText">Change Text</button>
</body>
</html>`;

    // Gerar nome de arquivo aleatório
    const fileName = generateRandomFileName('html');
    
    // Em um ambiente real com Node.js, usaríamos fs para escrever o arquivo
    // Mas como não temos acesso direto ao módulo fs no ambiente atual, 
    // apenas simularemos o processo e mostraremos o nome do arquivo
    
    console.log('\nDOM manipulation completed!');
    console.log(`Content would be saved to file: ${fileName}`);
    console.log('\nUpdated content:');
    console.log(htmlContent);
    
    return { fileName, content: htmlContent };
}

// Executar a simulação
simulateDOMManipulationAndSave();