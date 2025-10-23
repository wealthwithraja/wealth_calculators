# 💰 SIP Calculator: ₹1 Crore by Age 50

This is a simple HTML + JavaScript tool that calculates the monthly SIP required to reach ₹1 crore by age 50, based on your current age and expected annual return.

## 🚀 How It Works

- Enter your current age (between 18 and 49)
- Choose your expected annual return (default: 12%)
- Click **Calculate** to see how much you need to invest monthly

## 📄 Code Preview

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>SIP Calculator for ₹1 Crore by Age 50</title>
  <style>
    body { font-family: Arial, sans-serif; margin: 40px; }
    label, input, button { margin: 10px 0; display: block; }
    .result { margin-top: 20px; font-weight: bold; }
  </style>
</head>
<body>
  <h1>SIP Calculator: ₹1 Crore by Age 50</h1>
  <label for="age">Your Current Age:</label>
  <input type="number" id="age" min="18" max="49" value="30">

  <label for="rate">Expected Annual Return (%):</label>
  <input type="number" id="rate" min="1" max="20" value="12">

  <button onclick="calculateSIP()">Calculate Monthly SIP</button>

  <div class="result" id="output"></div>

  <script>
    function calculateSIP() {
      const age = parseInt(document.getElementById('age').value);
      const rate = parseFloat(document.getElementById('rate').value);
      const years = 50 - age;

      if (years <= 0) {
        document.getElementById('output').innerText = "Target age must be greater than current age.";
        return;
      }

      const monthlyRate = rate / 100 / 12;
      const months = years * 12;
      const targetCorpus = 10000000; // ₹1 crore

      const factor = ((Math.pow(1 + monthlyRate, months) - 1) / monthlyRate) * (1 + monthlyRate);
      const sip = targetCorpus / factor;

      document.getElementById('output').innerText =
        `To reach ₹1 crore by age 50, you need to invest ₹${sip.toFixed(0)} per month for ${years} years.`;
    }
  </script>
</body>
</html>
