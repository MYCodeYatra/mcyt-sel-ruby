require 'selenium-webdriver'
require 'rspec'

RSpec.describe 'Blog 1: Environment Setup' do
  it 'successfully launches Google Chrome and navigates to the Practice Site' do
    # 1. Configure Chrome to run in Headless mode (optional but good for testing)
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    options.add_argument('--disable-gpu')

    # 2. Initialize the WebDriver
    driver = Selenium::WebDriver.for :chrome, options: options

    # 3. Navigate to the Sandbox UI
    driver.navigate.to 'https://practice.mycodeyatra.com/#/sandbox'

    # 4. Assert the Title matches expected value
    expect(driver.title).to eq('MyCodeYatra | Test Automation Sandbox')

    # 5. Output success message
    puts "Successfully navigated to: #{driver.title}"

    # 6. Tear down the browser session
    driver.quit
  end
end
