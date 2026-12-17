import os
import pytest
import testinfra


@pytest.fixture(scope="session")
def host():
    hostname = os.environ.get("TEST_HOST", "10.18.130.54")
    user = os.environ.get("SSH_USER", "ubuntu")
    port = os.environ.get("SSH_PORT", "22")

    connection = (
        f"paramiko://{user}@{hostname}:{port}"
    )

    return testinfra.get_host(connection)