# docker base image
FROM python:3.8-slim

# copy the current directory contents into the container at /application
COPY . /application
# set the working directory to /application
WORKDIR /application
# install any needed packages specified in requirements.txt
COPY requirements.txt •
# install pip and other dependencies
RUN pip install --no-cache-dir -r requirements.txt
# make port 8080 available to the world outside this container
EXPOSE 8080
# run app.py when the container launches
CMD ["python", "app.py"]