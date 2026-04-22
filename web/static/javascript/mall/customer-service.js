document.addEventListener("DOMContentLoaded", function () {
    const modal = document.getElementById("customer-service-modal");
    const btn = document.getElementById("customer-service-button");
    const span = document.querySelector(".close");
    const faqList = document.getElementById("faq-list");
    const answerBox = document.getElementById("faq-answer");

    // 预设问答数据
    const faqs = [
        { question: "如何下单？", answer: "您可以选择商品后加入购物车并前往结算完成下单。" },
        { question: "如何查看订单状态？", answer: "登录后进入【我的订单】即可查看所有订单信息。" },
        { question: "如何退货？", answer: "请联系客服人员或拨打售后电话进行退货处理。" },
        { question: "支付失败怎么办？", answer: "请检查网络是否正常，或更换支付方式尝试重新支付。" }
    ];

    // 初始化问题列表
    faqs.forEach((item, index) => {
        const li = document.createElement("li");
        li.textContent = item.question;
        li.style.cursor = "pointer";
        li.style.padding = "10px";
        li.style.borderBottom = "1px solid #eee";

        li.addEventListener("click", () => {
            answerBox.innerHTML = `<strong>答：</strong>${item.answer}`;
        });

        faqList.appendChild(li);
    });

    // 打开对话框
    btn.onclick = function () {
        modal.style.display = "block";
    };

    // 关闭对话框
    span.onclick = function () {
        modal.style.display = "none";
        answerBox.innerHTML = "";
    };

    // 点击外部关闭
    window.onclick = function (event) {
        if (event.target === modal) {
            modal.style.display = "none";
            answerBox.innerHTML = "";
        }
    };
});
