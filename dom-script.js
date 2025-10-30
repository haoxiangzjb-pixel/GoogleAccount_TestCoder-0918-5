// Função para gerar um nome de arquivo aleatório
function generateRandomFileName(extension = 'txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + '.' + extension;
}

// Função para alterar o texto de elementos no DOM
function changeElementText(elementId, newText) {
    const element = document.getElementById(elementId);
    if (element) {
        element.textContent = newText;
        return true;
    }
    console.error(`Element with ID '${elementId}' not found.`);
    return false;
}

// Função para salvar o conteúdo do DOM em um arquivo
function saveDOMToFile() {
    // Alterar o texto de alguns elementos
    changeElementText('title', 'Updated Title - DOM Manipulated!');
    changeElementText('content', 'This content has been updated through DOM manipulation.');

    // Obter o conteúdo HTML atualizado
    const htmlContent = document.documentElement.outerHTML;

    // Gerar nome de arquivo aleatório
    const fileName = generateRandomFileName('html');

    // Criar um objeto Blob com o conteúdo
    const blob = new Blob([htmlContent], { type: 'text/html' });

    // Criar um link para download
    const link = document.createElement('a');
    link.href = URL.createObjectURL(blob);
    link.download = fileName;
    
    // Adicionar o link temporariamente ao documento e clicar nele
    document.body.appendChild(link);
    link.click();
    
    // Remover o link após o download
    document.body.removeChild(link);

    console.log(`DOM content saved to file: ${fileName}`);
    alert(`DOM content saved to file: ${fileName}`);
}

// Adicionar evento de clique ao botão
document.addEventListener('DOMContentLoaded', function() {
    const button = document.getElementById('changeText');
    if (button) {
        button.addEventListener('click', saveDOMToFile);
    }
});

// Executar automaticamente uma vez quando a página carregar (opcional)
// setTimeout(saveDOMToFile, 2000); // Executa após 2 segundos