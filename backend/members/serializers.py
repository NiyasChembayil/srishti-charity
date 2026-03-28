from rest_framework import serializers
from accounts.models import User
from members.models import Member


class MemberSerializer(serializers.ModelSerializer):
    total_collection = serializers.SerializerMethodField()
    pending_amount = serializers.SerializerMethodField()
    money_in_hand = serializers.SerializerMethodField()

    class Meta:
        model = Member
        fields = (
            "id",
            "user",
            "name",
            "phone",
            "area_name",
            "total_collection",
            "pending_amount",
            "money_in_hand",
        )
        read_only_fields = ("user",)

    def get_total_collection(self, obj):
        return obj.total_collection()

    def get_pending_amount(self, obj):
        return obj.pending_amount()

    def get_money_in_hand(self, obj):
        return obj.money_in_hand()


class MemberCreateSerializer(serializers.Serializer):
    name = serializers.CharField(max_length=120)
    phone = serializers.CharField(max_length=20)
    area_name = serializers.CharField(max_length=150)
    password = serializers.CharField(write_only=True, min_length=6)

    def create(self, validated_data):
        user = User.objects.create_user(
            phone=validated_data["phone"],
            password=validated_data["password"],
            role="member",
        )
        return Member.objects.create(
            user=user,
            name=validated_data["name"],
            phone=validated_data["phone"],
            area_name=validated_data["area_name"],
        )
