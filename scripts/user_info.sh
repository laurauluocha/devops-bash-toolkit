
#!/bin/bash

read -p "Enter your name: " name
read -p "Enter your age: " age
read -p "Enter your country: " country

# Validate age
if ! [[ "$age" =~ ^[0-9]+$ ]]; then
  echo "Invalid age. Must be a number."
  exit 1
fi

# Age category
if [ "$age" -lt 18 ]; then
  category="Minor"
elif [ "$age" -le 65 ]; then
  category="Adult"
else
  category="Senior"
fi

message="Hello $name from $country! You are an $category."

echo "$message"

# Save to log
echo "$(date): $message" >> logs/user_info.log
