FROM mcr.microsoft.com/playwright:v1.53.2-jammy
WORKDIR /app
COPY run_tests.sh .
RUN chmod +x run_tests.sh
CMD ["./run_tests.sh"]
