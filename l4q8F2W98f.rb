# Chef Recipe to Configure Firewall Rules
#
# This recipe configures basic firewall rules using the firewall resource

# Allow SSH connections
firewall_rule 'ssh' do
  port     22
  protocol :tcp
  direction :in
  action   :allow
end

# Allow HTTP connections
firewall_rule 'http' do
  port     80
  protocol :tcp
  direction :in
  action   :allow
end

# Allow HTTPS connections
firewall_rule 'https' do
  port     443
  protocol :tcp
  direction :in
  action   :allow
end

# Allow specific internal network access
firewall_rule 'internal_network' do
  source   '192.168.1.0/24'
  protocol :tcp
  direction :in
  action   :allow
end

# Optionally, enable the default firewall policy (uncomment if needed)
# firewall 'default' do
#   action [:enable, :reload]
# end