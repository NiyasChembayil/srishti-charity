from django.db import models
from django.utils import timezone
from houses.models import House
from members.models import Member


class Payment(models.Model):
    house = models.ForeignKey(House, on_delete=models.CASCADE, related_name="payments")
    member = models.ForeignKey(Member, on_delete=models.CASCADE, related_name="payments")
    amount = models.DecimalField(max_digits=10, decimal_places=2)
    date = models.DateField(default=timezone.now)
    year = models.PositiveIntegerField()

    class Meta:
        unique_together = ("house", "year")
        ordering = ["-date"]

    def __str__(self):
        return f"{self.house.house_id} - {self.amount} ({self.year})"

    def save(self, *args, **kwargs):
        creating = self.pk is None
        super().save(*args, **kwargs)
        if creating:
            self.house.payment_status = True
            self.house.payment_date = self.date
            self.house.save(update_fields=["payment_status", "payment_date"])
