# We ONLY need to require 'rspec' and our new 'spec_helper'
require 'rspec'
require_relative 'spec_helper'

RSpec.describe 'Blog 14: Global Configuration with spec_helper' do
  
  # Look ma, no hooks! 
  # @driver magically exists because it was injected by spec_helper.rb
  it 'navigates to the Sandbox effortlessly' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/'
    expect(@driver.title).to include('MyCodeYatra')
    puts "Test 1 Passed: The global @driver works!"
  end

  it 'navigates to the Login Page effortlessly' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/login'
    expect(@driver.current_url).to include('login')
    puts "Test 2 Passed: The global @driver works again!"
  end

end
