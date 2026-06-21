require 'rspec'
require_relative 'spec_helper'

RSpec.describe 'Blog 30: Chrome DevTools Protocol (CDP)' do
  
  it 'simulates offline network conditions dynamically' do
    # 1. Enable the Network domain in the DevTools Protocol
    puts "Enabling Chrome DevTools Network Domain..."
    @driver.execute_cdp('Network.enable')

    # 2. Emulate an Offline State!
    # We pass the exact JSON parameters that the Chrome API expects
    puts "Simulating OFFLINE network conditions..."
    @driver.execute_cdp('Network.emulateNetworkConditions', {
      offline: true,
      latency: 0,
      downloadThroughput: 0,
      uploadThroughput: 0
    })

    # 3. Attempt to navigate to our website
    begin
      @driver.navigate.to 'https://practice.mycodeyatra.com/'
    rescue StandardError => e
      puts "=> Expected Error Caught! The browser has no internet connection."
      puts "=> Error Message: #{e.message}"
    end

    # 4. Restore the Network
    puts "Restoring ONLINE network conditions..."
    @driver.execute_cdp('Network.emulateNetworkConditions', {
      offline: false,
      latency: 0,
      downloadThroughput: -1,
      uploadThroughput: -1
    })

    @driver.navigate.to 'https://practice.mycodeyatra.com/'
    puts "Successfully navigated to the site after restoring the network!"
    expect(@driver.title).to include('MyCodeYatra')
  end

end
