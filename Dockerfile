#Installing the base image 
FROM ubuntu:latest

#Creating the work dir 
WORKDIR /app

# installing the venv for the python
RUN apt-get update && apt-get install -y python3 python3-pip python3-venv

SHELL ["/bin/bash", "-c"]

COPY docker-basic-django /app/
COPY requirements.txt /app/

RUN python3 -m venv venv1 &&\
source venv1/bin/activate &&\
pip install --no-cache-dir -r requirements.txt

EXPOSE 8000

#CMD ["source", "venv1/bin/activate", "python3" , "manage.py", "runserver", "0.0.0.0:8000"]    
ENV PATH="/app/venv1/bin:$PATH"
CMD ["python3", "manage.py", "runserver", "0.0.0.0:8000"]

