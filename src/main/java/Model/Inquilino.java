package Model;

public class Inquilino extends BaseEntity{

    private String nome;
    private String cpf;
    private String tel;
    private String email;

    public Inquilino() {
    }
    
    public Inquilino(String nome, String cpf, String tel, String email) {
        this.nome = nome;
        this.cpf = cpf;
        this.tel = tel;
        this.email = email;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getCpf() {
        return cpf;
    }

    public void setCpf(String cpf) {
        this.cpf = cpf;
    }

    public String getTel() {
        return tel;
    }

    public void setTel(String tel) {
        this.tel = tel;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }
}
    
 