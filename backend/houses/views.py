from rest_framework import viewsets
from rest_framework.permissions import IsAuthenticated
from accounts.permissions import IsAdminRole
from houses.models import House
from houses.serializers import HouseSerializer


class HouseViewSet(viewsets.ModelViewSet):
    queryset = House.objects.select_related("assigned_member", "assigned_member__user").all()
    serializer_class = HouseSerializer
    permission_classes = [IsAuthenticated]
    filterset_fields = ["payment_status", "assigned_member"]
    search_fields = ["house_id", "owner_name", "phone", "address"]

    def get_permissions(self):
        if self.action in ("create", "update", "partial_update", "destroy"):
            return [IsAuthenticated(), IsAdminRole()]
        return [IsAuthenticated()]

    def get_queryset(self):
        qs = super().get_queryset()
        user = self.request.user
        if user.role == "admin":
            return qs
        if user.role == "member" and hasattr(user, "member_profile"):
            return qs.filter(assigned_member=user.member_profile)
        if user.role == "house":
            return qs.filter(phone=user.phone)
        return qs.none()
