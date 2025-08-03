FROM httpd:2.4

# คัดลอกไฟล์กำหนดค่า Apache
COPY apache-config.conf /usr/local/apache2/conf/extra/httpd-vhosts.conf

# เปิดใช้งาน Virtual Host
RUN echo "Include /usr/local/apache2/conf/extra/httpd-vhosts.conf" >> /usr/local/apache2/conf/httpd.conf

# คัดลอกไฟล์เว็บและตั้งสิทธิ์
COPY . /usr/local/apache2/htdocs/
RUN chmod -R 755 /usr/local/apache2/htdocs && \
    chown -R root:root /usr/local/apache2/htdocs
