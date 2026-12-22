from django.contrib.auth.models import AbstractUser
from django.db import models


class CustomUser(AbstractUser):
    """
    نموذج المستخدم المخصص.

    نحتفظ باسم المستخدم username داخليًا،
    ونستخدم البريد الإلكتروني لتسجيل الدخول.
    """

    email = models.EmailField(
        unique=True,
        verbose_name="Email Address"
    )

    USERNAME_FIELD = "email"
    REQUIRED_FIELDS = ["username"]

    def __str__(self):
        return self.email
