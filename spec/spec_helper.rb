require 'selenium-webdriver'

RSpec.configure do |config|
  
  # Global Before Hook: Runs before EVERY test in EVERY file that requires this helper!
  config.before(:each) do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    
    # We assign @driver, making it globally available to the running spec
    @driver = Selenium::WebDriver.for :chrome, options: options
    @driver.manage.timeouts.implicit_wait = 5
    puts "=> Global Setup: Browser Launched"
  end

  # Global After Hook: Runs after EVERY test
  config.after(:each) do |example|
    if @driver
      # Capture a screenshot if the test failed!
      if example.exception
        # Ensure the screenshots directory exists
        Dir.mkdir('screenshots') unless Dir.exist?('screenshots')
        
        # Create a unique filename
        filename = "screenshots/error_#{Time.now.strftime('%Y%m%d_%H%M%S')}.png"
        @driver.save_screenshot(filename)
        puts "=> Test FAILED! Screenshot captured at: #{filename}"
      end
      
      @driver.quit
      puts "=> Global Teardown: Browser Terminated"
    end
  end

end
