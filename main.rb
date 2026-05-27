
class SerVivo
    attr_accessor :nome, :dano, :vida

    def initialize(nome, dano, vida)
        @nome = nome
        @vida = vida
        @dano = dano
    end

    def atacar(outro)
        outro.vida -= @dano
        puts "#{outro.nome} Recebeu #{dano} de dano de #{@nome}"
    end
end

class Zumbi < SerVivo
    def initialize (nome, dano, vida)
        super(nome, dano, vida)

    end
end

class Mago < SerVivo
    def initialize (nome, dano, vida, mana)
        super(nome, dano, vida)
        @mana = mana
    end

    def magoatk(loco)
    
        loco.vida -= dano
        loco.dano -= 5
        puts "#{loco.nome} Atacou #{@nome} e deu #{@dano} pontos de dano e diminuiu a vida de #{@nome} em 5 pontos"
    end
end

p1 = SerVivo.new("Gabludo", 20, 90)
p2 = SerVivo.new("Leonardo", 20, 100)
p3 = SerVivo.new("Laura", 10, 200)
#Ao p1 atacar p2 se transforma em "outro" e recebe o metodo
p1.atacar (p2)
mago = Mago.new("Carlos", 33, 60, 50)
mago.magoatk (p3) 