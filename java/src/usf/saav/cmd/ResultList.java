package usf.saav.cmd;
import java.util.*;

public class ResultList {

    List<String> pTypes;
    List<String> vTypes;
    List<Double> pValues;
    List<Double> vValues;
    List<Double> pRealValues;
    List<Double> vRealValues;
    List<Integer> pGlobalIDs;
    List<Integer> vGlobalIDs;

    public ResultList() {
        pTypes = new ArrayList<>();
        vTypes = new ArrayList<>();
        pValues = new ArrayList<>();
        vValues = new ArrayList<>();
        pRealValues = new ArrayList<>();
        vRealValues = new ArrayList<>();
        pGlobalIDs = new ArrayList<>();
        vGlobalIDs = new ArrayList<>();
    }

    public List<String> getpTypes() {
        return pTypes;
    }
    public void setpTypes(List<String> pTypes) {
        this.pTypes = pTypes;
    }

    public List<String> getvTypes() {
        return vTypes;
    }
    public void setvTypes(List<String> vTypes) {
        this.vTypes = vTypes;
    }

    public List<Double> getpValues() {
        return pValues;
    }

    public void setpValues(List<Double> pValues) {
        this.pValues = pValues;
    }

    public List<Double> getvValues() {
        return vValues;
    }

    public void setvValues(List<Double> vValues) {
        this.vValues = vValues;
    }

    public List<Double> getpRealValues() {
        return pRealValues;
    }

    public void setpRealValues(List<Double> pRealValues) {
        this.pRealValues = pRealValues;
    }

    public List<Double> getvRealValues() {
        return vRealValues;
    }

    public void setvRealValues(List<Double> vRealValues) {
        this.vRealValues = vRealValues;
    }

    public List<Integer> getpGlobalIDs() {
        return pGlobalIDs;
    }

    public void setpGlobalIDs(List<Integer> pGlobalIDs) {
        this.pGlobalIDs = pGlobalIDs;
    }

    public List<Integer> getvGlobalIDs() {
        return vGlobalIDs;
    }

    public void setvGlobalIDs(List<Integer> vGlobalIDs) {
        this.vGlobalIDs = vGlobalIDs;
    }
}
