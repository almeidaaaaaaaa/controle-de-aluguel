package Model;

public class TipoConta extends BaseEntity{
    private String nome;
    
    public TipoConta(){
    }
    
    public TipoConta(String nome) {
        this.nome = nome;
    }
    
    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }
}
