from django.db import models
from categories.models import Category


class Product(models.Model):
    """
    نموذج المنتج.

    كل منتج ينتمي إلى تصنيف واحد،
    ويمكن للتصنيف أن يحتوي على عدة منتجات.
    """

    name = models.CharField(
        max_length=100,
        verbose_name="Product Name"
    )

    description = models.CharField(
        max_length=500,
        blank=True,
        verbose_name="Description"
    )

    price = models.DecimalField(
        max_digits=11,
        decimal_places=2,
        verbose_name="Price"
    )

    stock_quantity = models.PositiveIntegerField(
        default=0,
        verbose_name="Stock Quantity"
    )

    category = models.ForeignKey(
        Category,
        on_delete=models.PROTECT,
        related_name="products",
        verbose_name="Category"
    )

    class Meta:
        ordering = ["id"]
        verbose_name = "Product"
        verbose_name_plural = "Products"

    def __str__(self):
        return self.name
