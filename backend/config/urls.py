from django.contrib import admin
from django.urls import path, include


urlpatterns = [
    path("admin/", admin.site.urls),

    # Authentication API
    path("api/Auth/", include("accounts.urls")),

    # Categories API
    path("api/Categories/", include("categories.urls")),

    # Products API
    path("api/Products/", include("products.urls")),
]
