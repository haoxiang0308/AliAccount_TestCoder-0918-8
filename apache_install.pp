# Puppet manifest to install Apache web server

class apache_install {
  # Install Apache package
  package { 'apache2':
    ensure => installed,
    name   => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
  }

  # Ensure Apache service is running and enabled
  service { 'apache2':
    ensure  => running,
    enable  => true,
    name    => $facts['os']['family'] ? {
      'RedHat' => 'httpd',
      'Debian' => 'apache2',
      default  => 'apache2',
    },
    require => Package['apache2'],
  }

  # Create a basic index.html file
  file { '/var/www/html/index.html':
    ensure  => file,
    content => "<html>
<head>
  <title>Welcome to Apache</title>
</head>
<body>
  <h1>Apache is running!</h1>
  <p>This page confirms that Apache has been successfully installed and configured by Puppet.</p>
</body>
</html>",
    require => [
      Package['apache2'],
      Service['apache2'],
    ],
  }
}

# Apply the class
include apache_install