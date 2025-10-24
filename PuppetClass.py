import random
import string


class Puppet:
    """
    A class to manage network configuration using Puppet-like methods.
    """

    def __init__(self):
        """
        Initialize the Puppet class with default network settings.
        """
        self.network_config = {
            'interface': '',
            'ip_address': '',
            'netmask': '',
            'gateway': '',
            'dns_servers': []
        }

    def set_interface(self, interface):
        """
        Set the network interface.

        Args:
            interface (str): The network interface name (e.g., eth0, wlan0)
        """
        self.network_config['interface'] = interface
        print(f"Interface set to: {interface}")

    def set_ip_address(self, ip_address, netmask):
        """
        Set the IP address and netmask.

        Args:
            ip_address (str): The IP address (e.g., 192.168.1.10)
            netmask (str): The netmask (e.g., 255.255.255.0)
        """
        self.network_config['ip_address'] = ip_address
        self.network_config['netmask'] = netmask
        print(f"IP address set to: {ip_address} with netmask: {netmask}")

    def set_gateway(self, gateway):
        """
        Set the gateway address.

        Args:
            gateway (str): The gateway IP address (e.g., 192.168.1.1)
        """
        self.network_config['gateway'] = gateway
        print(f"Gateway set to: {gateway}")

    def add_dns_server(self, dns_server):
        """
        Add a DNS server to the configuration.

        Args:
            dns_server (str): The DNS server IP address (e.g., 8.8.8.8)
        """
        if dns_server not in self.network_config['dns_servers']:
            self.network_config['dns_servers'].append(dns_server)
            print(f"DNS server added: {dns_server}")
        else:
            print(f"DNS server already exists: {dns_server}")

    def remove_dns_server(self, dns_server):
        """
        Remove a DNS server from the configuration.

        Args:
            dns_server (str): The DNS server IP address to remove
        """
        if dns_server in self.network_config['dns_servers']:
            self.network_config['dns_servers'].remove(dns_server)
            print(f"DNS server removed: {dns_server}")
        else:
            print(f"DNS server not found: {dns_server}")

    def apply_network_config(self):
        """
        Apply the network configuration (simulate the application).
        """
        print("Applying network configuration:")
        for key, value in self.network_config.items():
            print(f"  {key}: {value}")
        print("Network configuration applied successfully!")


# Example usage
if __name__ == "__main__":
    puppet = Puppet()
    puppet.set_interface("eth0")
    puppet.set_ip_address("192.168.1.10", "255.255.255.0")
    puppet.set_gateway("192.168.1.1")
    puppet.add_dns_server("8.8.8.8")
    puppet.add_dns_server("8.8.4.4")
    puppet.apply_network_config()