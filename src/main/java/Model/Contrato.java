package Model;

import java.time.LocalDateTime;

public class Contrato extends BaseEntity {
    private Inquilino inquilino;
    private LocalDateTime dataIni;
    private LocalDateTime dataTer;
    private LocalDateTime dataRea;
    private float valIni;
    private float valAt;
    private Boolean ativo;

    public Contrato(){
    }
    
    public Contrato(Inquilino inquilino, LocalDateTime dataIni, LocalDateTime dataTer, LocalDateTime dataRea, float valIni, float valAt, Boolean ativo) {
        this.inquilino = inquilino;
        this.dataIni = dataIni;
        this.dataTer = dataTer;
        this.dataRea = dataRea;
        this.valIni = valIni;
        this.valAt = valAt;
        this.ativo = ativo;
    }   

    public Inquilino getInquilino() {
        return inquilino;
    }

    public void setInquilino(Inquilino inquilino) {
        this.inquilino = inquilino;
    }
    
    public LocalDateTime getDataIni() {
        return dataIni;
    }

    public void setDataIni(LocalDateTime dataIni) {
        this.dataIni = dataIni;
    }

    public LocalDateTime getDataTer() {
        return dataTer;
    }

    public void setDataTer(LocalDateTime dataTer) {
        this.dataTer = dataTer;
    }

    public LocalDateTime getDataRea() {
        return dataRea;
    }

    public void setDataRea(LocalDateTime dataRea) {
        this.dataRea = dataRea;
    }

    public float getValIni() {
        return valIni;
    }

    public void setValIni(float valIni) {
        this.valIni = valIni;
    }

    public float getValAt() {
        return valAt;
    }

    public void setValAt(float valAt) {
        this.valAt = valAt;
    }

    public Boolean getAtivo() {
        return ativo;
    }

    public void setAtivo(Boolean ativo) {
        this.ativo = ativo;
    }
}
