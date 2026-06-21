require 'rspec'
require_relative 'spec_helper'

# We can apply tags to an entire 'describe' block!
RSpec.describe 'Blog 18: RSpec Tags', type: :ui do
  
  # This test is tagged as a 'smoke' test
  it 'performs a critical application smoke test', smoke: true do
    @driver.navigate.to 'https://practice.mycodeyatra.com/'
    expect(@driver.title).to include('MyCodeYatra')
    puts "Executed Smoke Test!"
  end

  # This test is tagged as a 'regression' test
  it 'performs a deep functional regression test', regression: true do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/form'
    expect(@driver.current_url).to include('form')
    puts "Executed Regression Test!"
  end

  # This test has multiple tags!
  it 'validates the login flow', smoke: true, login: true do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/login'
    expect(@driver.current_url).to include('login')
    puts "Executed Login Smoke Test!"
  end

end
