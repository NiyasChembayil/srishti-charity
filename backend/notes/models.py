from django.conf import settings
from django.db import models
from houses.models import House


class Note(models.Model):
    house = models.ForeignKey(House, on_delete=models.CASCADE, related_name="notes")
    created_by = models.ForeignKey(settings.AUTH_USER_MODEL, on_delete=models.CASCADE, related_name="created_notes")
    text = models.TextField()
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-created_at"]

    def __str__(self):
        return f"Note for {self.house.house_id}"
