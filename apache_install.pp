# Puppet manifest to install Apache web server

class apache_install {
  package { 'apache2':
    ensure => installed,
    name   => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      'Suse'   => 'apache2',
      default  => 'apache2',
    },
  }

  service { 'apache2':
    ensure  => running,
    enable  => true,
    name    => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      'Suse'   => 'apache2',
      default  => 'apache2',
    },
    require => Package['apache2'],
  }

  # Basic firewall rule to allow HTTP traffic (optional)
  # This assumes the presence of firewall module
  # firewall { '100 allow http':
  #   port   => '80',
  #   proto  => 'tcp',
  #   action => 'accept',
  # }
}

# Apply the class
include apache_install