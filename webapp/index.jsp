<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Electricity Bill Calculator</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 20px;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            min-height: 100vh;
        }

        .container {
            max-width: 700px;
            margin: auto;
        }

        .card {
            background: white;
            padding: 30px;
            border-radius: 18px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        h1 {
            text-align: center;
            color: #333;
        }

        .subtitle {
            text-align: center;
            color: #666;
            margin-bottom: 30px;
        }

        label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
        }

        input {
            width: 100%;
            padding: 13px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 16px;
            margin-bottom: 20px;
        }

        button {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 8px;
            background: #667eea;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        button:hover {
            background: #5568d9;
        }

        .result {
            margin-top: 25px;
            padding: 20px;
            background: #f2f4ff;
            border-radius: 10px;
            text-align: center;
        }

        .amount {
            font-size: 30px;
            font-weight: bold;
            color: #667eea;
        }

        table {
            width: 100%;
            margin-top: 25px;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: #667eea;
            color: white;
        }

        @media (max-width: 600px) {

            .card {
                padding: 20px;
            }

            h1 {
                font-size: 25px;
            }

            th, td {
                font-size: 13px;
                padding: 8px;
            }

        }

    </style>

</head>

<body>

<div class="container">

<div class="card">

    <h1>⚡ Electricity Bill Calculator</h1>

    <p class="subtitle">
        Calculate your electricity bill using JSP
    </p>

    <form method="post">

        <label>Customer Name</label>

        <input type="text"
               name="customerName"
               placeholder="Enter customer name"
               required>

        <label>Units Consumed</label>

        <input type="number"
               name="units"
               placeholder="Enter units consumed"
               min="0"
               required>

        <button type="submit">
            Calculate Bill
        </button>

    </form>

<%

    String customerName = request.getParameter("customerName");
    String unitsText = request.getParameter("units");

    if (unitsText != null && !unitsText.isEmpty()) {

        double units = Double.parseDouble(unitsText);
        double bill = 0;

        if (units <= 50) {

            bill = units * 3.50;

        } else if (units <= 150) {

            bill = (50 * 3.50)
                 + ((units - 50) * 4.00);

        } else if (units <= 250) {

            bill = (50 * 3.50)
                 + (100 * 4.00)
                 + ((units - 150) * 5.20);

        } else {

            bill = (50 * 3.50)
                 + (100 * 4.00)
                 + (100 * 5.20)
                 + ((units - 250) * 6.50);
        }

%>

    <div class="result">

        <h2>Bill Details</h2>

        <p>
            <strong>Customer Name:</strong>
            <%= customerName %>
        </p>

        <p>
            <strong>Units Consumed:</strong>
            <%= units %> Units
        </p>

        <p>Total Electricity Bill</p>

        <div class="amount">
            ₹<%= String.format("%.2f", bill) %>
        </div>

    </div>

<%
    }
%>

    <table>

        <tr>
            <th>Units</th>
            <th>Rate</th>
        </tr>

        <tr>
            <td>First 50</td>
            <td>₹3.50/unit</td>
        </tr>

        <tr>
            <td>51 - 150</td>
            <td>₹4.00/unit</td>
        </tr>

        <tr>
            <td>151 - 250</td>
            <td>₹5.20/unit</td>
        </tr>

        <tr>
            <td>Above 250</td>
            <td>₹6.50/unit</td>
        </tr>

    </table>

</div>

</div>

</body>
</html>