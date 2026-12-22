from rest_framework import serializers
from .models import Category


class CategorySerializer(serializers.ModelSerializer):
    """
    تحويل بيانات التصنيف بين Django و JSON.
    """

    class Meta:
        model = Category
        fields = ["id", "name"]
        read_only_fields = ["id"]
