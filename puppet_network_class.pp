# Puppet class for network configuration
class puppet_network_config {
  # Parameters for network configuration
  $interface = $facts['networking']['primary'],
  $ip_address = undef,
  $netmask = undef,
  $gateway = undef,
  $dns_servers = [],
  $dhcp = false
) {
  
  # Set network interface configuration
  if $dhcp {
    # Configure interface for DHCP
    file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => template('puppet_network_config/dhcp_interface.erb'),
    }
  } else {
    # Configure interface with static IP
    if $ip_address and $netmask {
      file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
        ensure  => file,
        owner   => 'root',
        group   => 'root',
        mode    => '0644',
        content => template('puppet_network_config/static_interface.erb'),
      }
    }
  }

  # Configure gateway if specified
  if $gateway {
    file_line { 'network_gateway':
      ensure => present,
      path   => '/etc/sysconfig/network',
      match  => '^GATEWAY=',
      line   => "GATEWAY=${gateway}",
    }
  }

  # Configure DNS servers
  if $dns_servers {
    file { '/etc/resolv.conf':
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => epp('puppet_network_config/resolv.conf.epp'),
    }
  }

  # Ensure network service is running
  service { 'network':
    ensure  => running,
    enable  => true,
    require => [File["/etc/sysconfig/network-scripts/ifcfg-${interface}"]],
  }
}

# Define a network interface resource
define puppet_network_interface(
  String $ipaddress,
  String $netmask,
  Optional[String] $gateway = undef,
  Boolean $onboot = true,
  String $bootproto = 'static',
  String $type = 'Ethernet'
) {
  file { "/etc/sysconfig/network-scripts/ifcfg-${name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "
TYPE=${type}
BOOTPROTO=${bootproto}
NAME=${name}
DEVICE=${name}
ONBOOT=${onboot ? { true => 'yes', false => 'no' }}
IPADDR=${ipaddress}
NETMASK=${netmask}
${if $gateway { "GATEWAY=${gateway}\n" }}
",
  }
}