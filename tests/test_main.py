# -*- coding: utf-8 -*-

def test_ubuntu_os(host):
    """Проверка операционной системы."""
    os_release = host.file("/etc/os-release")
    assert os_release.exists
    assert "Ubuntu" in os_release.content_string


def test_required_packages_installed(host):
    """Проверка наличия необходимых пакетов."""
    packages = [
        "curl",
        "git",
        "wget",
        "htop",
        "vim",
        "openssh-server",
    ]

    for package_name in packages:
        package = host.package(package_name)
        assert package.is_installed, f"Не установлен пакет {package_name}"


def test_ssh_service_running(host):
    """Проверка состояния SSH-сервиса."""
    service = host.service("ssh")
    assert service.is_running
    assert service.is_enabled


def test_python_installed(host):
    """Проверка наличия Python 3."""
    package = host.package("python3")
    assert package.is_installed