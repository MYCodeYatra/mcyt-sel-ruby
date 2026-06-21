require 'rspec'
require_relative 'spec_helper'

RSpec.describe 'Blog 28: Interacting with iFrames' do
  
  it 'switches context into an embedded iframe' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/iframes'

    # Attempting to click the button right now would fail because it is inside an iFrame!
    # @driver.find_element(id: 'iframe-btn').click # => NoSuchElementError!

    # 1. Locate the iFrame element on the main page
    puts "Locating the iFrame..."
    iframe_element = @driver.find_element(id: 'embedded-frame')

    # 2. Switch Context INWARD to the iFrame!
    puts "Switching context into the iFrame..."
    @driver.switch_to.frame(iframe_element)

    # 3. Now we can interact with elements INSIDE the iFrame!
    puts "Clicking the button inside the iFrame..."
    @driver.find_element(id: 'iframe-btn').click
    
    result = @driver.find_element(id: 'iframe-result')
    expect(result.text).to include('Clicked')
    puts "Successfully interacted with the iFrame!"

    # 4. Switch Context OUTWARD back to the main page!
    # Without this, Selenium cannot see anything on the main page anymore.
    puts "Switching context back to the main page..."
    @driver.switch_to.default_content

    # 5. Verify we are back on the main page
    main_header = @driver.find_element(tag_name: 'h2')
    expect(main_header.text).to include('iFrame Sandbox')
    puts "Successfully returned to the main document!"
  end

end
