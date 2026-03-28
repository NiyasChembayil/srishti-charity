from django.db import models
from members.models import Member


class House(models.Model):
    house_id = models.CharField(max_length=50, unique=True)
    owner_name = models.CharField(max_length=120)
    phone = models.CharField(max_length=20, unique=True)
    address = models.TextField()
    assigned_member = models.ForeignKey(Member, on_delete=models.SET_NULL, null=True, blank=True, related_name="houses")
    yearly_fee = models.DecimalField(max_digits=10, decimal_places=2)
    payment_status = models.BooleanField(default=False)
    payment_date = models.DateField(null=True, blank=True)

    def __str__(self):
        return f"{self.house_id} - {self.owner_name}"
