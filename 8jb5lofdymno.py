#!/usr/bin/env python3
"""
Класс Puppet для настройки сети.
Предназначен для управления сетевыми конфигурациями.
"""

import subprocess
import ipaddress
from typing import Optional, List


class Puppet:
    """
    Класс для настройки сетевых параметров системы.
    
    Атрибуты:
        interface (str): Имя сетевого интерфейса.
        ip_address (Optional[str]): IP-адрес для настройки.
        netmask (Optional[str]): Маска подсети.
        gateway (Optional[str]): Шлюз по умолчанию.
        dns_servers (List[str]): Список DNS-серверов.
    """

    def __init__(self, interface: str = "eth0"):
        """
        Инициализация экземпляра класса Puppet.
        
        Args:
            interface (str): Имя сетевого интерфейса (по умолчанию "eth0").
        """
        self.interface = interface
        self.ip_address: Optional[str] = None
        self.netmask: Optional[str] = None
        self.gateway: Optional[str] = None
        self.dns_servers: List[str] = []

    def set_ip(self, ip_address: str, netmask: str) -> "Puppet":
        """
        Установить IP-адрес и маску подсети.
        
        Args:
            ip_address (str): IP-адрес в формате CIDR или отдельный адрес.
            netmask (str): Маска подсети (например, "255.255.255.0" или префикс "24").
            
        Returns:
            Puppet: Возвращает self для цепочки вызовов.
        """
        self.ip_address = ip_address
        self.netmask = netmask
        return self

    def set_gateway(self, gateway: str) -> "Puppet":
        """
        Установить шлюз по умолчанию.
        
        Args:
            gateway (str): IP-адрес шлюза.
            
        Returns:
            Puppet: Возвращает self для цепочки вызовов.
        """
        self.gateway = gateway
        return self

    def set_dns(self, dns_servers: List[str]) -> "Puppet":
        """
        Установить DNS-серверы.
        
        Args:
            dns_servers (List[str]): Список IP-адресов DNS-серверов.
            
        Returns:
            Puppet: Возвращает self для цепочки вызовов.
        """
        self.dns_servers = dns_servers
        return self

    def validate_ip(self, ip: str) -> bool:
        """
        Проверить корректность IP-адреса.
        
        Args:
            ip (str): IP-адрес для проверки.
            
        Returns:
            bool: True если IP-адрес корректен, иначе False.
        """
        try:
            ipaddress.ip_address(ip)
            return True
        except ValueError:
            return False

    def validate_network(self, network: str) -> bool:
        """
        Проверить корректность сети в формате CIDR.
        
        Args:
            network (str): Сеть в формате CIDR (например, "192.168.1.0/24").
            
        Returns:
            bool: True если сеть корректна, иначе False.
        """
        try:
            ipaddress.ip_network(network, strict=False)
            return True
        except ValueError:
            return False

    def apply(self, dry_run: bool = False) -> dict:
        """
        Применить сетевые настройки.
        
        Args:
            dry_run (bool): Если True, только показать команды без выполнения.
            
        Returns:
            dict: Результат применения настроек с информацией о выполненных действиях.
        """
        result = {
            "success": True,
            "commands_executed": [],
            "errors": []
        }

        commands = []

        # Команда для установки IP-адреса
        if self.ip_address and self.netmask:
            # Преобразуем маску в префикс если нужно
            try:
                if '.' in self.netmask:
                    # Это маска вида 255.255.255.0
                    network = ipaddress.IPv4Network(f"0.0.0.0/{self.netmask}", strict=False)
                    prefix = network.prefixlen
                else:
                    prefix = self.netmask
                cidr = f"{self.ip_address}/{prefix}"
            except Exception as e:
                cidr = f"{self.ip_address}/{self.netmask}"
            
            cmd = f"ip addr add {cidr} dev {self.interface}"
            commands.append(cmd)

        # Команда для поднятия интерфейса
        if self.ip_address:
            cmd = f"ip link set {self.interface} up"
            commands.append(cmd)

        # Команда для установки шлюза
        if self.gateway:
            cmd = f"ip route add default via {self.gateway} dev {self.interface}"
            commands.append(cmd)

        # Команды для DNS (через resolv.conf)
        if self.dns_servers:
            for dns in self.dns_servers:
                cmd = f"echo 'nameserver {dns}' >> /etc/resolv.conf"
                commands.append(cmd)

        if dry_run:
            result["commands_executed"] = commands
            result["dry_run"] = True
            return result

        # Выполнение команд
        for cmd in commands:
            try:
                subprocess.run(
                    cmd,
                    shell=True,
                    check=True,
                    capture_output=True,
                    text=True
                )
                result["commands_executed"].append(cmd)
            except subprocess.CalledProcessError as e:
                result["success"] = False
                result["errors"].append(f"Ошибка при выполнении '{cmd}': {e.stderr}")

        return result

    def reset_interface(self) -> dict:
        """
        Сбросить настройки интерфейса (удалить все IP-адреса).
        
        Returns:
            dict: Результат операции.
        """
        result = {
            "success": True,
            "errors": []
        }

        try:
            cmd = f"ip addr flush dev {self.interface}"
            subprocess.run(
                cmd,
                shell=True,
                check=True,
                capture_output=True,
                text=True
            )
        except subprocess.CalledProcessError as e:
            result["success"] = False
            result["errors"].append(f"Ошибка при сбросе интерфейса: {e.stderr}")

        return result

    def get_interface_info(self) -> dict:
        """
        Получить информацию о текущем состоянии интерфейса.
        
        Returns:
            dict: Информация об интерфейсе.
        """
        info = {
            "interface": self.interface,
            "ip_address": self.ip_address,
            "netmask": self.netmask,
            "gateway": self.gateway,
            "dns_servers": self.dns_servers,
            "configured": bool(self.ip_address)
        }
        return info

    def __str__(self) -> str:
        """
        Строковое представление конфигурации.
        
        Returns:
            str: Строка с информацией о конфигурации.
        """
        config = f"Puppet(interface={self.interface}"
        if self.ip_address:
            config += f", ip={self.ip_address}/{self.netmask}"
        if self.gateway:
            config += f", gateway={self.gateway}"
        if self.dns_servers:
            config += f", dns={self.dns_servers}"
        config += ")"
        return config


if __name__ == "__main__":
    # Пример использования
    puppet = Puppet("eth0")
    
    # Настройка сети с использованием цепочки вызовов
    puppet.set_ip("192.168.1.100", "24") \
          .set_gateway("192.168.1.1") \
          .set_dns(["8.8.8.8", "8.8.4.4"])
    
    print(f"Конфигурация: {puppet}")
    print(f"Информация: {puppet.get_interface_info()}")
    
    # Проверка валидации
    print(f"IP валиден: {puppet.validate_ip('192.168.1.1')}")
    print(f"Сеть валидна: {puppet.validate_network('192.168.1.0/24')}")
    
    # Dry run для просмотра команд
    result = puppet.apply(dry_run=True)
    print(f"\nКоманды для выполнения (dry run):")
    for cmd in result["commands_executed"]:
        print(f"  {cmd}")
