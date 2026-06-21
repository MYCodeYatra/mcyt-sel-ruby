require 'selenium-webdriver'
require 'rspec'

RSpec.describe 'Blog 9: Handling JavaScript Alerts' do
  it 'switches to and handles Alerts, Confirmations, and Prompts' do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    driver = Selenium::WebDriver.for :chrome, options: options

    # Navigate to the Alerts Practice Page
    driver.navigate.to 'https://practice.mycodeyatra.com/#/alerts'

    # 1. Simple Alert (Only has an OK button)
    driver.find_element(id: 'alert-btn').click
    simple_alert = driver.switch_to.alert
    puts "Simple Alert Text: #{simple_alert.text}"
    simple_alert.accept
    puts "Accepted the simple alert!"

    # 2. Confirmation Alert (Has OK and Cancel buttons)
    driver.find_element(id: 'confirm-btn').click
    confirm_alert = driver.switch_to.alert
    puts "Confirmation Alert Text: #{confirm_alert.text}"
    # Let's dismiss (Cancel) this one
    confirm_alert.dismiss
    puts "Dismissed the confirmation alert!"

    # 3. Prompt Alert (Has a text input field, OK, and Cancel)
    driver.find_element(id: 'prompt-btn').click
    prompt_alert = driver.switch_to.alert
    puts "Prompt Alert Text: #{prompt_alert.text}"
    
    # Type into the alert before accepting it
    prompt_alert.send_keys('Selenium Ruby Mastery')
    prompt_alert.accept
    
    # Assert that the page updated with our inputted text
    result_text = driver.find_element(id: 'prompt-result').text
    expect(result_text).to include('Selenium Ruby Mastery')
    puts "Successfully inputted text into the JS Prompt!"

    driver.quit
  end
end
