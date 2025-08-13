FROM python:3.10-slim

WORKDIR /app

ADD https://raw.githubusercontent.com/Avatar1992/ankiata/main/requirements.txt /app/requirements.txt

RUN pip install -r requirements.txt

RUN useradd --create-home avatar

RUN  chown -R avatar /app

USER avatar 

COPY app.py .

COPY templates ./templates

EXPOSE 5000

CMD ["python", "app.py"]




 
