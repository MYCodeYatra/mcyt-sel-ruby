require 'selenium-webdriver'
require 'rspec'
require_relative '../pages/login_page'

RSpec.describe 'Blog 11: Page Object Model' do
  it 'performs a login using the LoginPage Object' do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    driver = Selenium::WebDriver.for :chrome, options: options

    # 1. Instantiate the Page Object, passing the driver to it
    login_page = LoginPage.new(driver)

    # 2. Use high-level business methods instead of low-level driver commands
    login_page.navigate_to
    
    # Simple wait for rendering
    sleep 2
    
    login_page.login_as('admin', 'admin123')

    # 3. Assert the result
    puts "Successfully logged in using the Page Object Model!"
    expect(driver.title).to include('MyCodeYatra')

    driver.quit
  end
end
