<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- ===== Funds ===== -->
<div class="broker-card">
    <h3 class="broker-subtitle">Funds Summary</h3>

    <table class="broker-table compact">
        <thead>
        <tr>
            <th>Cash</th>
            <th>Pay In</th>
            <th>Pay Out</th>
            <th>Turnover Limit</th>
        </tr>
        </thead>
        <tbody>
        <tr>
            <td>&#8377; ${funds['cash']}</td>
            <td>&#8377; ${funds['payin']}</td>
            <td>&#8377; ${funds['payout']}</td>
            <td>&#8377; ${funds['turnoverlmt']}</td>
        </tr>
        </tbody>
    </table>
</div>

<!-- ===== Holdings ===== -->
<div class="broker-card">
    <h3 class="broker-subtitle">Holdings</h3>

    <c:if test="${empty holdings}">
        <p class="broker-empty">No holdings available</p>
    </c:if>

    <c:if test="${not empty holdings}">
        <div class="table-scroll">
            <table class="broker-table">
                <thead>
                <tr>
                    <th>Company</th>
                    <th>Exchange</th>
                    <th>Symbol</th>
                    <th>Qty</th>
                    <th>Buy Price</th>
                    <th>LTP</th>
                </tr>
                </thead>
                <tbody>

                <c:forEach var="h" items="${holdings}">
                    <c:forEach var="sym" items="${h['exch_tsym']}">
                        <tr>
                            <td class="text-left">${sym['cname']}</td>
                            <td>${sym['exch']}</td>
                            <td>${sym['tsym']}</td>
                            <td>${h['holdqty']}</td>
                            <td>&#8377; ${h['upldprc']}</td>
                            <td class="${h['c'] >= h['upldprc'] ? 'profit' : 'loss'}">
                                &#8377; ${h['c']}
                            </td>
                        </tr>
                    </c:forEach>
                </c:forEach>

                </tbody>
            </table>
        </div>
    </c:if>
</div>
