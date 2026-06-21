require 'selenium-webdriver'
require 'rspec'

RSpec.describe 'Blog 5: Synchronization and Waits' do
  it 'demonstrates Implicit and Explicit Waits' do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    driver = Selenium::WebDriver.for :chrome, options: options

    # 1. Implicit Wait: Applied globally to the WebDriver instance
    # Tells WebDriver to poll the DOM for 10 seconds before throwing a NoSuchElementError
    driver.manage.timeouts.implicit_wait = 10

    # Navigate to a Sandbox page that loads elements slowly
    driver.navigate.to 'https://practice.mycodeyatra.com/#/lazy-loading'
    puts "Navigated to Lazy Loading Page"

    # Because of Implicit Wait, this will not fail immediately if the element is missing.
    # It will poll until the element appears (up to 10 seconds).
    lazy_button = driver.find_element(id: 'lazy-button')
    lazy_button.click
    puts "Successfully clicked the delayed button using Implicit Wait!"

    # 2. Explicit Wait: Applied locally to a specific condition
    # Useful when an element exists in the DOM but isn't visible or clickable yet.
    wait = Selenium::WebDriver::Wait.new(timeout: 15)

    # Wait until the specific success message is displayed on the screen
    success_message = wait.until do
      element = driver.find_element(id: 'success-message')
      element if element.displayed?
    end

    puts "Explicit Wait successfully found the visible message: #{success_message.text}"
    expect(success_message.text).to include('Success')

    driver.quit
  end
end
