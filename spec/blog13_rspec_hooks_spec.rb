require 'selenium-webdriver'
require 'rspec'

RSpec.describe 'Blog 13: RSpec Hooks for Lifecycle Management' do
  
  # The before(:each) hook runs automatically BEFORE every single 'it' block
  before(:each) do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    
    # We assign the driver to an Instance Variable (@driver) so the 'it' blocks can access it
    @driver = Selenium::WebDriver.for :chrome, options: options
    @driver.manage.timeouts.implicit_wait = 5
    puts "=> before(:each) hook executed: Browser started."
  end

  # The after(:each) hook runs automatically AFTER every single 'it' block (even if the test fails!)
  after(:each) do
    if @driver
      @driver.quit
      puts "=> after(:each) hook executed: Browser terminated."
    end
  end

  it 'verifies the Sandbox Homepage title' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/'
    expect(@driver.title).to include('MyCodeYatra')
    puts "Test 1 Passed: Homepage Title verified."
  end

  it 'verifies the Login Page URL' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/login'
    expect(@driver.current_url).to include('login')
    puts "Test 2 Passed: Login URL verified."
  end
end
