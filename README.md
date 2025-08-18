📂 Project Structure

Python_Flask_app/
├── app.py                 
├── templates/           
│   ├── index.ejs
│   ├── style.css
│   └── contact.html
└── Dockerfile  

Dockerfile Highlights

Base Image FROM python:3.10-slim

ADD Instruction 

Downloads the requirements.txt directly from your GitHub repo.

USER Instruction

RUN useradd --create-home avatar
RUN chown -R avatar /app
USER avatar

    Creates a new user named avatar.

    Changes ownership of /app to that user.

    Runs the application as non-root, which is a best practice for container security.
