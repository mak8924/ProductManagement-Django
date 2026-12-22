from django.db.models import ProtectedError
from rest_framework import generics, status
from rest_framework.response import Response

from .models import Category
from .serializers import CategorySerializer


class CategoryListCreateView(generics.ListCreateAPIView):
    """
    عرض جميع التصنيفات وإضافة تصنيف جديد.
    """

    queryset = Category.objects.all()
    serializer_class = CategorySerializer

    def create(self, request, *args, **kwargs):
        name = request.data.get("name", "")

        # التحقق من عدم تكرار اسم التصنيف.
        if Category.objects.filter(name__iexact=name).exists():
            return Response(
                {"message": "Category name already exists."},
                status=status.HTTP_409_CONFLICT
            )

        return super().create(request, *args, **kwargs)


class CategoryDetailView(generics.RetrieveUpdateDestroyAPIView):
    """
    عرض تصنيف واحد وتعديله وحذفه.
    """

    queryset = Category.objects.all()
    serializer_class = CategorySerializer

    def update(self, request, *args, **kwargs):
        category = self.get_object()
        name = request.data.get("name", "")

        # منع تكرار الاسم مع استثناء التصنيف الحالي.
        duplicate = Category.objects.filter(
            name__iexact=name
        ).exclude(id=category.id).exists()

        if duplicate:
            return Response(
                {"message": "Category name already exists."},
                status=status.HTTP_409_CONFLICT
            )

        return super().update(request, *args, **kwargs)

    def destroy(self, request, *args, **kwargs):
        category = self.get_object()

        # لا نسمح بحذف تصنيف مرتبط بمنتجات.
        if category.products.exists():
            return Response(
                {"message": "Cannot delete a category that has products."},
                status=status.HTTP_400_BAD_REQUEST
            )

        return super().destroy(request, *args, **kwargs)
