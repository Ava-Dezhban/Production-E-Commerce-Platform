# Set your IP once
export REG_IP="192.168.80.133"

# Loop through and push all 6
for s in frontend api-gateway auth-service product-service order-service notification-service; do
    echo "Uploading $s to registry..."
    docker tag shopstream/$s:1.0.0 $REG_IP:5000/shopstream/$s:1.0.0
    docker push $REG_IP:5000/shopstream/$s:1.0.0
done
