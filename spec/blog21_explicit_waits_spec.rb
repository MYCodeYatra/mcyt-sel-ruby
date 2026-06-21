require 'rspec'
require_relative 'spec_helper'

RSpec.describe 'Blog 21: Explicit Waits (WebDriverWait)' do
  
  it 'uses explicit synchronization to handle delayed elements' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/waits'
    
    # 1. Initialize an Explicit Wait object (Timeout: 10s, Polling: 0.5s)
    wait = Selenium::WebDriver::Wait.new(timeout: 10, interval: 0.5)

    puts "Clicking the 'Start Timer' button..."
    @driver.find_element(id: 'start-timer-btn').click

    puts "Waiting up to 10 seconds for the delayed element to appear..."
    
    # 2. Use the until block! 
    # Selenium will pause execution and execute this block every 0.5 seconds.
    # It only proceeds if the block returns a truthy value (like an element object).
    delayed_element = wait.until do
      # Attempt to find the element
      element = @driver.find_element(id: 'delayed-text')
      
      # Return the element ONLY if it is physically visible on the screen!
      # If it's not visible, it returns false, and the loop tries again.
      element if element.displayed?
    end

    # 3. By the time we reach this line, we have mathematically proven the element is visible.
    puts "Element appeared! Text: #{delayed_element.text}"
    expect(delayed_element.text).to include('I am here')
    
    # Example of waiting for an element to DISAPPEAR
    puts "Waiting for the element to disappear..."
    
    wait.until do
      # We invert the logic! We return true when the element throws a NoSuchElementError
      begin
        !@driver.find_element(id: 'delayed-text').displayed?
      rescue Selenium::WebDriver::Error::NoSuchElementError
        true # The element is gone, so return true to break the loop!
      end
    end
    
    puts "The element has successfully vanished!"
  end

end
