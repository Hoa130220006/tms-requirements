#!/usr/bin/env python3
"""
AI Issue Triage Script cho hệ thống RM FoodGo (Bài 3 - Mục 5.8).
- Nếu có biến môi trường OPENAI_API_KEY, gọi OpenAI Chat Completions API.
- Nếu không có API key (chế độ mô phỏng offline/demo), dùng bộ phân loại rule + lịch sử issue.
"""
import argparse
import json
import os
import urllib.request

# Lịch sử phân công các issue trước đây để gợi ý assignee
ISSUE_HISTORY = [
    {"keywords": ["hiệu năng", "tải", "giây", "bảo mật", "uptime", "ccu", "mã hóa"], "assignee": "qa-perf-dung"},
    {"keywords": ["thanh toán", "ví", "momo", "vnpay", "payment", "hoàn tiền"], "assignee": "dev-payment-an"},
    {"keywords": ["giao hàng", "tài xế", "gps", "bản đồ", "tracking", "shipper"], "assignee": "dev-tracking-binh"},
    {"keywords": ["tìm kiếm", "món ăn", "giỏ hàng", "đặt món", "menu", "nhà hàng"], "assignee": "ba-order-chi"},
]


def classify_with_openai(title: str, body: str, api_key: str) -> dict:
    prompt = (
        "Phân tích GitHub Issue dưới đây của dự án FoodGo (đặt đồ ăn trực tuyến). "
        "Trả về DUY NHẤT một JSON object với các trường: "
        "type (một trong: feature, use-case, bug, non-functional), "
        "priority (một trong: P0-Critical, P1-High, P2-Medium, P3-Low), "
        "suggested_assignee (chọn từ: dev-payment-an, dev-tracking-binh, ba-order-chi, qa-perf-dung), "
        "reason (giải thích ngắn gọn bằng tiếng Việt).\n\n"
        f"Title: {title}\nBody: {body}"
    )
    payload = json.dumps({
        "model": "gpt-4o-mini",
        "response_format": {"type": "json_object"},
        "messages": [{"role": "user", "content": prompt}],
        "temperature": 0.1,
    }).encode("utf-8")

    req = urllib.request.Request(
        "https://api.openai.com/v1/chat/completions",
        data=payload,
        headers={
            "Authorization": f"Bearer {api_key}",
            "Content-Type": "application/json",
        },
        method="POST",
    )
    with urllib.request.urlopen(req, timeout=20) as resp:
        data = json.loads(resp.read().decode("utf-8"))
        return json.loads(data["choices"][0]["message"]["content"])


def classify_local_simulation(title: str, body: str) -> dict:
    text = f"{title} {body}".lower()

    # 1. Phân loại type
    if any(k in text for k in ["[bug]", "lỗi", "crash", "không hoạt động", "sai tiền", "exception"]):
        issue_type = "bug"
    elif any(k in text for k in ["[supl]", "phản hồi", "giây", "uptime", "bảo mật", "ccu", "mã hóa", "hiệu năng"]):
        issue_type = "non-functional"
    elif any(k in text for k in ["[uc]", "là một", "tôi muốn", "user story", "ca sử dụng"]):
        issue_type = "use-case"
    else:
        issue_type = "feature"

    # 2. Gợi ý priority
    if any(k in text for k in ["thanh toán", "crash", "mất dữ liệu", "bảo mật", "không thể đặt", "blocker"]):
        priority = "P0-Critical"
    elif any(k in text for k in ["đặt món", "giỏ hàng", "tracking", "gps", "theo dõi", "hiệu năng", "2 giây", "1.5 giây", "99.9%"]):
        priority = "P1-High"
    elif any(k in text for k in ["đánh giá", "khuyến mãi", "voucher", "lịch sử"]):
        priority = "P2-Medium"
    else:
        priority = "P3-Low"

    # 3. Gợi ý assignee dựa trên lịch sử issue
    suggested_assignee = "ba-order-chi"
    matched_domain = "nghiệp vụ đặt món chung"
    for record in ISSUE_HISTORY:
        hits = [kw for kw in record["keywords"] if kw in text]
        if hits:
            suggested_assignee = record["assignee"]
            matched_domain = f"lịch sử xử lý từ khóa {', '.join(hits)}"
            break

    return {
        "mode": "local-ai-simulation",
        "title": title,
        "type": issue_type,
        "priority": priority,
        "suggested_assignee": suggested_assignee,
        "reason": f"Phân loại '{issue_type}' với mức '{priority}'; gợi ý @{suggested_assignee} dựa trên {matched_domain}.",
    }


def main():
    parser = argparse.ArgumentParser(description="AI Issue Triage cho FoodGo RM")
    parser.add_argument("--title", help="Tiêu đề issue")
    parser.add_argument("--body", default="", help="Nội dung issue")
    parser.add_argument("--demo-file", help="File JSON chứa danh sách issue mẫu để chạy demo")
    parser.add_argument("--output", help="Đường dẫn file JSON xuất kết quả")
    args = parser.parse_args()

    api_key = os.environ.get("OPENAI_API_KEY", "").strip()

    if args.demo_file:
        with open(args.demo_file, "r", encoding="utf-8") as f:
            issues = json.load(f)
        results = []
        for idx, item in enumerate(issues, 1):
            res = (
                classify_with_openai(item["title"], item["body"], api_key)
                if api_key
                else classify_local_simulation(item["title"], item["body"])
            )
            res["issue_id"] = item.get("id", f"DEMO-{idx}")
            results.append(res)
        output_text = json.dumps(results, ensure_ascii=False, indent=2)
    else:
        res = (
            classify_with_openai(args.title or "", args.body, api_key)
            if api_key
            else classify_local_simulation(args.title or "", args.body)
        )
        output_text = json.dumps(res, ensure_ascii=False, indent=2)

    if args.output:
        with open(args.output, "w", encoding="utf-8") as f:
            f.write(output_text)
    print(output_text)


if __name__ == "__main__":
    main()
