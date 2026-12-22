import os
from pathlib import Path
from datetime import timedelta

import dj_database_url


# المسار الأساسي لمجلد backend
BASE_DIR = Path(__file__).resolve().parent.parent


# ==========================================
# إعدادات البيئة والأمان
# ==========================================

# مفتاح التطوير المحلي فقط.
# في Render سنضع مفتاحاً سرياً جديداً في Environment Variables.
SECRET_KEY = os.environ.get(
    "SECRET_KEY",
    "django-insecure-local-development-only-change-before-deployment"
)

# تشغيل وضع Debug محلياً وإيقافه في الإنتاج.
DEBUG = os.environ.get("DEBUG", "True").lower() == "true"

# أسماء النطاقات المسموح لها بالوصول إلى Django.
ALLOWED_HOSTS = [
    host.strip()
    for host in os.environ.get(
        "ALLOWED_HOSTS",
        "localhost,127.0.0.1"
    ).split(",")
    if host.strip()
]

# إضافة نطاق Render تلقائياً عند توفره.
RENDER_EXTERNAL_HOSTNAME = os.environ.get("RENDER_EXTERNAL_HOSTNAME")

if RENDER_EXTERNAL_HOSTNAME:
    ALLOWED_HOSTS.append(RENDER_EXTERNAL_HOSTNAME)


# ==========================================
# التطبيقات المثبتة
# ==========================================

INSTALLED_APPS = [
    # تطبيقات Django الأساسية
    "django.contrib.admin",
    "django.contrib.auth",
    "django.contrib.contenttypes",
    "django.contrib.sessions",
    "django.contrib.messages",
    "django.contrib.staticfiles",

    # مكتبات REST API
    "rest_framework",
    "rest_framework_simplejwt",
    "corsheaders",

    # تطبيقات المشروع
    "accounts",
    "categories",
    "products",
]


# ==========================================
# Middleware
# ==========================================

MIDDLEWARE = [
    "django.middleware.security.SecurityMiddleware",

    # تقديم الملفات الثابتة باستخدام WhiteNoise
    "whitenoise.middleware.WhiteNoiseMiddleware",

    "django.contrib.sessions.middleware.SessionMiddleware",
    "corsheaders.middleware.CorsMiddleware",
    "django.middleware.common.CommonMiddleware",
    "django.middleware.csrf.CsrfViewMiddleware",
    "django.contrib.auth.middleware.AuthenticationMiddleware",
    "django.contrib.messages.middleware.MessageMiddleware",
    "django.middleware.clickjacking.XFrameOptionsMiddleware",
]


ROOT_URLCONF = "config.urls"


# ==========================================
# إعدادات القوالب
# ==========================================

TEMPLATES = [
    {
        "BACKEND": "django.template.backends.django.DjangoTemplates",
        "DIRS": [],
        "APP_DIRS": True,
        "OPTIONS": {
            "context_processors": [
                "django.template.context_processors.request",
                "django.contrib.auth.context_processors.auth",
                "django.contrib.messages.context_processors.messages",
            ],
        },
    },
]


WSGI_APPLICATION = "config.wsgi.application"


# ==========================================
# إعدادات قاعدة البيانات
# ==========================================

# محلياً: SQLite.
# في Render: PostgreSQL من خلال DATABASE_URL.

DATABASE_URL = os.environ.get("DATABASE_URL")

if DATABASE_URL:
    DATABASES = {
        "default": dj_database_url.parse(
            DATABASE_URL,
            conn_max_age=600,
            ssl_require=not DEBUG,
        )
    }
else:
    DATABASES = {
        "default": {
            "ENGINE": "django.db.backends.sqlite3",
            "NAME": BASE_DIR / "db.sqlite3",
        }
    }


# ==========================================
# نموذج المستخدم المخصص
# ==========================================

AUTH_USER_MODEL = "accounts.CustomUser"


# ==========================================
# إعدادات كلمات المرور
# ==========================================

AUTH_PASSWORD_VALIDATORS = [
    {
        "NAME": "django.contrib.auth.password_validation.MinimumLengthValidator",
        "OPTIONS": {
            "min_length": 6,
        },
    },
]


# ==========================================
# إعدادات Django REST Framework
# ==========================================

REST_FRAMEWORK = {
    "DEFAULT_AUTHENTICATION_CLASSES": [
        "rest_framework_simplejwt.authentication.JWTAuthentication",
    ],
    "DEFAULT_PERMISSION_CLASSES": [
        "rest_framework.permissions.IsAuthenticated",
    ],
}


# ==========================================
# إعدادات JWT
# ==========================================

SIMPLE_JWT = {
    "ACCESS_TOKEN_LIFETIME": timedelta(hours=1),
    "AUTH_HEADER_TYPES": ("Bearer",),
}


# ==========================================
# إعدادات CORS
# ==========================================

# السماح بجميع المصادر محلياً فقط.
CORS_ALLOW_ALL_ORIGINS = DEBUG

# في الإنتاج يمكن تحديد المصادر المسموح بها من متغير البيئة.
CORS_ALLOWED_ORIGINS = [
    origin.strip()
    for origin in os.environ.get("CORS_ALLOWED_ORIGINS", "").split(",")
    if origin.strip()
]


# ==========================================
# اللغة والتوقيت
# ==========================================

LANGUAGE_CODE = "en-us"
TIME_ZONE = "UTC"

USE_I18N = True
USE_TZ = True


# ==========================================
# الملفات الثابتة
# ==========================================

STATIC_URL = "/static/"
STATIC_ROOT = BASE_DIR / "staticfiles"

# ضغط الملفات الثابتة وتخزينها بكفاءة
STORAGES = {
    "default": {
        "BACKEND": "django.core.files.storage.FileSystemStorage",
    },
    "staticfiles": {
        "BACKEND": "whitenoise.storage.CompressedManifestStaticFilesStorage",
    },
}


# ==========================================
# إعداد البريد الإلكتروني
# ==========================================

EMAIL_BACKEND = "django.core.mail.backends.console.EmailBackend"


# ==========================================
# إعدادات الإنتاج خلف HTTPS
# ==========================================

if not DEBUG:
    SECURE_PROXY_SSL_HEADER = ("HTTP_X_FORWARDED_PROTO", "https")
    SECURE_SSL_REDIRECT = True
    SESSION_COOKIE_SECURE = True
    CSRF_COOKIE_SECURE = True


# ==========================================
# نوع المفتاح الأساسي الافتراضي
# ==========================================

DEFAULT_AUTO_FIELD = "django.db.models.BigAutoField"
