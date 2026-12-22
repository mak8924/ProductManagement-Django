from django.db import models


class Category(models.Model):
    """
    نموذج التصنيف.

    يحتوي كل تصنيف على اسم، ويمكن أن يرتبط
    بعدة منتجات.
    """

    name = models.CharField(
        max_length=100,
        unique=True,
        verbose_name="Category Name"
    )

    class Meta:
        ordering = ["id"]
        verbose_name = "Category"
        verbose_name_plural = "Categories"

    def __str__(self):
        return self.name
