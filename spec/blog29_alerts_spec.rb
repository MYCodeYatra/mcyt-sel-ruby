require 'rspec'
require_relative 'spec_helper'

RSpec.describe 'Blog 29: JavaScript Alerts' do
  
  it 'handles simple alerts, confirmations, and prompts' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/alerts'

    # 1. Simple Alert (Just an OK button)
    puts "Triggering a Simple Alert..."
    @driver.find_element(id: 'alert-btn').click
    
    # Switch context to the popup!
    alert = @driver.switch_to.alert
    puts "Alert says: #{alert.text}"
    alert.accept # Clicks the 'OK' button!
    
    expect(@driver.find_element(id: 'alert-result').text).to include('You accepted the alert')

    # 2. Confirmation Alert (OK and Cancel buttons)
    puts "Triggering a Confirmation Alert..."
    @driver.find_element(id: 'confirm-btn').click
    
    alert = @driver.switch_to.alert
    puts "Alert says: #{alert.text}"
    alert.dismiss # Clicks the 'Cancel' button!
    
    expect(@driver.find_element(id: 'confirm-result').text).to include('You dismissed the confirmation')

    # 3. Prompt Alert (Text input field with OK/Cancel)
    puts "Triggering a Prompt Alert..."
    @driver.find_element(id: 'prompt-btn').click
    
    alert = @driver.switch_to.alert
    puts "Alert says: #{alert.text}"
    
    # We can send text directly into the popup!
    puts "Typing 'Pankaj Kumar' into the prompt..."
    alert.send_keys("Pankaj Kumar")
    alert.accept
    
    expect(@driver.find_element(id: 'prompt-result').text).to include('Pankaj Kumar')
    puts "All alerts handled successfully!"
  end

end
