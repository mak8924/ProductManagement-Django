from rest_framework import generics

from .models import Product
from .serializers import ProductSerializer


class ProductListCreateView(generics.ListCreateAPIView):
    """
    عرض جميع المنتجات وإضافة منتج جديد.
    """

    queryset = Product.objects.select_related("category").all()
    serializer_class = ProductSerializer


class ProductDetailView(generics.RetrieveUpdateDestroyAPIView):
    """
    عرض منتج واحد وتعديله وحذفه.
    """

    queryset = Product.objects.select_related("category").all()
    serializer_class = ProductSerializer
