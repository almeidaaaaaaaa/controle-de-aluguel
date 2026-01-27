package Model;

import java.math.BigDecimal;
import java.time.YearMonth;

public class IndiceIgpm extends BaseEntity {

    private YearMonth mesRef;
    private BigDecimal percent;

    public IndiceIgpm() {
    }

    public IndiceIgpm(YearMonth mesRef, BigDecimal percent) {
        this.mesRef = mesRef;
        this.percent = percent;
    }

    public YearMonth getMesRef() {
        return mesRef;
    }

    public void setMesRef(YearMonth mesRef) {
        this.mesRef = mesRef;
    }

    public BigDecimal getPercent() {
        return percent;
    }

    public void setPercent(BigDecimal percent) {
        this.percent = percent;
    }
}
