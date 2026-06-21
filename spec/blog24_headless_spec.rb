require 'rspec'
require 'selenium-webdriver'

RSpec.describe 'Blog 24: Headless Execution and ChromeOptions' do
  
  it 'launches Chrome optimized for Linux CI/CD environments' do
    options = Selenium::WebDriver::Chrome::Options.new
    
    # 1. Headless Mode: Disables the GUI entirely. 
    # Mandatory for Linux servers that don't have a display monitor connected!
    options.add_argument('--headless')
    
    # 2. CI/CD Stability Arguments
    # Bypass OS security model (Required for Docker/Jenkins on Linux)
    options.add_argument('--no-sandbox')
    
    # Overcome limited resource problems in Docker containers
    options.add_argument('--disable-dev-shm-usage')
    
    # Required for some older Windows headless implementations
    options.add_argument('--disable-gpu')

    # 3. Explicit Window Size
    # Since there is no physical monitor, the browser launches tiny by default!
    # A small screen means elements will overlap and fail to click.
    options.add_argument('--window-size=1920,1080')

    driver = Selenium::WebDriver.for :chrome, options: options

    driver.navigate.to 'https://practice.mycodeyatra.com/'
    
    # Let's prove the window size is correct in memory
    size = driver.manage.window.size
    puts "Browser launched silently in Headless Mode!"
    puts "Simulated Screen Resolution: #{size.width}x#{size.height}"

    expect(size.width).to eq(1920)
    expect(size.height).to eq(1080)
    
    driver.quit
  end

end
