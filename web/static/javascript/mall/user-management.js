$(document).ready(function () {
    $('#userTable').DataTable({
        "language": {
            "url": "//cdn.datatables.net/plug-ins/1.13.6/i18n/zh-CN.json"
        },
        "paging": true,
        "searching": true,
        "ordering": true,
        "info": true
    });
});
