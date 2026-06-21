require 'selenium-webdriver'
require 'rspec'

RSpec.describe 'Blog 8: ActionBuilder Interactions' do
  it 'performs complex mouse and keyboard interactions' do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    driver = Selenium::WebDriver.for :chrome, options: options

    # Navigate to the Actions Practice Page
    driver.navigate.to 'https://practice.mycodeyatra.com/#/actions'

    # 1. Hover over an element
    hover_target = driver.find_element(id: 'hover-me')
    driver.action.move_to(hover_target).perform
    puts "Successfully hovered over the target!"

    # 2. Double Click
    double_click_btn = driver.find_element(id: 'double-click-btn')
    driver.action.double_click(double_click_btn).perform
    puts "Successfully double clicked the button!"

    # 3. Drag and Drop
    source = driver.find_element(id: 'draggable')
    target = driver.find_element(id: 'droppable')
    driver.action.drag_and_drop(source, target).perform
    puts "Successfully dragged and dropped the element!"

    # 4. Complex Keyboard Inputs (SHIFT + typing)
    input_field = driver.find_element(id: 'keyboard-input')
    driver.action
          .click(input_field)
          .key_down(:shift)
          .send_keys('hello')
          .key_up(:shift)
          .perform
    
    puts "Typed 'HELLO' into the input field using SHIFT!"
    expect(input_field.attribute('value')).to eq('HELLO')

    driver.quit
  end
end
