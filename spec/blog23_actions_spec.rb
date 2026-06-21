require 'rspec'
require_relative 'spec_helper'

RSpec.describe 'Blog 23: ActionBuilder API' do
  
  it 'simulates advanced mouse interactions' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/actions'

    # 1. Mouse Hover (Move To Element)
    puts "Simulating a Mouse Hover..."
    hover_target = @driver.find_element(id: 'hover-me')
    
    # Use the action builder, chain the method, and ALWAYS call .perform!
    @driver.action.move_to(hover_target).perform
    
    # Wait for CSS animations
    sleep 1
    hidden_text = @driver.find_element(id: 'hidden-text')
    expect(hidden_text.displayed?).to be true
    puts "Hover successful! Hidden text revealed."

    # 2. Double Click
    puts "Simulating a Double Click..."
    double_click_btn = @driver.find_element(id: 'double-click-btn')
    @driver.action.double_click(double_click_btn).perform
    
    sleep 1
    expect(@driver.find_element(id: 'double-click-result').text).to include('Double Click Successful')
    puts "Double click successful!"

    # 3. Drag and Drop
    puts "Simulating Drag and Drop..."
    source_element = @driver.find_element(id: 'draggable')
    target_element = @driver.find_element(id: 'droppable')
    
    # You pass the source to pick up, and the target to drop it onto
    @driver.action.drag_and_drop(source_element, target_element).perform
    
    sleep 1
    expect(target_element.text).to include('Dropped!')
    puts "Drag and Drop successful!"

    # 4. Complex Chaining (Click and Hold, Move, Release)
    # The ActionBuilder allows you to build completely custom gestures
    puts "Simulating a custom gesture..."
    @driver.action.click_and_hold(source_element)
                  .move_by(100, 50)
                  .release
                  .perform
    puts "Custom gesture completed!"
  end

end
