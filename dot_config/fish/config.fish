set -g fish_primary_device_attribute_query_timeout 0
# Commands to run in interactive sessions can go here
status is-interactive || exit

# function mcd
#     mkdir $argv && cd $argv
# end

# Added by OrbStack: command-line tools and integration
# This won't be added again if you remove it.
source ~/.orbstack/shell/init2.fish 2>/dev/null || :
