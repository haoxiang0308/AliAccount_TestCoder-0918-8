# A Puppet class to manage network configuration
class Puppet {
  # Parameters for network configuration
  $network_interface = 'eth0'
  $ip_address = '192.168.1.100'
  $netmask = '255.255.255.0'
  $gateway = '192.168.1.1'
  $dns_servers = ['8.8.8.8', '8.8.4.4']

  # Manage network interface configuration
  file { "/etc/network/interfaces.d/${network_interface}":
    ensure  => file,
    content => template('puppet/network_interface.erb'),
    require => Package['network-manager'],
    notify  => Exec['restart-network'],
  }

  # Manage DNS configuration
  file { '/etc/resolv.conf':
    ensure  => file,
    content => epp('puppet/resolv.conf.epp',
      { 
        'dns_servers' => $dns_servers,
      }
    ),
    mode    => '0644',
  }

  # Install required network packages
  package { 'network-manager':
    ensure => installed,
  }

  # Restart network service when configuration changes
  exec { 'restart-network':
    command     => '/bin/systemctl restart networking',
    refreshonly => true,
  }
}