FROM python:3.9
WORKDIR /app
#vai fazer uma camada de cache e melhorar a performance as 2 proximas linhas
#pra nao precisar ficar toda hora baixando as bibliotecas
#copiando os requisitos de requisitos.txt antes do codigo
COPY requisitos.txt .
RUN pip install -r requisitos.txt
COPY . .
CMD ["python","app.py"]
