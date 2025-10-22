# Puppet manifest to install Apache
class apache_install {
  package { 'apache2':
    ensure => installed,
  }

  service { 'apache2':
    ensure    => running,
    enable    => true,
    require   => Package['apache2'],
    subscribe => Package['apache2'],
  }

  # Open port 80 for HTTP traffic (if firewall is managed by this Puppet setup)
  # This assumes the existence of a firewall module
  # firewall { '100 allow http':
  #   port   => '80',
  #   proto  => 'tcp',
  #   action => 'accept',
  # }
}

# Apply the class
include apache_install