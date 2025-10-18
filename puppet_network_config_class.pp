# Puppet class for network configuration
class puppet_network_config (
  String $interface = 'eth0',
  String $ip_address = '192.168.1.100',
  String $netmask = '255.255.255.0',
  String $gateway = '192.168.1.1',
  Array[String] $dns_servers = ['8.8.8.8', '8.8.4.4']
) {
  
  # Configure network interface
  file { "/etc/network/interfaces.d/${interface}":
    ensure  => file,
    content => template('puppet_network_config/interface.erb'),
    require => Package['network-manager'],
    notify  => Service['networking'],
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  # Ensure networking service is running
  service { 'networking':
    ensure  => running,
    enable  => true,
    require => Package['network-manager'],
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet_network_config/resolv.conf.epp', {
      'dns_servers' => $dns_servers,
    }),
    require => Package['network-manager'],
  }

  # Example of configuring a specific network interface (for Debian/Ubuntu systems)
  exec { "configure_interface_${interface}":
    command => "/sbin/ifconfig ${interface} ${ip_address} netmask ${netmask}",
    onlyif  => "/bin/expr '${ip_address}' : '[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$'",
    require => File["/etc/network/interfaces.d/${interface}"],
  }

  # Configure default gateway
  exec { 'set_default_gateway':
    command => "/sbin/ip route add default via ${gateway}",
    onlyif  => "/bin/expr '${gateway}' : '[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*$'",
    require => Exec["configure_interface_${interface}"],
  }
}

# Alternative implementation for systemd-networkd (modern Linux systems)
define network::interface(
  String $name,
  String $address,
  String $gateway = undef,
  String $dns = undef,
) {
  file { "/etc/systemd/network/10-${name}.network":
    ensure  => file,
    content => epp('puppet_network_config/systemd_interface.epp', {
      'name'      => $name,
      'address'   => $address,
      'gateway'   => $gateway,
      'dns'       => $dns,
    }),
    require => Package['systemd'],
    notify  => Service['systemd-networkd'],
  }
}