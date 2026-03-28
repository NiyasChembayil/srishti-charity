from django.contrib import admin
from django.urls import path, include

urlpatterns = [
    path("admin/", admin.site.urls),
    path("api/accounts/", include("accounts.urls")),
    path("api/members/", include("members.urls")),
    path("api/houses/", include("houses.urls")),
    path("api/payments/", include("payments.urls")),
    path("api/notes/", include("notes.urls")),
]
