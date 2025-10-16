import random
import string
from typing import Optional, Dict, Any


class Puppet:
    """
    A class for network configuration management.
    """
    
    def __init__(self, hostname: str = "localhost"):
        """
        Initialize the Puppet network configuration object.
        
        Args:
            hostname: The hostname for the network configuration
        """
        self.hostname = hostname
        self.interfaces = {}
        self.dns_servers = []
        self.gateway = None
        
    def add_interface(self, name: str, ip_address: str, netmask: str, 
                     dhcp: bool = False, gateway: Optional[str] = None) -> None:
        """
        Add a network interface configuration.
        
        Args:
            name: Interface name (e.g., eth0, wlan0)
            ip_address: IP address for the interface
            netmask: Network mask
            dhcp: Whether to use DHCP
            gateway: Gateway IP address for this interface
        """
        self.interfaces[name] = {
            'ip_address': ip_address,
            'netmask': netmask,
            'dhcp': dhcp,
            'gateway': gateway
        }
        
    def remove_interface(self, name: str) -> None:
        """
        Remove a network interface configuration.
        
        Args:
            name: Interface name to remove
        """
        if name in self.interfaces:
            del self.interfaces[name]
            
    def set_dns_servers(self, servers: list) -> None:
        """
        Set DNS server addresses.
        
        Args:
            servers: List of DNS server IP addresses
        """
        self.dns_servers = servers
        
    def set_gateway(self, gateway: str) -> None:
        """
        Set the default gateway.
        
        Args:
            gateway: Gateway IP address
        """
        self.gateway = gateway
        
    def get_config(self) -> Dict[str, Any]:
        """
        Get the complete network configuration.
        
        Returns:
            Dictionary containing the network configuration
        """
        return {
            'hostname': self.hostname,
            'interfaces': self.interfaces,
            'dns_servers': self.dns_servers,
            'gateway': self.gateway
        }
        
    def apply_config(self) -> bool:
        """
        Apply the network configuration to the system.
        This is a placeholder method that would contain the actual
        implementation to configure the network on a real system.
        
        Returns:
            True if configuration was applied successfully, False otherwise
        """
        print(f"Applying network configuration for {self.hostname}")
        for name, config in self.interfaces.items():
            print(f"  Configuring interface {name}:")
            if config['dhcp']:
                print(f"    Using DHCP")
            else:
                print(f"    IP: {config['ip_address']}")
                print(f"    Netmask: {config['netmask']}")
            if config['gateway']:
                print(f"    Gateway: {config['gateway']}")
                
        if self.dns_servers:
            print(f"  DNS Servers: {', '.join(self.dns_servers)}")
            
        if self.gateway:
            print(f"  Default Gateway: {self.gateway}")
            
        # In a real implementation, this would apply the configuration
        # to the actual network interfaces
        return True


# Example usage
if __name__ == "__main__":
    # Create a Puppet instance
    puppet = Puppet(hostname="myserver.local")
    
    # Add network interfaces
    puppet.add_interface("eth0", "192.168.1.100", "255.255.255.0", gateway="192.168.1.1")
    puppet.add_interface("wlan0", "10.0.0.50", "255.255.255.0", dhcp=True)
    
    # Set DNS servers
    puppet.set_dns_servers(["8.8.8.8", "8.8.4.4"])
    
    # Set default gateway
    puppet.set_gateway("192.168.1.1")
    
    # Apply the configuration
    puppet.apply_config()