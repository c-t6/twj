(function($) {
    $.extend({
        pintuer: {
            tab: function(tab) {
                $(tab).each(function() {
                    var that = $(this);
                    $(that).find('.tab-bar li').on('click', function() {
                        var index = $(this).index();
                        $(this).addClass('active').siblings('li').removeClass('active');
                        $(that).find('.tab-body .tab-item').eq(index).addClass('active').siblings('.tab-item').removeClass('active');
                    });
                });
            }
        }
    });
})(jQuery);
