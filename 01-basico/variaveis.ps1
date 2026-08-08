# Variáveis e Tipos em PowerShell

# Strings
$nome = "Eduardo"
$saudacao = "Olá, $nome!"
Write-Host $saudacao

# Números
$idade = 30
$pi = 3.14159
Write-Host "Idade: $idade | Pi: $pi"

# Arrays
$frutas = @("Maçã", "Banana", "Laranja", "Uva")
Write-Host "Frutas: $($frutas -join ', ')"
Write-Host "Primeira fruta: $($frutas[0])"
Write-Host "Total: $($frutas.Count)"

# Hashtable (dicionário)
$aluno = @{
    Nome  = "Maria"
    Idade = 25
    Curso = "Programação"
}
Write-Host "Aluno: $($aluno.Nome) - $($aluno.Curso)"

# Tipos
Write-Host "Tipos:"
Write-Host "Nome é: $($nome.GetType().Name)"
Write-Host "Idade é: $($idade.GetType().Name)"
Write-Host "Pi é: $($pi.GetType().Name)"
Write-Host "Frutas é: $($frutas.GetType().Name)"
