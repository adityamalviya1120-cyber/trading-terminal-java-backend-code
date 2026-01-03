<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2>ALL BROKER</h2>

<!-- ================= FUNDS ================= -->

<h2>Funds Summary</h2>

<c:if test="${not empty funds}">
    <table border="1" cellpadding="8">
        <tr>
            <th>Cash</th>
            <th>Pay In</th>
            <th>Pay Out</th>
            <th>Turnover Limit</th>
        </tr>
        <tr>
            <td>${funds['cash']}</td>
            <td>${funds['payin']}</td>
            <td>${funds['payout']}</td>
            <td>${funds['turnoverlmt']}</td>
        </tr>
    </table>
</c:if>

<c:if test="${empty funds}">
    <p>No fund data available</p>
</c:if>

<!-- ================= HOLDINGS ================= -->

<h2>Holdings</h2>

<c:if test="${empty holdings}">
    <p>No holdings available</p>
</c:if>

<c:if test="${not empty holdings}">
    <table border="1" cellpadding="8" width="100%">
        <tr>
            <th>Company</th>
            <th>Exchange</th>
            <th>Symbol</th>
            <th>Qty</th>
            <th>Buy Price</th>
            <th>Current Price</th>
        </tr>

        <c:forEach var="h" items="${holdings}">
            <c:forEach var="sym" items="${h['exch_tsym']}">
                <tr>
                    <td>${sym['cname']}</td>
                    <td>${sym['exch']}</td>
                    <td>${sym['tsym']}</td>
                    <td>${h['holdqty']}</td>
                    <td>${h['upldprc']}</td>
                    <td>${h['c']}</td>
                </tr>
            </c:forEach>
        </c:forEach>
    </table>
</c:if>

<!-- ================= POSITIONS ================= -->

<h2>Positions</h2>

<c:if test="${empty positions}">
    <p>No open positions</p>
</c:if>
