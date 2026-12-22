FROM nginx:alpine
LABEL student.roll="240529" app="finpay-gateway-240529"
# config/gateway.json is deliberately NOT copied into the web root
RUN echo "FinPay-Gateway OK - Roll 240529" > /usr/share/nginx/html/index.html
EXPOSE 80
