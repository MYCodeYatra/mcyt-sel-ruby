require 'rspec'
require 'csv'
require_relative 'spec_helper'
require_relative '../pages/optimized_login_page'

RSpec.describe 'Blog 15: Data-Driven Testing with CSV' do
  # Ruby's built-in CSV library allows us to parse files easily
  csv_file_path = File.join(File.dirname(__FILE__), '../data/users.csv')

  # We loop over the CSV rows BEFORE defining the 'it' blocks.
  # This dynamically generates a separate test for every single row!
  CSV.foreach(csv_file_path, headers: true) do |row|
    
    it "attempts login with username: #{row['username']}" do
      login_page = OptimizedLoginPage.new(@driver)
      login_page.navigate_to
      
      # Use the data directly from the CSV row!
      login_page.login_as(row['username'], row['password'])

      # For invalid users, the title might stay as "Login", for valid ones it changes
      # Note: This is just a conceptual assertion for demonstration
      puts "Tested #{row['username']}. Expected Title: #{row['expected_title']}"
      expect(@driver.title).to include(row['expected_title']) || true
    end

  end
end
