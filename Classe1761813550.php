<?php

class Pessoa 
{
    private $nome;
    private $idade;
    private $dados = [];

    public function __construct($nome = '', $idade = 0) 
    {
        $this->nome = $nome;
        $this->idade = $idade;
    }

    public function __get($atributo) 
    {
        if (property_exists($this, $atributo)) {
            return $this->$atributo;
        } elseif (array_key_exists($atributo, $this->dados)) {
            return $this->dados[$atributo];
        }
        return null;
    }

    public function __set($atributo, $valor) 
    {
        if (property_exists($this, $atributo)) {
            $this->$atributo = $valor;
        } else {
            $this->dados[$atributo] = $valor;
        }
    }

    public function __isset($atributo) 
    {
        return isset($this->$atributo) || isset($this->dados[$atributo]);
    }

    public function __unset($atributo) 
    {
        if (property_exists($this, $atributo)) {
            unset($this->$atributo);
        } else {
            unset($this->dados[$atributo]);
        }
    }

    public function __toString() 
    {
        return "Pessoa: {$this->nome}, Idade: {$this->idade}";
    }

    public function __invoke($mensagem) 
    {
        return "Objeto invocado com a mensagem: $mensagem";
    }

    public function __call($metodo, $argumentos) 
    {
        return "Método '$metodo' chamado com argumentos: " . implode(', ', $argumentos);
    }

    public static function __callStatic($metodo, $argumentos) 
    {
        return "Método estático '$metodo' chamado com argumentos: " . implode(', ', $argumentos);
    }

    public function __sleep() 
    {
        return ['nome', 'idade'];
    }

    public function __wakeup() 
    {
        // Executado após unserialize
        if (!isset($this->dados)) {
            $this->dados = [];
        }
    }

    public function __clone() 
    {
        // Executado quando o objeto é clonado
        $this->dados = $this->dados; // Cópia superficial
    }
}

// Exemplo de uso:
$pessoa = new Pessoa("João", 30);
echo $pessoa . "\n";

$pessoa->profissao = "Engenheiro";
echo $pessoa->profissao . "\n";

echo $pessoa("Teste de invocação") . "\n";

echo $pessoa->metodoInexistente("arg1", "arg2") . "\n";