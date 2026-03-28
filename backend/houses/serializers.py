from rest_framework import serializers
from accounts.models import User
from houses.models import House


class HouseSerializer(serializers.ModelSerializer):
    assigned_member_name = serializers.CharField(source="assigned_member.name", read_only=True)
    login_password = serializers.CharField(write_only=True, required=False, min_length=6)

    class Meta:
        model = House
        fields = (
            "id",
            "house_id",
            "owner_name",
            "phone",
            "address",
            "assigned_member",
            "assigned_member_name",
            "yearly_fee",
            "payment_status",
            "payment_date",
            "login_password",
        )
        extra_kwargs = {"login_password": {"write_only": True}}

    def validate_assigned_member(self, value):
        if value and value.houses.exclude(pk=self.instance.pk if self.instance else None).count() >= 40:
            raise serializers.ValidationError("A member can be assigned up to 40 houses.")
        return value

    def validate(self, attrs):
        if self.instance is None and not attrs.get("login_password"):
            raise serializers.ValidationError({"login_password": "Required while creating house login."})
        return attrs

    def create(self, validated_data):
        password = validated_data.pop("login_password", None)
        phone = validated_data["phone"]
        if password:
            user, created = User.objects.get_or_create(phone=phone, defaults={"role": "house"})
            if created:
                user.set_password(password)
                user.save(update_fields=["password"])
            elif user.role != "house":
                raise serializers.ValidationError({"phone": "Phone belongs to non-house user."})
        return super().create(validated_data)
