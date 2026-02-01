require("dotenv").config();
const express = require("express");
const bodyParser = require("body-parser");
const { stkPush } = require("./mpesa");

const app = express();

// ✅ Middleware (VERY IMPORTANT)
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: true }));

// ===============================
// STK PUSH ENDPOINT
// ===============================
app.post("/api/mpesa/stk-push", async (req, res) => {
  try {
    const { phone, amount } = req.body;

    // ✅ Validate request body
    if (!phone || !amount) {
      return res.status(400).json({
        success: false,
        message: "Phone and amount are required",
      });
    }

    // Optional: normalize phone number (2547XXXXXXXX)
    let formattedPhone = phone.toString();
    if (formattedPhone.startsWith("0")) {
      formattedPhone = "254" + formattedPhone.substring(1);
    }

    const response = await stkPush(formattedPhone, amount);

    return res.json({
      success: true,
      message: "STK push sent",
      data: response,
    });

  } catch (error) {
    console.error("❌ STK PUSH ERROR:", error.response?.data || error.message);

    return res.status(500).json({
      success: false,
      message: "Failed to send STK push",
      error: error.response?.data || error.message,
    });
  }
});

// ===============================
// MPESA CALLBACK ENDPOINT
// ===============================
app.post("/api/mpesa/callback", (req, res) => {
  console.log("📩 MPesa Callback Received:");
  console.log(JSON.stringify(req.body, null, 2));

  const callback = req.body?.Body?.stkCallback;

  if (!callback) {
    console.log("⚠️ Invalid callback structure");
    return res.json({ ResultCode: 0, ResultDesc: "Accepted" });
  }

  const { ResultCode, ResultDesc, CallbackMetadata } = callback;

  if (ResultCode === 0) {
    // ✅ Payment successful
    const items = CallbackMetadata.Item;

    const amount = items.find(i => i.Name === "Amount")?.Value;
    const receipt = items.find(i => i.Name === "MpesaReceiptNumber")?.Value;
    const phone = items.find(i => i.Name === "PhoneNumber")?.Value;

    console.log("✅ PAYMENT SUCCESSFUL:", {
      amount,
      receipt,
      phone,
    });

    // TODO:
    // - Save payment to DB
    // - Update tenant balance
    // - Generate receipt

  } else {
    console.log("❌ PAYMENT FAILED:", ResultDesc);
  }

  // ✅ MUST always return 200 OK
  res.json({ ResultCode: 0, ResultDesc: "Accepted" });
});

// ===============================
// START SERVER
// ===============================
const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
  console.log(`🚀 MPesa backend running on port ${PORT}`);
});
