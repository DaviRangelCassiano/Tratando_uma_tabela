import re

with open('C:\\Projetos\\Amostra_Planilha.csv', 'r+', encoding ='utf-8') as f:
    print('Lendo arquivo...')
    texto = f.read()

    print('Buscando datas correspondentes...')
    texto = re.sub(r'(\d{2})/(\d{2})/(\d{4})', r'\3-\2-\1', texto)

    print('Buscando números correspondentes...')
    def inteiro_para_decimal(match):
        valor = match.group(0)
        return str(float(valor.strip('%')) / 100)

    texto = re.sub(r'\d+%', inteiro_para_decimal, texto)

    print('Alterando arquivo...')
    f.seek(0)
    f.write(texto)
    f.truncate()

print('Concluído')