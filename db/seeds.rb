users = [
  { name: "Alice Johnson", dob: Date.new(1990, 5, 15), email: "alice@example.com", phone_number: "555-0101", address: "123 Maple St" },
  { name: "Bob Smith", dob: Date.new(1985, 8, 22), email: "bob@example.com", phone_number: "555-0102", address: "456 Oak Ave" },
  { name: "Charlie Brown", dob: Date.new(1992, 3, 10), email: "charlie@example.com", phone_number: "555-0103", address: "789 Pine Rd" }
]

user_records = users.map { |attrs| User.find_or_create_by!(email: attrs[:email]) { |u| u.assign_attributes(attrs) } }

alice, bob, charlie = user_records

posts = [
  { title: "Getting Started with Rails", content: "Ruby on Rails is a web application framework...", user: alice },
  { title: "Active Record Basics", content: "Active Record is the M in MVC...", user: alice },
  { title: "Understanding MVC", content: "Model-View-Controller is a pattern...", user: bob }
]

post_records = posts.map { |attrs| Post.find_or_create_by!(title: attrs[:title]) { |p| p.assign_attributes(attrs) } }

rails_post, ar_post, mvc_post = post_records

EditorsPost.find_or_create_by!(post: rails_post, editor: bob)
EditorsPost.find_or_create_by!(post: rails_post, editor: charlie)
EditorsPost.find_or_create_by!(post: ar_post, editor: bob)
EditorsPost.find_or_create_by!(post: mvc_post, editor: alice)
