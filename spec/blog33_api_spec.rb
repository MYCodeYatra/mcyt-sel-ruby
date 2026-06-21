require 'rspec'
require 'rest-client'
require 'json'

RSpec.describe 'Blog 33: API Integration Testing' do
  
  it 'performs an HTTP GET request and parses the JSON response' do
    puts "Making an HTTP GET request to ReqRes API..."
    
    # 1. Make the API Call
    response = RestClient.get('https://reqres.in/api/users/2')
    
    # 2. Validate the Status Code
    puts "HTTP Status Code: #{response.code}"
    expect(response.code).to eq(200)

    # 3. Parse the JSON Body into a Ruby Hash
    body = JSON.parse(response.body)
    
    # 4. Extract data from the JSON Payload
    first_name = body['data']['first_name']
    last_name = body['data']['last_name']
    
    puts "Extracted User: #{first_name} #{last_name}"
    
    # 5. Assert the extracted data
    expect(first_name).to eq('Janet')
  end

  it 'performs an HTTP POST request to seed data' do
    puts "Making an HTTP POST request to create a user..."
    
    payload = {
      name: "Pankaj Kumar",
      job: "Automation Architect"
    }.to_json

    headers = { content_type: :json, accept: :json }
    
    response = RestClient.post('https://reqres.in/api/users', payload, headers)
    
    expect(response.code).to eq(201) # 201 Created
    
    body = JSON.parse(response.body)
    puts "Successfully created User ID: #{body['id']} at #{body['createdAt']}"
  end

end
