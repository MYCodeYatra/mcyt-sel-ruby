require 'rspec'
require_relative 'spec_helper'

RSpec.describe 'Blog 17: RSpec Assertions and Matchers' do
  
  it 'validates various UI states using RSpec matchers' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/sandbox'

    # 1. The Equality Matcher (eq)
    # Validates exact string equality (case-sensitive)
    puts "Testing Equality Matcher..."
    expect(@driver.title).to eq('MyCodeYatra | Test Automation Sandbox')

    # 2. The Inclusion Matcher (include)
    # Checks if a substring exists within a larger string
    puts "Testing Inclusion Matcher..."
    expect(@driver.current_url).to include('practice.mycodeyatra.com')

    # 3. The Truthiness Matcher (be true / be false)
    # Excellent for validating if checkboxes are selected or elements are visible
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/form'
    checkbox = @driver.find_element(id: 'automation')
    
    puts "Testing Truthiness Matcher (before click)..."
    expect(checkbox.selected?).to be false
    
    checkbox.click
    
    puts "Testing Truthiness Matcher (after click)..."
    expect(checkbox.selected?).to be true

    # 4. The Nil Check Matcher (be_nil)
    # Useful to verify if a search returned an object or nothing
    puts "Testing Nil Matcher..."
    expect(checkbox).not_to be_nil

    # 5. The Regex Matcher (match)
    # Perfect for validating dynamic text like "Order #9485"
    sample_text = "Your order #8594 is complete."
    puts "Testing Regex Matcher..."
    expect(sample_text).to match(/Your order #\d+ is complete\./)

    puts "All RSpec Matcher Assertions Passed Successfully!"
  end

end
