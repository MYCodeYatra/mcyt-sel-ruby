require 'selenium-webdriver'
require 'rspec'

RSpec.describe 'Blog 4: Advanced XPath Axes' do
  it 'locates dynamic elements using XPath axes and functions' do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    driver = Selenium::WebDriver.for :chrome, options: options

    # Navigate to the Login Page
    driver.navigate.to 'https://practice.mycodeyatra.com/#/login'
    sleep 2 # Simple wait for DOM rendering

    # 1. XPath contains() function
    # Useful when class names are dynamic or very long: e.g., <div class="form-control-dynamic-123">
    username_field = driver.find_element(xpath: "//input[contains(@id, 'user')]")
    username_field.send_keys('admin')
    puts "Located username via XPath contains()"

    # 2. XPath starts-with() function
    # Useful for finding elements where the suffix changes every page load
    password_field = driver.find_element(xpath: "//input[starts-with(@type, 'pass')]")
    password_field.send_keys('admin123')
    puts "Located password via XPath starts-with()"

    # 3. XPath Axes: ancestor and descendant
    # We find the form container, then search for the submit button inside it
    login_btn = driver.find_element(xpath: "//form[ancestor::div]//button[@type='submit']")
    login_btn.click
    puts "Located login button via XPath Ancestor relationship"

    # Assertion
    expect(driver.title).to include('MyCodeYatra')

    driver.quit
  end
end
