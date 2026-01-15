FROM python:3.9

WORKDIR /app

COPY requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt

COPY reverse_complement.py /app/ 

ENTRYPOINT ["python", "reverse_complement.py"]
CMD ["AACCTTGG"]

