"""
Create default demo users + sample house (idempotent).

Run after migrate:
  python manage.py seed_demo

Override via environment variables (optional):
  DEMO_ADMIN_PHONE, DEMO_ADMIN_PASSWORD
  DEMO_MEMBER_PHONE, DEMO_MEMBER_PASSWORD, DEMO_MEMBER_NAME, DEMO_MEMBER_AREA
  DEMO_HOUSE_PHONE, DEMO_HOUSE_PASSWORD, DEMO_HOUSE_ID, DEMO_HOUSE_OWNER, DEMO_HOUSE_ADDRESS, DEMO_HOUSE_FEE
"""

import os

from django.core.management.base import BaseCommand

from accounts.models import User
from houses.models import House
from members.models import Member


def _env(key: str, default: str) -> str:
    return os.environ.get(key, default).strip()


class Command(BaseCommand):
    help = "Seed demo admin, member, and house login (safe to run multiple times)."

    def handle(self, *args, **options):
        admin_phone = _env("DEMO_ADMIN_PHONE", "9990001111")
        admin_pass = _env("DEMO_ADMIN_PASSWORD", "Admin@12345")

        member_phone = _env("DEMO_MEMBER_PHONE", "9990002222")
        member_pass = _env("DEMO_MEMBER_PASSWORD", "Member@12345")
        member_name = _env("DEMO_MEMBER_NAME", "Demo Member")
        member_area = _env("DEMO_MEMBER_AREA", "Demo Area")

        house_phone = _env("DEMO_HOUSE_PHONE", "9990003333")
        house_pass = _env("DEMO_HOUSE_PASSWORD", "House@12345")
        house_id = _env("DEMO_HOUSE_ID", "H-DEMO-001")
        owner_name = _env("DEMO_HOUSE_OWNER", "Demo House Owner")
        address = _env("DEMO_HOUSE_ADDRESS", "Demo Street, Ward 1")
        fee = _env("DEMO_HOUSE_FEE", "1500.00")

        admin, created = User.objects.get_or_create(
            phone=admin_phone,
            defaults={"role": "admin", "is_staff": True, "is_superuser": True},
        )
        if created:
            admin.set_password(admin_pass)
            admin.save()
            self.stdout.write(self.style.SUCCESS(f"Created admin: {admin_phone}"))
        else:
            admin.role = "admin"
            admin.is_staff = True
            admin.is_superuser = True
            admin.set_password(admin_pass)
            admin.save()
            self.stdout.write(self.style.WARNING(f"Reset admin password: {admin_phone}"))

        member_user, mu_created = User.objects.get_or_create(
            phone=member_phone,
            defaults={"role": "member"},
        )
        if mu_created:
            member_user.set_password(member_pass)
            member_user.save()
        else:
            member_user.role = "member"
            member_user.set_password(member_pass)
            member_user.save()

        member, m_created = Member.objects.get_or_create(
            phone=member_phone,
            defaults={
                "user": member_user,
                "name": member_name,
                "area_name": member_area,
            },
        )
        if not m_created:
            member.user = member_user
            member.name = member_name
            member.area_name = member_area
            member.save()
        self.stdout.write(self.style.SUCCESS(f"Member ready: {member_phone} (profile id={member.id})"))

        house_user, hu_created = User.objects.get_or_create(
            phone=house_phone,
            defaults={"role": "house"},
        )
        if hu_created:
            house_user.set_password(house_pass)
            house_user.save()
        else:
            house_user.role = "house"
            house_user.set_password(house_pass)
            house_user.save()

        house, h_created = House.objects.get_or_create(
            house_id=house_id,
            defaults={
                "owner_name": owner_name,
                "phone": house_phone,
                "address": address,
                "assigned_member": member,
                "yearly_fee": fee,
                "payment_status": False,
            },
        )
        if not h_created:
            house.owner_name = owner_name
            house.phone = house_phone
            house.address = address
            house.assigned_member = member
            house.yearly_fee = fee
            house.save()
        self.stdout.write(self.style.SUCCESS(f"House ready: {house_id} owner login {house_phone}"))

        self.stdout.write("")
        self.stdout.write(self.style.SUCCESS("--- Demo credentials (phone / password) ---"))
        self.stdout.write(f"Admin:  {admin_phone} / {admin_pass}")
        self.stdout.write(f"Member: {member_phone} / {member_pass}")
        self.stdout.write(f"House:  {house_phone} / {house_pass}")
        self.stdout.write("")
        self.stdout.write("Flutter: set lib/core/app_config.dart base URL to http://127.0.0.1:8000/api")
