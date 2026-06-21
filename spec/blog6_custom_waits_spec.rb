require 'selenium-webdriver'
require 'rspec'

RSpec.describe 'Blog 6: Custom Waits' do
  # A custom helper method to wait until an element's text strictly matches a Regex
  def wait_for_text_to_match(driver, locator, regex, timeout = 10)
    wait = Selenium::WebDriver::Wait.new(timeout: timeout, message: "Timeout waiting for text to match #{regex}")
    wait.until do
      element = driver.find_element(locator)
      # If the text matches, return the element to stop polling. Otherwise, return false to keep polling.
      element.text.match?(regex) ? element : false
    end
  end

  it 'uses custom conditions to wait for a specific UI state' do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    driver = Selenium::WebDriver.for :chrome, options: options

    # 1. Navigate to the Lazy Loading Page
    driver.navigate.to 'https://practice.mycodeyatra.com/#/lazy-loading'
    
    # 2. Trigger the delayed event
    lazy_button = driver.find_element(id: 'lazy-button')
    lazy_button.click

    # 3. Use our custom wait condition to wait for EXACTLY "Success!" in the message
    puts "Waiting for text to strictly match our Regex..."
    success_element = wait_for_text_to_match(driver, { id: 'success-message' }, /Success!/)
    
    puts "Custom wait succeeded! Found: #{success_element.text}"
    expect(success_element.text).to include('Success!')

    driver.quit
  end
end
