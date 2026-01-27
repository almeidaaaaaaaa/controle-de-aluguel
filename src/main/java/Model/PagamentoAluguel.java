package Model;

import java.time.LocalDateTime;

public class PagamentoAluguel extends BaseEntity{
    private Contrato contrato;
    private LocalDateTime mesRef;
    private float val;
    private LocalDateTime dataVenc;
    private LocalDateTime dataPag;
    private boolean pago;

    public PagamentoAluguel(){
    }
    
    public PagamentoAluguel(Contrato contrato, LocalDateTime mesRef, float val, LocalDateTime dataVenc, LocalDateTime dataPag, boolean pago) {
        this.contrato = contrato;
        this.mesRef = mesRef;
        this.val = val;
        this.dataVenc = dataVenc;
        this.dataPag = dataPag;
        this.pago = pago;
    }

    public Contrato getContrato() {
        return contrato;
    }

    public void setContrato(Contrato contrato) {
        this.contrato = contrato;
    }
 
    public LocalDateTime getMesRef() {
        return mesRef;
    }

    public void setMesRef(LocalDateTime mesRef) {
        this.mesRef = mesRef;
    }

    public float getVal() {
        return val;
    }

    public void setVal(float val) {
        this.val = val;
    }

    public LocalDateTime getDataVenc() {
        return dataVenc;
    }

    public void setDataVenc(LocalDateTime dataVenc) {
        this.dataVenc = dataVenc;
    }

    public LocalDateTime getDataPag() {
        return dataPag;
    }

    public void setDataPag(LocalDateTime dataPag) {
        this.dataPag = dataPag;
    }

    public boolean isPago() {
        return pago;
    }

    public void setPago(boolean pago) {
        this.pago = pago;
    }
}
