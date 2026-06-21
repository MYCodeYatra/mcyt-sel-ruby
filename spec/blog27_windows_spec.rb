require 'rspec'
require_relative 'spec_helper'

RSpec.describe 'Blog 27: Multiple Windows and Tabs' do
  
  it 'switches context between multiple browser tabs' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/windows'

    # 1. Save the ID of the original tab before we click anything!
    original_window = @driver.window_handle
    puts "Original Tab ID: #{original_window}"

    # 2. Click a button that opens a new tab
    puts "Clicking the 'Open New Tab' button..."
    @driver.find_element(id: 'new-tab-btn').click

    # 3. Explicitly wait for the browser to register the second tab
    wait = Selenium::WebDriver::Wait.new(timeout: 5)
    wait.until { @driver.window_handles.length == 2 }

    # 4. Identify the ID of the new tab
    new_window = @driver.window_handles.find { |handle| handle != original_window }
    puts "New Tab ID: #{new_window}"

    # 5. Switch Context to the New Tab!
    # Without this line, Selenium is still looking at the original tab!
    @driver.switch_to.window(new_window)
    puts "Switched to New Tab! Current URL: #{@driver.current_url}"
    
    expect(@driver.current_url).to include('sandbox')

    # 6. Close ONLY the new tab (do NOT use driver.quit here!)
    @driver.close
    puts "Closed the New Tab."

    # 7. Switch Context back to the Original Tab
    @driver.switch_to.window(original_window)
    puts "Switched back to Original Tab! Current URL: #{@driver.current_url}"
    
    expect(@driver.current_url).to include('windows')
  end

end
