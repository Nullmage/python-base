import pytest

from python_base import hello, main


def test_hello() -> None:
    assert hello() == "Hello from python-base!"


def test_main(capsys: pytest.CaptureFixture[str]) -> None:
    main()
    assert capsys.readouterr().out == "Hello from python-base!\n"
