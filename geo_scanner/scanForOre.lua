local scanner = peripheral.find("geo_scanner");
local range;
local scantbl = scanner.scan(10);
local searchfor;
print("New Scan \n")
for index, table in pairs(scantbl) do
    local isOre = false;
    for k, v in pairs(table.tags) do
        --print(v,"\n")
        if v == "minecraft:block/c:ores" then
            isOre = true;
            --print(table.name,table.x,table.y,table.z)
        end

    end
    if isOre == true then
        print(table.name,table.x,table.y,table.z,"\n")
    end
    --print(table.name, table.tags)
end
