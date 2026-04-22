<%@ page pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="curPage" value="${empty param.page ? 1 : param.page}" scope="request"/>
<div class="pager-container">
    <div class="page-info"></div>
    <nav class="pager-body">
        <ul class="pagination justify-content-center">
            <li class="page-item" onclick="gotoPage(${curPage > 1 ? curPage - 1 : 1})">
                <a class="page-link">上一页</a>
            </li>
            <c:forEach begin="1" end="${param.totalPage}" var="page">
                <li class="page-item ${curPage == page ? 'active':'' }"
                    onclick="gotoPage(${page})">
                    <a class="page-link">${page }</a>
                </li>
            </c:forEach>
            <li class="page-item"
                onclick="gotoPage(${curPage < param.totalPage ? curPage + 1 : param.totalPage})">
                <a class="page-link">下一页</a>
            </li>
        </ul>
    </nav>
</div>