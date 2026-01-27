package Model;

import java.time.LocalDateTime;

public class Conta extends BaseEntity{
    private Contrato contrato;
    private TipoConta tipoConta;
    private LocalDateTime mesReferencia;
    private boolean pago;
    
    public Conta(){
    }
    
    public Conta(Contrato contrato, TipoConta tipoConta, LocalDateTime mesReferencia, boolean pago) {
         this.contrato = contrato;
         this.tipoConta = tipoConta;
         this.mesReferencia = mesReferencia;
         this.pago = pago;
    }
    
    public Contrato getContrato() {
        return contrato;
    }

    public void setContrato(Contrato contrato) {
        this.contrato = contrato;
    }

    public TipoConta getTipoConta() {
        return tipoConta;
    }

    public void setTipoConta(TipoConta tipoConta) {
        this.tipoConta = tipoConta;
    }

    public LocalDateTime getMesReferencia() {
        return mesReferencia;
    }

    public void setMesReferencia(LocalDateTime mesReferencia) {
        this.mesReferencia = mesReferencia;
    }

    public boolean isPago() {
        return pago;
    }

    public void setPago(boolean pago) {
        this.pago = pago;
    }

}
