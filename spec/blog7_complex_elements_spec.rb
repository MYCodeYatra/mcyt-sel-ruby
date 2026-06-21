require 'selenium-webdriver'
require 'rspec'

RSpec.describe 'Blog 7: Complex Web Elements' do
  it 'interacts with Checkboxes, Radio Buttons, and Dropdowns' do
    options = Selenium::WebDriver::Chrome::Options.new
    options.add_argument('--headless')
    driver = Selenium::WebDriver.for :chrome, options: options

    # 1. Navigate to the Form Practice Page
    driver.navigate.to 'https://practice.mycodeyatra.com/#/form'

    # 2. Checkboxes
    checkbox = driver.find_element(id: 'automation')
    # Best Practice: Only click if it's NOT already selected!
    checkbox.click unless checkbox.selected?
    puts "Checkbox selected: #{checkbox.selected?}"
    expect(checkbox.selected?).to be true

    # 3. Radio Buttons
    radio_button = driver.find_element(id: 'senior')
    radio_button.click
    puts "Radio Button selected: #{radio_button.selected?}"
    expect(radio_button.selected?).to be true

    # 4. Native Dropdowns (<select> tags)
    dropdown_element = driver.find_element(id: 'country')
    # Wrap the WebElement inside Selenium's Support::Select class
    select = Selenium::WebDriver::Support::Select.new(dropdown_element)

    # You can select by Text, Value, or Index!
    select.select_by(:text, 'India')
    
    # Assert that the correct option was selected
    selected_option = select.first_selected_option
    puts "Dropdown selected value: #{selected_option.text}"
    expect(selected_option.text).to eq('India')

    driver.quit
  end
end
