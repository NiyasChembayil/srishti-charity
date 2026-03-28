from rest_framework import serializers
from notes.models import Note


class NoteSerializer(serializers.ModelSerializer):
    created_by_phone = serializers.CharField(source="created_by.phone", read_only=True)

    class Meta:
        model = Note
        fields = ("id", "house", "created_by", "created_by_phone", "text", "created_at")
        read_only_fields = ("created_by",)
