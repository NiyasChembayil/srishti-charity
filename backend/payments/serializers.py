from datetime import date
from rest_framework import serializers
from houses.models import House
from payments.models import Payment


class PaymentSerializer(serializers.ModelSerializer):
    class Meta:
        model = Payment
        fields = ("id", "house", "member", "amount", "date", "year")
        read_only_fields = ("member",)


class MarkPaymentSerializer(serializers.Serializer):
    house_id = serializers.PrimaryKeyRelatedField(queryset=House.objects.all(), source="house")
    amount = serializers.DecimalField(max_digits=10, decimal_places=2, required=False)
    year = serializers.IntegerField(required=False)

    def validate(self, attrs):
        house = attrs["house"]
        attrs["amount"] = attrs.get("amount", house.yearly_fee)
        attrs["year"] = attrs.get("year", date.today().year)
        return attrs
