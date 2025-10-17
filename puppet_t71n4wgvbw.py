import random
import string

class Puppet:
    """
    Класс для настройки сети с помощью Puppet
    """
    
    def __init__(self, hostname=None):
        self.hostname = hostname or self._generate_random_hostname()
        self.network_config = {}
        
    def _generate_random_hostname(self):
        """Генерирует случайное имя хоста"""
        letters = string.ascii_lowercase
        return 'host-' + ''.join(random.choice(letters) for i in range(8))
    
    def setup_network_interface(self, interface_name, ip_address, netmask=None, gateway=None):
        """Настройка сетевого интерфейса"""
        interface_config = {
            'ip': ip_address,
            'netmask': netmask,
            'gateway': gateway
        }
        self.network_config[interface_name] = interface_config
        print(f"Настроен интерфейс {interface_name} с IP {ip_address}")
        
    def setup_dns(self, dns_servers):
        """Настройка DNS серверов"""
        self.dns_servers = dns_servers
        print(f"Настроены DNS серверы: {dns_servers}")
        
    def setup_hostname(self, hostname):
        """Настройка имени хоста"""
        self.hostname = hostname
        print(f"Установлено имя хоста: {hostname}")
        
    def apply_network_config(self):
        """Применение сетевой конфигурации"""
        print(f"Применение конфигурации для хоста {self.hostname}")
        for interface, config in self.network_config.items():
            print(f"  Интерфейс {interface}: IP={config['ip']}, Маска={config['netmask']}, Шлюз={config['gateway']}")
        if hasattr(self, 'dns_servers'):
            print(f"  DNS серверы: {self.dns_servers}")


# Пример использования класса
if __name__ == "__main__":
    # Создание экземпляра класса Puppet
    puppet = Puppet()
    
    # Настройка сетевых интерфейсов
    puppet.setup_network_interface('eth0', '192.168.1.100', '255.255.255.0', '192.168.1.1')
    puppet.setup_network_interface('eth1', '10.0.0.50', '255.255.0.0')
    
    # Настройка DNS
    puppet.setup_dns(['8.8.8.8', '8.8.4.4'])
    
    # Применение конфигурации
    puppet.apply_network_config()