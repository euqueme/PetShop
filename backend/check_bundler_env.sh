#!/bin/bash
cd /mnt/c/Users/euque/Documents/Projects/PetShop/backend || exit 1
pwd
echo "=== Ruby/Bundle Info ==="
command -v ruby
ruby --version
command -v bundle
bundle --version

echo "=== Bundle Check ==="
bundle check 2>&1 || echo "Bundle check failed"

echo "=== Rails Direct Execution ==="
bundle exec ruby -e 'puts "Ruby OK"'
bundle exec ruby -e 'require "rails"; puts "Rails #{Rails.version} loaded"'
bundle exec ruby -e 'puts Gem.bin_path("rails","rails")'

echo "=== Rails Binstub Check ==="
if [ -f bin/rails ]; then
    echo "bin/rails exists"
    head -5 bin/rails
else
    echo "bin/rails missing"
fi

echo "=== Rails Server Test ==="
echo "Running: bundle exec ruby /home/euqueme/.bundle/petshop/ruby/3.3.0/gems/railties-7.0.10/exe/rails s -p 3000 --trace"
timeout 10s bundle exec ruby /home/euqueme/.bundle/petshop/ruby/3.3.0/gems/railties-7.0.10/exe/rails s -p 3000 --trace 2>&1
echo "Exit code: $?"
