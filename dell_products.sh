#!/bin/bash
# Dell's Show - Inventory Display

# Sample Dell products data
declare -A products=(
    ["XPS 13"]="Ultrabook|999|10"
    ["Alienware m15"]="Gaming Laptop|1999|5" 
    ["Precision 3450"]="Workstation|1299|8"
    ["Inspiron 15"]="Budget Laptop|599|15"
)

# Display header
printf "%-15s %-15s %-10s %s\n" "Model" "Type" "Price" "Stock"
echo "----------------------------------------"

# Show all products
for model in "${!products[@]}"; do
    IFS='|' read -r type price stock <<< "${products[$model]}"
    printf "%-15s %-15s \$%-9s %s\n" "$model" "$type" "$price" "$stock"
done

# Total calculation
total_stock=0
total_value=0

for details in "${products[@]}"; do
    IFS='|' read -r _ price stock <<< "$details"
    total_stock=$((total_stock + stock))
    total_value=$((total_value + (price * stock)))
done

echo "----------------------------------------"
echo "Total Stock: $total_stock"
echo "Total Inventory Value: \$$total_value"
