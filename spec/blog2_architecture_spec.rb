require 'selenium-webdriver'
require 'rspec'

RSpec.describe 'Blog 2: WebDriver Architecture & Page Metrics' do
  it 'fetches and asserts page properties using the W3C WebDriver Protocol' do
    # 1. Start the WebDriver (This spins up ChromeDriver under the hood)
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    driver = Selenium::WebDriver.for :chrome, options: options

    # 2. HTTP POST request: Navigate to the Sandbox UI
    driver.navigate.to 'https://practice.mycodeyatra.com/#/sandbox'

    # 3. HTTP GET request: Fetch Current URL
    actual_url = driver.current_url
    puts "Current URL: #{actual_url}"
    expect(actual_url).to include('practice.mycodeyatra.com')

    # 4. HTTP GET request: Fetch Page Title
    actual_title = driver.title
    puts "Page Title: #{actual_title}"
    expect(actual_title).to eq('MyCodeYatra | Test Automation Sandbox')

    # 5. HTTP GET request: Fetch Page Source Size
    source_size = driver.page_source.length
    puts "Page Source Size: #{source_size} bytes"
    expect(source_size).to be > 0

    # 6. HTTP DELETE request: Tear down the session
    driver.quit
  end
end
