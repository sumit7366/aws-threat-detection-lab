import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "lambda"))


def test_lambda_module_imports():
    import isolate_instance

    assert callable(isolate_instance.lambda_handler)


def test_missing_instance_event_is_ignored(monkeypatch):
    import isolate_instance

    result = isolate_instance.lambda_handler({"detail": {}}, None)

    assert result["status"] == "ignored"
