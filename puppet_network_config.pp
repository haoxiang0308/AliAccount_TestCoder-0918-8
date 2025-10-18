# Puppet class for network configuration
class network_config (
  String $interface = 'eth0',
  Optional[String] $ip_address = undef,
  Optional[String] $netmask = undef,
  Optional[String] $gateway = undef,
  Optional[Array[String]] $dns_servers = [],
  Optional[String] $domain = undef,
) {
  # Configure network interface if IP is provided
  if $ip_address {
    file { "/etc/network/interfaces.d/${interface}":
      ensure  => file,
      content => template('network_config/interface.erb'),
      require => Package['network-manager'],
      notify  => Exec['restart-networking'],
    }
  }

  # Configure DNS settings
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      content => epp('network_config/resolv.conf.epp',
        { 'dns_servers' => $dns_servers, 'domain' => $domain }
      ),
      mode    => '0644',
    }
  }

  # Set default gateway if provided
  if $gateway {
    exec { 'set-gateway':
      command => "/sbin/ip route add default via ${gateway}",
      onlyif  => "/sbin/ip route | grep -q 'default'", 
    }
  }

  # Package needed for network management
  package { 'network-manager':
    ensure => installed,
  }

  # Command to restart networking
  exec { 'restart-networking':
    command     => '/bin/systemctl restart networking',
    refreshonly => true,
  }
}