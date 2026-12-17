import os
import requests


def test_nginx_package_installed(host):
    package = host.package("nginx")
    assert package.is_installed


def test_nginx_service_running(host):
    service = host.service("nginx")
    assert service.is_running


def test_nginx_enabled_at_boot(host):
    service = host.service("nginx")
    assert service.is_enabled


def test_nginx_configuration_valid(host):
    result = host.run("nginx -t")
    assert result.rc == 0


def test_index_page_exists(host):
    file = host.file("/var/www/html/index.html")
    assert file.exists
    assert file.is_file
    assert file.user == "www-data"


def test_web_page_returns_http_200():
    address = os.environ.get("TEST_HOST", "10.18.130.54")
    response = requests.get(
        f"http://{address}/",
        timeout=10,
    )

    assert response.status_code == 200
    assert "weber-devops" in response.text
    assert "Статус: OK" in response.text