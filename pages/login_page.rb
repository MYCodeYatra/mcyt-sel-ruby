class LoginPage
  def initialize(driver)
    @driver = driver
  end

  # --- Locators ---
  # We encapsulate locators in private or public methods
  def username_field
    @driver.find_element(id: 'username')
  end

  def password_field
    @driver.find_element(name: 'password')
  end

  def login_button
    @driver.find_element(xpath: "//button[@type='submit']")
  end

  # --- Actions ---
  # We expose high-level business actions to our test scripts
  def navigate_to
    @driver.navigate.to('https://practice.mycodeyatra.com/#/login')
  end

  def login_as(username, password)
    username_field.send_keys(username)
    password_field.send_keys(password)
    login_button.click
  end
end
