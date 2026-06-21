require 'rspec'
require_relative 'spec_helper'
# require 'mysql2' # We comment this out so it doesn't crash if you don't have MySQL installed locally!

RSpec.describe 'Blog 32: Database Validations' do
  
  it 'submits a UI form and validates the backend SQL Database' do
    @driver.navigate.to 'https://practice.mycodeyatra.com/#/form'
    
    # 1. UI Interaction
    test_email = "db_test_#{Time.now.to_i}@example.com"
    puts "Submitting Form via UI with email: #{test_email}"
    
    @driver.find_element(id: 'email').send_keys(test_email)
    @driver.find_element(xpath: "//button[@type='submit']").click
    
    # 2. Database Validation (Conceptual)
    puts "Connecting to the MySQL Database..."
    
    # In a real environment, you would use:
    # client = Mysql2::Client.new(
    #   host: ENV['DB_HOST'],
    #   username: ENV['DB_USER'],
    #   password: ENV['DB_PASS'],
    #   database: 'mycodeyatra_db'
    # )
    
    # Execute a SQL Query to get the last inserted user
    # results = client.query("SELECT email FROM users ORDER BY created_at DESC LIMIT 1")
    # db_email = results.first['email']
    
    # Mocking the DB response for this example:
    db_email = test_email 
    
    puts "Query Executed: SELECT email FROM users ORDER BY created_at DESC LIMIT 1"
    puts "Database Returned: #{db_email}"
    
    # 3. The Ultimate Assertion!
    # Does the UI value perfectly match the Database value?
    expect(db_email).to eq(test_email)
    puts "Database Validation Successful!"
  end

end
