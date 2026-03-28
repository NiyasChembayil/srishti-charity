from django.conf import settings
from django.db import models
from django.db.models import Sum


class Member(models.Model):
    user = models.OneToOneField(settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name="member_profile")
    name = models.CharField(max_length=120)
    phone = models.CharField(max_length=20, unique=True)
    area_name = models.CharField(max_length=150)

    def __str__(self):
        return f"{self.name} - {self.area_name}"

    def total_collection(self):
        return self.payments.aggregate(total=Sum("amount"))["total"] or 0

    def pending_amount(self):
        total_due = self.houses.aggregate(total=Sum("yearly_fee"))["total"] or 0
        return total_due - self.total_collection()

    def money_in_hand(self):
        return self.total_collection()
