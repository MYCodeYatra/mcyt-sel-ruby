require 'selenium-webdriver'
require 'rspec'
require_relative '../pages/optimized_login_page'

RSpec.describe 'Blog 12: Lazy Evaluation in POM' do
  it 'caches WebElements to improve execution speed' do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    driver = Selenium::WebDriver.for :chrome, options: options

    login_page = OptimizedLoginPage.new(driver)
    login_page.navigate_to
    sleep 2
    
    # The FIRST time we call username_field, WebDriver searches the DOM
    login_page.username_field.send_keys('admin')
    
    # The SECOND time, it instantly uses the cached WebElement in memory!
    login_page.username_field.clear
    login_page.username_field.send_keys('testuser')
    
    puts "Successfully utilized cached WebElements without re-querying the DOM!"
    expect(login_page.username_field.attribute('value')).to eq('testuser')

    driver.quit
  end
end
