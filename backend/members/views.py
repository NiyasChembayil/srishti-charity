from django.db.models import Sum
from rest_framework import viewsets, status
from rest_framework.decorators import action
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated
from accounts.permissions import IsAdminRole
from houses.models import House
from payments.models import Payment
from members.models import Member
from members.serializers import MemberSerializer, MemberCreateSerializer


class MemberViewSet(viewsets.ModelViewSet):
    queryset = Member.objects.select_related("user").all()
    serializer_class = MemberSerializer
    permission_classes = [IsAuthenticated]

    def get_permissions(self):
        if self.action in ("create", "update", "partial_update", "destroy", "list"):
            return [IsAuthenticated(), IsAdminRole()]
        return [IsAuthenticated()]

    def create(self, request, *args, **kwargs):
        serializer = MemberCreateSerializer(data=request.data)
        serializer.is_valid(raise_exception=True)
        member = serializer.save()
        return Response(MemberSerializer(member).data, status=status.HTTP_201_CREATED)

    @action(detail=False, methods=["get"])
    def dashboard(self, request):
        if request.user.role == "admin":
            total_members = Member.objects.count()
            total_houses = House.objects.count()
            total_collected = Payment.objects.aggregate(total=Sum("amount"))["total"] or 0
            total_pending = (House.objects.aggregate(total=Sum("yearly_fee"))["total"] or 0) - total_collected
            member_summary = MemberSerializer(Member.objects.all(), many=True).data
            return Response(
                {
                    "role": "admin",
                    "total_members": total_members,
                    "total_houses": total_houses,
                    "total_collected": total_collected,
                    "total_pending": total_pending,
                    "member_summary": member_summary,
                }
            )

        if request.user.role == "member" and hasattr(request.user, "member_profile"):
            m = request.user.member_profile
            houses = m.houses.all()
            return Response(
                {
                    "role": "member",
                    "member_id": m.id,
                    "total_houses": houses.count(),
                    "paid_count": houses.filter(payment_status=True).count(),
                    "unpaid_count": houses.filter(payment_status=False).count(),
                    "total_collection": m.total_collection(),
                    "pending_amount": m.pending_amount(),
                    "money_in_hand": m.money_in_hand(),
                }
            )
        return Response({"detail": "Dashboard not available for this role."}, status=403)
