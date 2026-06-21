require 'rspec'
require 'selenium-webdriver'
require 'dotenv/load' # This automatically loads the .env file!

RSpec.describe 'Blog 26: Environment Variables' do
  
  it 'securely logs in using hidden credentials' do
    # Instead of hardcoding 'https://practice.mycodeyatra.com', we pull from ENV!
    base_url = ENV['BASE_URL'] || 'https://practice.mycodeyatra.com'
    
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    driver = Selenium::WebDriver.for :chrome, options: options

    # Navigate using the environment variable!
    puts "Navigating to: #{base_url}/#/login"
    driver.navigate.to "#{base_url}/#/login"
    
    # Securely enter credentials
    username = ENV['TEST_USER'] || 'admin'
    password = ENV['TEST_PASS'] || 'password123'
    
    puts "Attempting login for user: #{username}"
    driver.find_element(id: 'username').send_keys(username)
    driver.find_element(id: 'password').send_keys(password)
    driver.find_element(xpath: "//button[@type='submit']").click

    sleep 1
    # If the login succeeds, the URL changes
    expect(driver.current_url).not_to include('login')
    puts "Login successful without hardcoding secrets!"

    driver.quit
  end

end
