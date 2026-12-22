from rest_framework import serializers

from .models import Product
from categories.serializers import CategorySerializer
from categories.models import Category


class ProductSerializer(serializers.ModelSerializer):
    """
    تحويل بيانات المنتج بين Django و JSON.

    نستخدم أسماء camelCase لتتوافق مع Flutter.
    """

    stockQuantity = serializers.IntegerField(
        source="stock_quantity"
    )

    categoryId = serializers.PrimaryKeyRelatedField(
        source="category",
        queryset=Category.objects.all()
    )

    categoryName = serializers.CharField(
        source="category.name",
        read_only=True
    )

    category = CategorySerializer(read_only=True)

    class Meta:
        model = Product
        fields = [
            "id",
            "name",
            "description",
            "price",
            "stockQuantity",
            "categoryId",
            "categoryName",
            "category",
        ]
        read_only_fields = [
            "id",
            "categoryName",
            "category",
        ]
