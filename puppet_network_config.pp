# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $::networking['interfaces'][0]
  $ipaddress = $::ipaddress
  $netmask = $::netmask
  $gateway = $::networking['default_ip6'] ? {
    'none' => $::networking['default_route'],
    default => $::networking['default_ip6'],
  }

  # Example network configuration resource
  file { '/etc/network/interfaces':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/interfaces.erb'),
    require => Package['net-tools'],
    notify  => Exec['restart-networking'],
  }

  # Package installation for network tools
  package { 'net-tools':
    ensure => installed,
  }

  # Network interface configuration
  define network_interface(
    $ipaddress,
    $netmask,
    $gateway = undef,
    $ensure = 'present'
  ) {
    # Interface configuration logic
    file { "/etc/network/interfaces.d/${name}":
      ensure  => $ensure,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => template('puppet_network_config/interface.erb'),
      notify  => Exec['restart-networking'],
    }
  }

  # Exec resource to restart networking
  exec { 'restart-networking':
    command     => '/etc/init.d/networking restart',
    refreshonly => true,
  }

  # DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('puppet_network_config/resolv.conf.erb'),
  }
}

# Example usage of the class
# class { 'puppet_network_config': }