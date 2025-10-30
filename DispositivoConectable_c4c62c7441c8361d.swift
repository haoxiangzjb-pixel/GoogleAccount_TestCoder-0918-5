import Foundation

/// Protocolo que define las capacidades básicas de un dispositivo conectable
protocol ConnectableDevice {
    /// Nombre del dispositivo
    var name: String { get }
    
    /// Estado de conexión del dispositivo
    var isConnected: Bool { get }
    
    /// Intenta conectar al dispositivo
    /// - Returns: `true` si la conexión fue exitosa, `false` en caso contrario
    func connect() -> Bool
    
    /// Desconecta el dispositivo
    /// - Returns: `true` si la desconexión fue exitosa, `false` en caso contrario
    func disconnect() -> Bool
    
    /// Verifica si el dispositivo está disponible
    /// - Returns: `true` si el dispositivo está disponible, `false` en caso contrario
    func isAvailable() -> Bool
}

// Ejemplo de implementación
class SampleDevice: ConnectableDevice {
    let name: String
    var isConnected: Bool = false
    
    init(name: String) {
        self.name = name
    }
    
    func connect() -> Bool {
        // Lógica de conexión simulada
        print("Conectando al dispositivo \(name)...")
        isConnected = true
        return true
    }
    
    func disconnect() -> Bool {
        // Lógica de desconexión simulada
        print("Desconectando del dispositivo \(name)...")
        isConnected = false
        return true
    }
    
    func isAvailable() -> Bool {
        // Lógica de verificación de disponibilidad simulada
        return !isConnected  // En este ejemplo, está disponible si no está conectado
    }
}