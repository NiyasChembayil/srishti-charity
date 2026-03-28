from django.utils import timezone
from rest_framework import viewsets, status
from rest_framework.decorators import action
from rest_framework.permissions import IsAuthenticated
from rest_framework.response import Response
from houses.models import House
from payments.models import Payment
from payments.serializers import PaymentSerializer, MarkPaymentSerializer


class PaymentViewSet(viewsets.ModelViewSet):
    queryset = Payment.objects.select_related("house", "member", "member__user").all()
    serializer_class = PaymentSerializer
    permission_classes = [IsAuthenticated]
    filterset_fields = ["year", "member"]

    def get_queryset(self):
        qs = super().get_queryset()
        user = self.request.user
        if user.role == "admin":
            return qs
        if user.role == "member" and hasattr(user, "member_profile"):
            return qs.filter(member=user.member_profile)
        if user.role == "house":
            return qs.filter(house__phone=user.phone)
        return qs.none()

    def perform_create(self, serializer):
        user = self.request.user
        if user.role == "member" and hasattr(user, "member_profile"):
            serializer.save(member=user.member_profile)
            return
        serializer.save()

    @action(detail=False, methods=["post"])
    def mark_paid(self, request):
        serializer = MarkPaymentSerializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        house = serializer.validated_data["house"]

        if request.user.role == "member":
            if not hasattr(request.user, "member_profile") or house.assigned_member_id != request.user.member_profile.id:
                return Response({"detail": "You can mark only your assigned houses."}, status=403)
            member = request.user.member_profile
        elif request.user.role == "admin":
            if not house.assigned_member:
                return Response({"detail": "Assign member before marking payment."}, status=400)
            member = house.assigned_member
        else:
            return Response({"detail": "Not allowed."}, status=403)

        payment = Payment.objects.create(
            house=house,
            member=member,
            amount=serializer.validated_data["amount"],
            year=serializer.validated_data["year"],
            date=timezone.now().date(),
        )
        return Response(PaymentSerializer(payment).data, status=status.HTTP_201_CREATED)

    @action(detail=False, methods=["get"], url_path="house-history/(?P<house_pk>[^/.]+)")
    def house_history(self, request, house_pk=None):
        house = House.objects.filter(pk=house_pk).first()
        if not house:
            return Response({"detail": "House not found."}, status=404)
        if request.user.role == "house" and house.phone != request.user.phone:
            return Response({"detail": "Not allowed."}, status=403)
        if request.user.role == "member" and hasattr(request.user, "member_profile"):
            if house.assigned_member_id != request.user.member_profile.id:
                return Response({"detail": "Not allowed."}, status=403)
        data = PaymentSerializer(Payment.objects.filter(house=house), many=True).data
        return Response({"house": house.house_id, "history": data})
