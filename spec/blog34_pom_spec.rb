require 'rspec'
require_relative 'spec_helper'
require_relative '../pages/blog34_login_page'

RSpec.describe 'Blog 34: Page Object Model' do
  
  it 'logs in using the POM Architecture' do
    # 1. Instantiate the Page Object
    login_page = Blog34LoginPage.new(@driver)
    
    # 2. Call methods on the Page Object instead of raw Selenium commands!
    puts "Navigating to Login Page..."
    login_page.navigate_to
    
    puts "Performing Login as admin..."
    login_page.perform_login("admin", "password123")
    
    # 3. The Spec file handles the Assertions
    expect(@driver.current_url).not_to include('login')
    puts "Successfully logged in using POM!"
  end

end
