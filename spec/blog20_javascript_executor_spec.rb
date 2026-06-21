require 'rspec'
require_relative 'spec_helper'

RSpec.describe 'Blog 20: Executing Custom JavaScript' do
  
  it 'bypasses normal Selenium limitations using JavaScript' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/sandbox'

    # 1. Returning values directly from the Browser Console
    puts "Executing JS to get Document Title..."
    js_title = @driver.execute_script("return document.title;")
    puts "JS Returned: #{js_title}"
    expect(js_title).to include('MyCodeYatra')

    # 2. Scrolling the window down
    puts "Executing JS to scroll down the page..."
    @driver.execute_script("window.scrollTo(0, document.body.scrollHeight);")
    
    # 3. Clicking an element via JS (Bypasses "Element Not Interactable" errors!)
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/form'
    
    # Normally we do: submit_btn.click
    # But if an invisible DIV is covering the button, Selenium will throw an Error.
    # JavaScript doesn't care about visibility! It clicks the raw HTML DOM node.
    submit_btn = @driver.find_element(xpath: "//button[@type='submit']")
    
    puts "Executing JS click on the Submit button..."
    @driver.execute_script("arguments[0].click();", submit_btn)

    # 4. Modifying the DOM directly (Highlighting an element)
    # This is incredibly useful for visually debugging your tests on a screen!
    @driver.execute_script("arguments[0].style.border='3px solid red'", submit_btn)
    puts "Highlighted the submit button!"
    
    sleep 2 # Just so you could see it if running non-headless
    
    expect(@driver.current_url).to include('form')
  end

end
