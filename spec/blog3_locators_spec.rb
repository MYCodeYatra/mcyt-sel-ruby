require 'selenium-webdriver'
require 'rspec'

RSpec.describe 'Blog 3: Mastering Locators' do
  it 'locates elements using various strategies and performs a login' do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    driver = Selenium::WebDriver.for :chrome, options: options

    # 1. Navigate to the Login Page
    driver.navigate.to 'https://practice.mycodeyatra.com/#/login'

    # Allow a brief moment for the page to render
    sleep 2 

    # 2. Locate by ID
    username_field = driver.find_element(id: 'username')
    username_field.send_keys('testuser')
    puts "Successfully found username field via ID"

    # 3. Locate by Name
    password_field = driver.find_element(name: 'password')
    password_field.send_keys('testpass123')
    puts "Successfully found password field via Name"

    # 4. Locate by CSS Selector
    # Let's clear the username using a CSS selector just to demonstrate it
    css_username = driver.find_element(css: 'input#username')
    css_username.clear
    css_username.send_keys('admin')
    puts "Successfully cleared and re-entered username via CSS Selector"

    # 5. Locate by XPath
    login_button = driver.find_element(xpath: "//button[@type='submit']")
    login_button.click
    puts "Successfully clicked the login button via XPath"

    # Quick assertion that we interacted with the elements
    expect(driver.title).to include('MyCodeYatra')

    driver.quit
  end
end
