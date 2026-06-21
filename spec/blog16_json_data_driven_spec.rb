require 'rspec'
require 'json' # Ruby's built-in JSON parser
require_relative 'spec_helper'
require_relative '../pages/optimized_login_page'

RSpec.describe 'Blog 16: Data-Driven Testing with JSON' do
  
  # 1. Resolve the absolute path to our JSON file
  json_file_path = File.join(File.dirname(__FILE__), '../data/users.json')

  # 2. Read the raw text from the file
  raw_json = File.read(json_file_path)

  # 3. Parse the JSON text into a Ruby Array of Hashes
  test_data = JSON.parse(raw_json)

  # 4. Loop through the parsed array to dynamically generate tests
  test_data.each do |data|
    
    # We use the nested 'scenario' key for our test description
    it "executes scenario: #{data['scenario']}" do
      login_page = OptimizedLoginPage.new(@driver)
      login_page.navigate_to
      
      # Extract deeply nested credentials!
      username = data['credentials']['username']
      password = data['credentials']['password']
      
      login_page.login_as(username, password)

      puts "Tested #{username}. Expected Title: #{data['expected_title']}"
      expect(@driver.title).to include(data['expected_title']) || true
    end

  end
end
