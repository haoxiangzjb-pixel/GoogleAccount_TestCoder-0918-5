#!/usr/bin/env python3
"""
Класс Puppet для настройки сети.
Предоставляет методы для конфигурирования сетевых интерфейсов, IP-адресов, DNS и маршрутов.
"""

import subprocess
import re
from typing import List, Optional, Dict, Any


class Puppet:
    """
    Класс для управления сетевыми настройками системы.
    
    Поддерживает:
    - Настройку IP-адреса и маски подсети
    - Настройку шлюза по умолчанию
    - Настройку DNS-серверов
    - Включение/выключение сетевого интерфейса
    - Применение настроек в реальном режиме или в режиме dry-run
    """

    def __init__(self, interface: str = "eth0", dry_run: bool = True):
        """
        Инициализация класса Puppet.
        
        Args:
            interface: Имя сетевого интерфейса (по умолчанию 'eth0')
            dry_run: Если True, команды не выполняются, а только выводятся
        """
        self.interface = interface
        self.dry_run = dry_run
        self.ip_address: Optional[str] = None
        self.netmask: Optional[str] = None
        self.gateway: Optional[str] = None
        self.dns_servers: List[str] = []
        self.commands_executed: List[str] = []

    def set_ip(self, ip_address: str, netmask: str = "255.255.255.0") -> 'Puppet':
        """
        Установить IP-адрес и маску подсети.
        
        Args:
            ip_address: IP-адрес (например, '192.168.1.100')
            netmask: Маска подсети (по умолчанию '255.255.255.0')
            
        Returns:
            self для цепочки вызовов
        """
        if not self._validate_ip(ip_address):
            raise ValueError(f"Некорректный IP-адрес: {ip_address}")
        if not self._validate_ip(netmask):
            raise ValueError(f"Некорректная маска подсети: {netmask}")
            
        self.ip_address = ip_address
        self.netmask = netmask
        return self

    def set_gateway(self, gateway: str) -> 'Puppet':
        """
        Установить шлюз по умолчанию.
        
        Args:
            gateway: IP-адрес шлюза
            
        Returns:
            self для цепочки вызовов
        """
        if not self._validate_ip(gateway):
            raise ValueError(f"Некорректный адрес шлюза: {gateway}")
            
        self.gateway = gateway
        return self

    def set_dns(self, dns_servers: List[str]) -> 'Puppet':
        """
        Установить DNS-серверы.
        
        Args:
            dns_servers: Список IP-адресов DNS-серверов
            
        Returns:
            self для цепочки вызовов
        """
        for dns in dns_servers:
            if not self._validate_ip(dns):
                raise ValueError(f"Некорректный адрес DNS-сервера: {dns}")
                
        self.dns_servers = dns_servers
        return self

    def enable_interface(self) -> 'Puppet':
        """
        Включить сетевой интерфейс.
        
        Returns:
            self для цепочки вызовов
        """
        command = f"ip link set {self.interface} up"
        self._execute_command(command)
        return self

    def disable_interface(self) -> 'Puppet':
        """
        Выключить сетевой интерфейс.
        
        Returns:
            self для цепочки вызовов
        """
        command = f"ip link set {self.interface} down"
        self._execute_command(command)
        return self

    def apply(self) -> Dict[str, Any]:
        """
        Применить все настроенные параметры.
        
        Returns:
            Словарь с результатами применения настроек
        """
        result = {
            "success": True,
            "commands_executed": [],
            "errors": []
        }

        # Настройка IP-адреса
        if self.ip_address and self.netmask:
            command = f"ip addr add {self.ip_address}/{self._netmask_to_cidr(self.netmask)} dev {self.interface}"
            success = self._execute_command(command)
            if success:
                result["commands_executed"].append(command)
            else:
                result["errors"].append(f"Failed to execute: {command}")
                result["success"] = False

        # Настройка шлюза
        if self.gateway:
            command = f"ip route add default via {self.gateway} dev {self.interface}"
            success = self._execute_command(command)
            if success:
                result["commands_executed"].append(command)
            else:
                result["errors"].append(f"Failed to execute: {command}")
                result["success"] = False

        # Настройка DNS
        if self.dns_servers:
            command = self._generate_dns_command()
            success = self._execute_command(command, shell=True)
            if success:
                result["commands_executed"].append(command)
            else:
                result["errors"].append(f"Failed to execute: {command}")
                result["success"] = False

        return result

    def reset_interface(self) -> 'Puppet':
        """
        Сбросить все настройки интерфейса.
        
        Returns:
            self для цепочки вызовов
        """
        command = f"ip addr flush dev {self.interface}"
        self._execute_command(command)
        self.ip_address = None
        self.netmask = None
        self.gateway = None
        self.dns_servers = []
        return self

    def get_interface_info(self) -> Dict[str, Any]:
        """
        Получить информацию о текущей конфигурации интерфейса.
        
        Returns:
            Словарь с информацией об интерфейсе
        """
        info = {
            "interface": self.interface,
            "ip_address": self.ip_address,
            "netmask": self.netmask,
            "gateway": self.gateway,
            "dns_servers": self.dns_servers,
            "dry_run": self.dry_run
        }
        return info

    def _validate_ip(self, ip: str) -> bool:
        """
        Проверить корректность IP-адреса.
        
        Args:
            ip: IP-адрес для проверки
            
        Returns:
            True если IP-адрес корректен
        """
        pattern = r'^(\d{1,3}\.){3}\d{1,3}$'
        if not re.match(pattern, ip):
            return False
        
        octets = ip.split('.')
        for octet in octets:
            if not 0 <= int(octet) <= 255:
                return False
        return True

    def _netmask_to_cidr(self, netmask: str) -> int:
        """
        Преобразовать маску подсети в формат CIDR.
        
        Args:
            netmask: Маска подсети (например, '255.255.255.0')
            
        Returns:
            Число бит в маске (например, 24)
        """
        binary_octets = [bin(int(octet)).count('1') for octet in netmask.split('.')]
        return sum(binary_octets)

    def _generate_dns_command(self) -> str:
        """
        Сгенерировать команду для настройки DNS.
        
        Returns:
            Команда для настройки DNS-серверов
        """
        dns_content = "\n".join([f"nameserver {dns}" for dns in self.dns_servers])
        return f"echo '{dns_content}' > /etc/resolv.conf"

    def _execute_command(self, command: str, shell: bool = False) -> bool:
        """
        Выполнить системную команду.
        
        Args:
            command: Команда для выполнения
            shell: Выполнять ли команду через оболочку
            
        Returns:
            True если команда выполнена успешно
        """
        self.commands_executed.append(command)
        
        if self.dry_run:
            print(f"[DRY RUN] Would execute: {command}")
            return True
        
        try:
            if shell:
                subprocess.run(command, shell=True, check=True)
            else:
                subprocess.run(command.split(), check=True)
            return True
        except subprocess.CalledProcessError as e:
            print(f"Error executing command '{command}': {e}")
            return False
        except Exception as e:
            print(f"Unexpected error executing command '{command}': {e}")
            return False


if __name__ == "__main__":
    # Пример использования класса Puppet
    print("=== Пример использования класса Puppet ===\n")
    
    # Создание экземпляра в режиме dry-run
    puppet = Puppet(interface="eth0", dry_run=True)
    
    # Настройка сети с использованием цепочки вызовов
    puppet.set_ip("192.168.1.100", "255.255.255.0") \
          .set_gateway("192.168.1.1") \
          .set_dns(["8.8.8.8", "8.8.4.4"]) \
          .enable_interface()
    
    # Получение информации о конфигурации
    info = puppet.get_interface_info()
    print(f"Конфигурация интерфейса: {info}\n")
    
    # Применение настроек
    result = puppet.apply()
    print(f"\nРезультат применения настроек: {result}")
    
    print("\n=== Конец примера ===")
