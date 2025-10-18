# A Puppet class to handle network configuration
class network_config (
  String $interface = 'eth0',
  String $ipaddress = '192.168.1.10',
  String $netmask = '255.255.255.0',
  String $gateway = '192.168.1.1',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4'],
  String $domain = 'example.com'
) {
  
  # Install network utilities if needed
  package { 'net-tools':
    ensure => installed,
  }

  # Configure the network interface using the network provider
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('network_config/network_interface.erb'),
    require => Package['net-tools'],
    notify  => Service['networking'],
  }

  # Manage the resolv.conf file for DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => generate_template('network_config/resolv.conf.erb', {
      servers => $dns_servers,
      domain  => $domain,
    }),
    require => Package['net-tools'],
  }

  # Ensure the networking service is enabled and running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => [
      Package['net-tools'],
      File["/etc/network/interfaces.d/${interface}"],
    ],
  }

  # Alternative approach using the interface resource type (if supported by provider)
  # This would be used with external modules like puppetlabs-network
  if defined(Resource['network::interface']) {
    network::interface { $interface:
      ipaddress => $ipaddress,
      netmask   => $netmask,
      gateway   => $gateway,
      dns       => $dns_servers,
    }
  }
}

# Define to configure additional network interfaces
define network::additional_interface (
  String $ipaddress,
  String $netmask,
  Optional[String] $gateway = undef,
  String $method = 'static'
) {
  $interface_name = $name

  file { "/etc/network/interfaces.d/${interface_name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('network_config/additional_interface.erb'),
    notify  => Service['networking'],
  }
}