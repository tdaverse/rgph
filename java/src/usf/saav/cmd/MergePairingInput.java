package usf.saav.cmd;

public class MergePairingInput {
    private int[] vertexIds;
    private double[] vertexWeights;
    private int[] edgeOriginIds;
    private int[] edgeDestinationIds;

    public MergePairingInput(int[] vertexIds, double[] vertexWeights, int[] edgeOriginIds, int[] edgeDestinationIds) {
        this.vertexIds = vertexIds;
        this.vertexWeights = vertexWeights;
        this.edgeOriginIds = edgeOriginIds;
        this.edgeDestinationIds = edgeDestinationIds;
    }

    public int[] getVertexIds() {
        return vertexIds;
    }

    public void setVertexIds(int[] vertexIds) {
        this.vertexIds = vertexIds;
    }

    public double[] getVertexWeights() {
        return vertexWeights;
    }

    public void setVertexWeights(double[] vertexWeights) {
        this.vertexWeights = vertexWeights;
    }

    public int[] getEdgeOriginIds() {
        return edgeOriginIds;
    }

    public void setEdgeOriginIds(int[] edgeOriginIds) {
        this.edgeOriginIds = edgeOriginIds;
    }

    public int[] getEdgeDestinationIds() {
        return edgeDestinationIds;
    }

    public void setEdgeDestinationIds(int[] edgeDestinationIds) {
        this.edgeDestinationIds = edgeDestinationIds;
    }
}
