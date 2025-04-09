# Create manager
manager = User.create!(
  email: 'manager@example.com',
  password: 'password',
  password_confirmation: 'password',
  role: :manager
)

# Create engineers
engineers = []
3.times do |i|
  engineers << User.create!(
    email: "engineer#{i+1}@example.com",
    password: 'password',
    password_confirmation: 'password',
    role: :engineer
  )
end

# Create projects
project1 = Project.create!(
  title: 'Website Redesign',
  status: 'In_Progress',
  user_id: manager.id
)

project2 = Project.create!(
  title: 'Mobile App Development',
  status: 'Draft',
  user_id: manager.id
)

# Assign engineers to projects
project1.assign_engineer(engineers[0])
project1.assign_engineer(engineers[1])
project2.assign_engineer(engineers[2])

# Create tickets
ticket1 = project1.tickets.create!(
  title: 'Design homepage',
  description: 'Create new design for the homepage',
  status: 'In_Progress',
  user_id: engineers[0].id
)

ticket2 = project1.tickets.create!(
  title: 'Implement user authentication',
  description: 'Add Devise for user authentication',
  status: 'New',
  user_id: engineers[1].id
)

# Create comments
project1.comments.create!(
  content: 'Initial project setup completed',
  user_id: manager.id
)

project1.comments.create!(
  content: 'Working on the homepage design',
  user_id: engineers[0].id
)

# Create status changes
project1.update_status('In_Progress', manager)