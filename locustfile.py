"""ضغط اشتراكي بأداة Locust.

لا يُنشئ مشتريات ولا حسابات. القراءة وتسجيل الدخول فقط، حتى يبقى القياس على السرعة
ولا تمتلئ قاعدة PostgreSQL.

قبل التشغيل، من PowerShell، انسخ البريد وكلمة المرور من ملف المستخدمون:

    $env:LOCUST_CLIENT_EMAIL="..."
    $env:LOCUST_CLIENT_PASSWORD="..."
    $env:LOCUST_MANAGER_EMAIL="..."
    $env:LOCUST_MANAGER_PASSWORD="..."
    $env:LOCUST_ADMIN_EMAIL="..."
    $env:LOCUST_ADMIN_PASSWORD="..."

الخادم:

    locust -f locustfile.py ApiClient ApiManager ApiAdmin --host http://127.0.0.1:8000

الواجهة:

    locust -f locustfile.py FrontendPages --host http://127.0.0.1:3000

ثم افتح http://localhost:8089
"""

import os

from locust import HttpUser, between, task


def _env(name: str) -> str:
    value = os.environ.get(name, "").strip()
    if not value:
        raise RuntimeError(f"ضع {name} في البيئة قبل تشغيل Locust")
    return value


class _ApiUser(HttpUser):
    abstract = True
    wait_time = between(1, 3)

    email_var = ""
    password_var = ""

    def on_start(self) -> None:
        response = self.client.post(
            "/api/auth/login",
            json={"email": _env(self.email_var), "password": _env(self.password_var)},
            name="POST /api/auth/login",
        )
        response.raise_for_status()
        token = response.json()["access_token"]
        self.headers = {"Authorization": f"Bearer {token}"}
        self.company_id = None

    @task(1)
    def health(self) -> None:
        self.client.get("/api/health", name="GET /api/health")

    @task(2)
    def me(self) -> None:
        self.client.get("/api/auth/me", headers=self.headers, name="GET /api/auth/me")


class ApiClient(_ApiUser):
    """قراءة الزبون: الشركات، الباقات، الاشتراكات، الفواتير، المحفظة."""

    email_var = "LOCUST_CLIENT_EMAIL"
    password_var = "LOCUST_CLIENT_PASSWORD"

    @task(5)
    def companies(self) -> None:
        response = self.client.get("/api/companies", headers=self.headers, name="GET /api/companies")
        if response.status_code != 200:
            return
        rows = response.json()
        if rows:
            self.company_id = rows[0]["id"]

    @task(4)
    def packages(self) -> None:
        if not self.company_id:
            return
        self.client.get(
            f"/api/companies/{self.company_id}/packages",
            headers=self.headers,
            name="GET /api/companies/:id/packages",
        )

    @task(3)
    def subscriptions(self) -> None:
        self.client.get("/api/subscriptions", headers=self.headers, name="GET /api/subscriptions")

    @task(2)
    def invoices(self) -> None:
        self.client.get("/api/invoices", headers=self.headers, name="GET /api/invoices")

    @task(2)
    def wallet(self) -> None:
        self.client.get("/api/wallet", headers=self.headers, name="GET /api/wallet")

    @task(1)
    def banners(self) -> None:
        self.client.get("/api/banners", headers=self.headers, name="GET /api/banners")

    @task(1)
    def towers(self) -> None:
        self.client.get("/api/towers", headers=self.headers, name="GET /api/towers")


class ApiManager(_ApiUser):
    """قراءة موظف الشركة: لوحة الشركة، الباقات، المبيعات."""

    email_var = "LOCUST_MANAGER_EMAIL"
    password_var = "LOCUST_MANAGER_PASSWORD"

    @task(4)
    def company(self) -> None:
        self.client.get("/api/company/me", headers=self.headers, name="GET /api/company/me")

    @task(3)
    def packages(self) -> None:
        self.client.get("/api/company/packages", headers=self.headers, name="GET /api/company/packages")

    @task(2)
    def sales(self) -> None:
        self.client.get("/api/company/reports/sales", headers=self.headers, name="GET /api/company/reports/sales")

    @task(1)
    def clients(self) -> None:
        self.client.get("/api/company/clients", headers=self.headers, name="GET /api/company/clients")


class ApiAdmin(_ApiUser):
    """قراءة مدير المنصة: الأداء، الشركات، الشكاوى."""

    email_var = "LOCUST_ADMIN_EMAIL"
    password_var = "LOCUST_ADMIN_PASSWORD"

    @task(3)
    def performance(self) -> None:
        self.client.get("/api/admin/performance", headers=self.headers, name="GET /api/admin/performance")

    @task(2)
    def companies(self) -> None:
        self.client.get("/api/admin/companies", headers=self.headers, name="GET /api/admin/companies")

    @task(1)
    def complaints(self) -> None:
        self.client.get("/api/admin/complaints", headers=self.headers, name="GET /api/admin/complaints")


class FrontendPages(HttpUser):
    """زمن صفحات الواجهة نفسها، من غير تنفيذ JavaScript داخل المتصفح."""

    wait_time = between(1, 2)

    @task(5)
    def login_page(self) -> None:
        self.client.get("/login", name="GET /login")

    @task(3)
    def register_page(self) -> None:
        self.client.get("/register", name="GET /register")

    @task(2)
    def join_page(self) -> None:
        self.client.get("/join-company", name="GET /join-company")

    @task(3)
    def client_store(self) -> None:
        self.client.get("/client/store", name="GET /client/store")

    @task(2)
    def client_settings(self) -> None:
        self.client.get("/client/settings", name="GET /client/settings")

    @task(2)
    def company_home(self) -> None:
        self.client.get("/company", name="GET /company")

    @task(2)
    def admin_home(self) -> None:
        self.client.get("/admin/companies", name="GET /admin/companies")
