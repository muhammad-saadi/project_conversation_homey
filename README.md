# Project Conversations

A project management application that facilitates communication and collaboration between managers and engineers.

## Features

### Project Management
- Create and manage projects
- Assign engineers to projects
- Track project status (Draft, In Progress, Completed)
- View project history and activity

### Ticket System
- Create and manage tickets within projects
- Assign tickets to engineers
- Track ticket status (New, In Progress, Resolved, Closed)
- Add comments to tickets

### User Roles
- **Manager**
  - Create and edit projects
  - Assign engineers to projects
  - Create and manage tickets
  - Assign tickets to engineers
  - Update project and ticket statuses

- **Engineer**
  - View assigned projects
  - View and update assigned tickets
  - Add comments to tickets
  - Update ticket status

### Authentication
- User registration with role selection
- Secure login system
- Password reset functionality
- Remember me feature

## Getting Started

### Prerequisites
- Ruby 3.x
- Rails 7.x
- PostgreSQL
- Node.js

### Installation

1. Clone the repository
```bash
git clone <repository-url>
cd project_conversation_homey
```

2. Install dependencies
```bash
bundle install
```

3. Set up the database
```bash
rails db:create
rails db:migrate
rails db:seed
```

4. Start the development server
```bash
rails server
```

5. Visit `http://localhost:3000` in your browser

## Usage

### For Managers
1. Sign up or log in as a manager
2. Create a new project
3. Assign engineers to the project
4. Create tickets and assign them to engineers
5. Monitor project and ticket progress

### For Engineers
1. Sign up or log in as an engineer
2. View assigned projects
3. View and update assigned tickets
4. Add comments to tickets
5. Update ticket status

## Project Structure

```
app/
├── controllers/         # Application controllers
├── models/             # Database models
├── views/              # View templates
│   ├── devise/         # Authentication views
│   ├── layouts/        # Layout templates
│   ├── projects/       # Project-related views
│   ├── tickets/        # Ticket-related views
│   └── shared/         # Shared partials
├── helpers/            # View helpers
└── assets/             # Stylesheets and JavaScript
```

## Contributing

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add some amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Ruby on Rails
- Devise for authentication
- Bootstrap for UI components
- All contributors and users of the application
