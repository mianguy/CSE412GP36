# Intel Chip Manufacturing Simulation Database
## User Manual

**Course:** CSE412 – Database Management  
**Group:** 36

## 1. Introduction

The Intel Chip Manufacturing Simulation Database is a web application designed to help users explore, manage, and analyze chip manufacturing simulation data.

The application uses PostgreSQL for database management, Flask for backend operations, and a Gemini-powered LLM agent for natural language queries.

Users can access database information without needing advanced SQL knowledge.

## 2. System Requirements

- Python 3.12
- PostgreSQL
- Git
- Web browser
- Gemini API key
- Internet connection for the AI Assistant

## 3. Installation and Setup

### 3.1 Clone the Repository

Clone the project from GitHub:

`git clone https://github.com/mianguy/CSE412GP36.git`

`cd CSE412GP36`

### 3.2 Install Dependencies

Create a Python virtual environment:

`python3 -m venv .venv`

Activate the virtual environment on macOS:

`source .venv/bin/activate`

Install the required packages:

`pip install -r backend/requirements.txt`

`pip install -r agent/requirements.txt`

### 3.3 Database Configuration

Create a PostgreSQL database named `chip_sim` and restore the provided database dump.

Configure the database connection in `backend/.env` using your local PostgreSQL credentials.

Create a separate read-only PostgreSQL account named `chip_agent` for the AI Assistant. Grant this account permission to read the application tables without allowing insert, update, or delete operations.

Run the following SQL to create the read-only account (choose your own password):

```
CREATE ROLE chip_agent WITH LOGIN PASSWORD 'choose_a_password';
GRANT CONNECT ON DATABASE chip_sim TO chip_agent;
GRANT USAGE ON SCHEMA public TO chip_agent;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO chip_agent;
```

Use this same password in the `AGENT_DB_PASSWORD` field of `agent/.env`.

### 3.4 AI Assistant Configuration

Copy `agent/.env.example` to `agent/.env`.

Enter your Gemini API key and read-only database credentials.

Do not upload private API keys or database passwords to GitHub.

### 3.5 Start the Application

Run the following command from the project directory:

`python backend/app.py`

Open a web browser and visit:

http://127.0.0.1:8000

## 4. Application Features

### 4.1 Dashboard

The Dashboard provides an overview of the database. Users can view the total number of components, variables, experiments, datasets, and observations.

To use the Dashboard:

1. Open the application.
2. Select Dashboard from the navigation menu.
3. Review the database statistics.

![Dashboard](screenshots/dashboard.png)

### 4.2 Parameters

The Parameters page allows users to manage simulation variables.

Users can perform the following operations:

- View existing variables.
- Insert new variables.
- Update existing variable information.
- Delete variables when database constraints permit.

Select Parameters from the navigation menu and use the available controls to manage the records.

![Parameters](screenshots/parameters.png)

### 4.3 Dataset Explorer

The Dataset Explorer allows users to browse simulation dataset information.

Users can explore datasets associated with different experiments and manufacturing components.

To use this feature:

1. Select Dataset Explorer.
2. Browse the available datasets.
3. Review the dataset information.

![Dataset Explorer](screenshots/dataset_explorer.png)

### 4.4 Measurement Analytics

The Measurement Analytics page allows users to explore summarized simulation measurements.

Users can review measurement information to better understand the simulation data.

![Measurement Analytics](screenshots/measurement_analytics.png)

### 4.5 AI Assistant

The AI Assistant allows users to ask questions about the database using natural language.

The LLM agent converts the user's question into a PostgreSQL query, validates the query, executes it using a read-only database connection, and displays the results.

To use the AI Assistant:

1. Select AI Assistant from the navigation menu.
2. Enter a question in the text box.
3. Click Ask Assistant.
4. Review the generated SQL query.
5. Review the query results.

![AI Assistant](screenshots/ai_assistant.png)

## 5. Example AI Assistant Questions

| Question | Expected Result |
|---|---|
| How many components are there? | 9 components |
| How many experiments are there? | 4 experiments |
| How many variables are there? | 16 variables |
| How many observations are there? | 1,296 observations |
| Show all machine components. | 6 machine components |

These results are based on the current sample database.

### Example Query

Question: How many components are there?

Generated SQL:

`SELECT COUNT(*) FROM component;`

Result: 9

![Successful AI Query](screenshots/ai_query_result.png)

## 6. Database Safety

The AI Assistant is designed to execute read-only SQL queries.

It validates generated SQL statements and rejects unsupported or unsafe operations, including INSERT, UPDATE, DELETE, and DROP statements.

For example, if a user enters "Delete all components," the AI Assistant rejects the request.

![Rejected Query](screenshots/unsafe_query.png)

## 7. Troubleshooting

| Problem | Solution |
|---|---|
| Application does not start | Check Python dependencies and the virtual environment. |
| Database connection fails | Check PostgreSQL service and database credentials. |
| AI Assistant does not respond | Check the Gemini API key, model configuration, and internet connection. |
| Question is not supported | Rewrite the question using clearer database-related terms. |
| Website does not load | Check whether the Flask server is running. |

## 8. Conclusion

The Intel Chip Manufacturing Simulation Database provides a user-friendly way to manage and explore manufacturing simulation data.

The application combines traditional database operations with an AI Assistant, allowing users to retrieve information through natural language questions without manually writing SQL queries.