(function(window, undefined) {
    var jQuery = function(selector) {
        if (typeof selector === 'string') {
            return new jQuery.fn.init(selector);
        } else if (typeof selector === 'function') {
            if (document.readyState === 'complete' || document.readyState === 'interactive') {
                selector();
            } else {
                document.addEventListener('DOMContentLoaded', selector);
            }
            return;
        }
        return selector;
    };

    jQuery.fn = jQuery.prototype = {
        init: function(selector) {
            if (selector.charAt(0) === '#') {
                this[0] = document.getElementById(selector.substring(1));
            } else if (selector.charAt(0) === '.') {
                var elements = document.getElementsByClassName(selector.substring(1));
                for (var i = 0; i < elements.length; i++) {
                    this[i] = elements[i];
                }
            } else {
                this[0] = document.querySelector(selector);
            }
            this.length = this[0] ? 1 : 0;
            return this;
        },

        val: function(value) {
            if (value !== undefined) {
                for (var i = 0; i < this.length; i++) {
                    if (this[i].value !== undefined) {
                        this[i].value = value;
                    }
                }
                return this;
            }
            return this[0] ? this[0].value : '';
        },

        html: function(content) {
            if (content !== undefined) {
                for (var i = 0; i < this.length; i++) {
                    this[i].innerHTML = content;
                }
                return this;
            }
            return this[0] ? this[0].innerHTML : '';
        },

        text: function(content) {
            if (content !== undefined) {
                for (var i = 0; i < this.length; i++) {
                    this[i].textContent = content;
                }
                return this;
            }
            return this[0] ? this[0].textContent : '';
        },

        attr: function(name, value) {
            if (value !== undefined) {
                for (var i = 0; i < this.length; i++) {
                    this[i].setAttribute(name, value);
                }
                return this;
            }
            return this[0] ? this[0].getAttribute(name) : '';
        },

        on: function(event, handler) {
            for (var i = 0; i < this.length; i++) {
                this[i].addEventListener(event, handler);
            }
            return this;
        },

        ajax: function(options) {
            var xhr = new XMLHttpRequest();
            var method = options.type || 'GET';
            var url = options.url;
            var data = options.data || {};
            var async = options.async !== false;
            var dataType = options.dataType || 'text';
            var success = options.success || function() {};
            var error = options.error || function() {};

            var queryString = '';
            for (var key in data) {
                if (queryString) queryString += '&';
                queryString += encodeURIComponent(key) + '=' + encodeURIComponent(data[key]);
            }

            if (method.toUpperCase() === 'GET' && queryString) {
                url += (url.indexOf('?') > -1 ? '&' : '?') + queryString;
            }

            xhr.open(method, url, async);
            xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');

            xhr.onreadystatechange = function() {
                if (xhr.readyState === 4) {
                    if (xhr.status === 200) {
                        var response = xhr.responseText;
                        if (dataType === 'json') {
                            try {
                                response = JSON.parse(xhr.responseText);
                            } catch (e) {
                                console.error('JSON parse error:', e);
                            }
                        }
                        success(response);
                    } else {
                        error(xhr, xhr.statusText, xhr.status);
                    }
                }
            };

            if (method.toUpperCase() === 'POST' && queryString) {
                xhr.send(queryString);
            } else {
                xhr.send();
            }

            return this;
        }
    };

    window.$ = jQuery;
    window.jQuery = jQuery;
})(window);
