// JavaScript script to manipulate DOM and save to file with random name

// Function to generate a random filename
function generateRandomFileName(extension = 'txt') {
    const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    const length = 10; // Length of random string
    
    for (let i = 0; i < length; i++) {
        result += characters.charAt(Math.floor(Math.random() * characters.length));
    }
    
    return `${result}.${extension}`;
}

// Function to manipulate DOM text
function changeElementText(elementId, newText) {
    const element = document.getElementById(elementId);
    if (element) {
        const oldText = element.textContent;
        element.textContent = newText;
        console.log(`Changed text from "${oldText}" to "${newText}"`);
        return { oldText, newText };
    } else {
        console.error(`Element with ID "${elementId}" not found`);
        return null;
    }
}

// Function to save text to file with random name
function saveToFileWithRandomName(content, extension = 'txt') {
    const randomFileName = generateRandomFileName(extension);
    
    // Create a Blob with the content
    const blob = new Blob([content], { type: 'text/plain' });
    
    // Create a download link
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = randomFileName;
    
    // Trigger the download
    document.body.appendChild(a);
    a.click();
    
    // Clean up
    setTimeout(() => {
        document.body.removeChild(a);
        window.URL.revokeObjectURL(url);
    }, 100);
    
    console.log(`File saved as: ${randomFileName}`);
    return randomFileName;
}

// Alternative function for Node.js environment (server-side)
function saveToFileWithRandomNameNode(content, extension = 'txt') {
    const fs = require('fs');
    const path = require('path');
    
    const randomFileName = generateRandomFileName(extension);
    const filePath = path.join(__dirname, randomFileName);
    
    fs.writeFileSync(filePath, content, 'utf8');
    console.log(`File saved as: ${randomFileName} at ${filePath}`);
    
    return randomFileName;
}

// Example usage:
// For browser environment
function runDOMManipulation() {
    // Example: Change text of an element with ID 'myElement'
    const result = changeElementText('myElement', 'This text was changed by JavaScript!');
    
    if (result) {
        // Save the change information to a file
        const fileInfo = {
            oldText: result.oldText,
            newText: result.newText,
            timestamp: new Date().toISOString(),
            fileName: generateRandomFileName('txt')
        };
        
        const fileContent = `DOM Manipulation Log\n` +
                           `-------------------\n` +
                           `Old text: ${fileInfo.oldText}\n` +
                           `New text: ${fileInfo.newText}\n` +
                           `Timestamp: ${fileInfo.timestamp}\n`;
        
        try {
            // Check if running in browser or Node.js
            if (typeof window !== 'undefined') {
                // Browser environment
                saveToFileWithRandomName(fileContent);
            } else {
                // Node.js environment
                saveToFileWithRandomNameNode(fileContent);
            }
        } catch (error) {
            console.error('Error saving file:', error);
        }
    }
}

// Export functions for use in different environments
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        generateRandomFileName,
        changeElementText,
        saveToFileWithRandomName,
        saveToFileWithRandomNameNode,
        runDOMManipulation
    };
}

// If running as a standalone script in browser, execute
if (typeof window !== 'undefined' && document.readyState !== 'loading') {
    // Wait a bit to ensure DOM is ready
    window.addEventListener('load', runDOMManipulation);
} else if (document && document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', runDOMManipulation);
}