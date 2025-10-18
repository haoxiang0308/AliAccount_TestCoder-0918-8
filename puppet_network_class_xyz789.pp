# Puppet class for network configuration
class network::puppet (
  String $interface = 'eth0',
  String $ipaddress = '10.0.0.10',
  String $netmask = '255.255.255.0',
  String $gateway = '10.0.0.1',
  Array[String] $nameservers = ['8.8.8.8', '1.1.1.1'],
  String $network = '10.0.0.0',
  Optional[String] $broadcast = undef
) {

  # Ensure network configuration package is installed
  package { 'network-manager':
    ensure => installed,
  }

  # Create the main network interface configuration file
  file { "/etc/sysconfig/network-scripts/ifcfg-${interface}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => template('network/puppet/ifcfg.erb'),
    require => Package['network-manager'],
    notify  => Exec['restart_network'],
  }

  # Configure DNS settings
  file { '/etc/resolv.conf':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('network/puppet/resolv.conf.epp', {
      'nameservers' => $nameservers,
    }),
    require => Package['network-manager'],
  }

  # Create network restart command execution resource
  exec { 'restart_network':
    command     => "/sbin/ifdown ${interface} && /sbin/ifup ${interface}",
    refreshonly => true,
    require     => Package['network-manager'],
  }

  # Configure static route if gateway is specified
  if $gateway != '' {
    file { "/etc/sysconfig/network-scripts/route-${interface}":
      ensure  => file,
      owner   => 'root',
      group   => 'root',
      mode    => '0644',
      content => "${network}/${netmask} via ${gateway} dev ${interface}\n",
      require => File["/etc/sysconfig/network-scripts/ifcfg-${interface}"],
      notify  => Exec['restart_network'],
    }
  }

  # Manage the main network file
  file { '/etc/sysconfig/network':
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => "NETWORKING=yes\nHOSTNAME=localhost.localdomain\n",
    require => Package['network-manager'],
  }
}

# Define for managing additional interfaces
define network::puppet::interface(
  String $ipaddress,
  String $netmask,
  Optional[String] $gateway = undef,
  Enum['static', 'dhcp'] $bootproto = 'static',
  Boolean $onboot = true
) {
  $interface_name = $name

  file { "/etc/sysconfig/network-scripts/ifcfg-${interface_name}":
    ensure  => file,
    owner   => 'root',
    group   => 'root',
    mode    => '0644',
    content => epp('network/puppet/ifcfg_interface.epp', {
      'interface' => $interface_name,
      'ipaddress' => $ipaddress,
      'netmask'   => $netmask,
      'gateway'   => $gateway,
      'bootproto' => $bootproto,
      'onboot'    => $onboot,
    }),
    notify => Exec['restart_network'],
  }
}