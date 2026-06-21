class OptimizedLoginPage
  def initialize(driver)
    @driver = driver
  end

  # --- Lazy Evaluated Locators ---
  # The ||= operator means "If @username_field is nil, evaluate the right side and store it.
  # If it is NOT nil, just return the stored WebElement immediately!"
  def username_field
    @username_field ||= @driver.find_element(id: 'username')
  end

  def password_field
    @password_field ||= @driver.find_element(name: 'password')
  end

  def login_button
    @login_button ||= @driver.find_element(xpath: "//button[@type='submit']")
  end

  # --- Actions ---
  def navigate_to
    @driver.navigate.to('https://practice.mycodeyatra.com/#/login')
  end

  def login_as(username, password)
    username_field.send_keys(username)
    password_field.send_keys(password)
    login_button.click
  end
  
  # Method to clear the cache if the DOM refreshes
  def clear_cache!
    @username_field = nil
    @password_field = nil
    @login_button = nil
  end
end
