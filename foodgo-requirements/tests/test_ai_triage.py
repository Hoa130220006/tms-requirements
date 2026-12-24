import unittest
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "scripts"))
from ai_issue_triage import classify_local_simulation


class TestAITriage(unittest.TestCase):
    def test_bug_payment_classification(self):
        res = classify_local_simulation(
            "[BUG] Lỗi trừ tiền hai lần khi thanh toán ví MoMo",
            "Crash khi thanh toán ví MoMo"
        )
        self.assertEqual(res["type"], "bug")
        self.assertEqual(res["priority"], "P0-Critical")
        self.assertEqual(res["suggested_assignee"], "dev-payment-an")

    def test_uc_tracking_classification(self):
        res = classify_local_simulation(
            "[UC] Theo dõi tài xế trên bản đồ GPS",
            "Là một khách hàng, tôi muốn xem vị trí tài xế giao hàng"
        )
        self.assertEqual(res["type"], "use-case")
        self.assertEqual(res["suggested_assignee"], "dev-tracking-binh")

    def test_supl_performance_classification(self):
        res = classify_local_simulation(
            "[SUPL] Hiệu năng phản hồi <= 2 giây với 3000 CCU",
            "Đảm bảo hiệu năng giờ cao điểm"
        )
        self.assertEqual(res["type"], "non-functional")
        self.assertEqual(res["suggested_assignee"], "qa-perf-dung")


if __name__ == "__main__":
    unittest.main()
