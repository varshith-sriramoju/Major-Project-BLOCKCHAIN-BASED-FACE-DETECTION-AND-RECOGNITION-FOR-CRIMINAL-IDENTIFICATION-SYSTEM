# Blockchain Based Face Detection and Recognition for Criminal Identification System

## Table of Contents

- [Project Overview](#project-overview)
- [Features](#features)
- [Tech Stack](#tech-stack)
- [Project Structure](#project-structure)
- [Setup Instructions](#setup-instructions)
- [Database Setup](#database-setup)
- [Running the Project](#running-the-project)
- [Usage](#usage)
- [App Details](#app-details)
- [Face Recognition & Blockchain](#face-recognition--blockchain)
- [Troubleshooting](#troubleshooting)
- [License](#license)

---

## Project Overview

This project is a web-based Criminal Identification System that leverages **face detection and recognition** technologies, integrated with **blockchain** for secure and tamper-proof crime records. It is designed for police administration to manage criminal records, police stations, officers, and crime data, while also providing user-facing features for officers.

---

## Features

- **Admin Panel**: Manage criminals, crimes, police stations, and officers.
- **User Panel**: Police officers can log in, view their profile, and search for criminals using face recognition.
- **Face Detection & Recognition**: Uses DeepFace and OpenCV for identifying criminals from images.
- **Blockchain Integration**: Stores hash values of sensitive data to ensure data integrity and prevent tampering.
- **Role-based Authentication**: Separate login for admin and police officers.
- **Responsive UI**: Templates for admin and user dashboards.

---

## Tech Stack

- **Backend**: Django 4.1 (Python 3.9+)
- **Database**: MySQL
- **Frontend**: HTML, CSS (Django Templates)
- **Face Recognition**: [DeepFace](https://github.com/serengil/deepface), OpenCV
- **Blockchain**: Custom Python implementation for hashing and verification
- **Other**: Pillow (for image handling), Django Messages Framework

---

## Project Structure

```
Criminal_Tracker_Face_Detection/
│
├── manage.py
├── requirements.txt
├── Criminal_Tracker_Face_Detection/
│   ├── __init__.py
│   ├── asgi.py
│   ├── settings.py
│   ├── urls.py
│   └── wsgi.py
│
├── adminapp/
│   ├── __init__.py
│   ├── admin.py
│   ├── apps.py
│   ├── models.py
│   ├── views.py
│   ├── tests.py
│   └── migrations/
│
├── homeapp/
│   ├── __init__.py
│   ├── admin.py
│   ├── apps.py
│   ├── models.py
│   ├── views.py
│   ├── tests.py
│   └── migrations/
│
├── userapp/
│   ├── __init__.py
│   ├── models.py
│   ├── views.py
│   └── ...
│
├── assets/
│   └── static/
│
├── templates/
│
├── media/
│   └── images/
│
├── pvenv/ (Python virtual environment)
└── tfenv/ (TensorFlow/DeepFace virtual environment)
```

---

## Setup Instructions

### 1. Clone the Repository

```sh
git clone <repository-url>
cd Criminal_Tracker_Face_Detection
```

### 2. Create and Activate Virtual Environment

It is recommended to use a virtual environment.

```sh
python -m venv pvenv
# On Windows:
pvenv\Scripts\activate
# On Unix/Mac:
source pvenv/bin/activate
```

### 3. Install Dependencies

```sh
pip install -r requirements.txt
```

**Note:** If `requirements.txt` is missing, install manually:
```sh
pip install django==4.1 mysqlclient deepface opencv-python pillow
```

### 4. Configure Database

- Ensure MySQL is installed and running.
- Create a database named `criminal_tracker_face_detection`.
- Update the database credentials in [`Criminal_Tracker_Face_Detection/settings.py`](Criminal_Tracker_Face_Detection/settings.py) if needed.

```python
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.mysql',
        'NAME': 'criminal_tracker_face_detection',
        'HOST' : 'localhost',
        'USER' : 'root',
        'PASSWORD' : 'root',
        'PORT' : '3306',
    }
}
```

---

## Database Setup

### 1. Make Migrations

```sh
python manage.py makemigrations
```

### 2. Migrate

```sh
python manage.py migrate
```

### 3. Create Superuser (Optional)

```sh
python manage.py createsuperuser
```

---

## Running the Project

```sh
python manage.py runserver
```

- Visit [http://127.0.0.1:8000/](http://127.0.0.1:8000/) for the home page.
- Admin login: [http://127.0.0.1:8000/home-admin-login](http://127.0.0.1:8000/home-admin-login)
- User login: [http://127.0.0.1:8000/home-user-login](http://127.0.0.1:8000/home-user-login)

---

## Usage

### Admin

- **Login**: Username: `admin`, Password: `admin` (default in code, can be changed)
- **Dashboard**: View statistics on police stations, officers, criminals, and crimes.
- **Manage**: Add/edit/delete police stations, officers, criminals, and crime records.

### Police Officer

- **Login**: Use credentials provided by admin.
- **Dashboard**: View profile, search criminals by face, view crime records.

---

## App Details

### adminapp

- Models: `PoliceStationModel`, `PoliceOfficerModel`, `CriminalModel`, `CrimeModel`
- Views: Admin dashboard, CRUD for all entities, authentication

### homeapp

- Views: Home page, about, contact, static content

### userapp

- Views: Officer dashboard, profile, face search, blockchain validation
- Integrates DeepFace for face recognition

---

## Face Recognition & Blockchain

- **Face Recognition**: Uses DeepFace and OpenCV to compare uploaded images with stored criminal profiles.
- **Blockchain**: Each sensitive field (like aadhar, name, etc.) is hashed and stored as a "block" to ensure data integrity. Hashes are verified during validation to detect tampering.

---

## Troubleshooting

- **Table Does Not Exist**: If you see errors like `Table 'criminal_tracker_face_detection.police_station_details' doesn't exist`, run:
  ```sh
  python manage.py makemigrations
  python manage.py migrate
  ```
- **MySQL Connection Issues**: Check your credentials and ensure MySQL server is running.
- **DeepFace/TF Errors**: Ensure you have the correct Python version and all dependencies installed. Use a separate virtual environment if needed.

---

## License

This project is for academic and research purposes. For commercial use, please contact the author.

---

## Credits

- [Django](https://www.djangoproject.com/)
- [DeepFace](https://github.com/serengil/deepface)
- [OpenCV](https://opencv.org/)
