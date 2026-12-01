## Running the Application

### Prerequisites
- PostgreSQL installed and running
- Python 3

### 1. Set up the database
Create the database and load the dump (schema + data in one file):
```
createdb chip_sim
psql chip_sim -f database/db_dump.sql
```

### 2. Set up the backend
From the project root:
```
python3 -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate
pip install -r backend/requirements.txt
```

### 3. Configure the database connection
Create a file named `.env` inside the `backend/` folder:

DB_NAME=chip_sim
DB_USER=your_postgres_username
DB_PASSWORD=your_password_if_any
DB_HOST=
DB_PORT=5432

Leave `DB_HOST` blank to use the local socket. Set `DB_PORT` to whatever port your PostgreSQL runs on (commonly 5432).

### 4. Run the app
```
python backend/app.py
```
Then open http://localhost:8000 in your browser.

