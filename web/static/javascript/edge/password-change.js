// 密码修改页面专用JS
$(document).ready(function() {
    // 表单验证
    $('form').on('submit', function(e) {
        var newPassword = $('[name="newPassword"]').val();
        var passwordConfirm = $('[name="passwordConfirm"]').val();

        if (newPassword.length < 6 || newPassword.length > 20) {
            e.preventDefault();
            toastr.error('密码长度需在6-20个字符之间');
            return false;
        }

        if (newPassword !== passwordConfirm) {
            e.preventDefault();
            toastr.error('两次输入的密码不一致');
            return false;
        }
    });
});
