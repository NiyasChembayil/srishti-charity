from django.urls import path, include
from rest_framework.routers import DefaultRouter
from houses.views import HouseViewSet

router = DefaultRouter()
router.register("", HouseViewSet, basename="houses")

urlpatterns = [
    path("", include(router.urls)),
]
