Sơ đồ luồng hoạt động (Data flow)
Người dùng click vào link ?lang=jp.

LocaleChangeInterceptor: Luôn nhìn vào URL. Nếu thấy tham số lang, nó sẽ lấy mã ngôn ngữ đó.

LocaleResolver: Nhận mã ngôn ngữ từ Interceptor và lưu vào bộ nhớ.

Thymeleaf: Khi render trang web, nó sẽ nhìn vào mã ngôn ngữ hiện tại để tra cứu từ điển trong file .properties.

Công cụ lưu trữ: CookieLocaleResolver

SessionLocaleResolver sẽ quên sạch ngay khi khách đóng trình duyệt.

CookieLocaleResolver ghi thẳng lựa chọn vào ổ cứng khách hàng, giúp ghi nhớ dài hạn 

Kịch bản: Khách hàng gõ http://localhost:8080/RikkeiMall/?lang=ar 

Kết quả hệ thống xử lý:

Spring MVC tìm file messages_ar.properties -> Không thấy.

Nó tiếp tục tìm file ngôn ngữ mặc định của trình duyệt khách hàng -> Nếu không thấy.

Hệ thống tự động lùi vềfile messages.properties và dùng Locale.ENGLISH đã cấu hình trong Bean localeResolver.

Màn hình hiển thị: Chữ "Welcome to RikkeiMall" xuất hiện mượt mà.