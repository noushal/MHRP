enum E_VEH_OBJECT {
    vehObjectID, // None Menampung ID SQL Vehicle Acc
    vehObjectVehicleIndex, // None mengampung ID SQL Vehicle
    vehObjectType, // None menampung tipe object 
    vehObjectModel, // None menampung model Object 
    vehObjectColor, // None menampung warna object 

    vehObjectText[32], // None menampung Text object
    vehObjectFont[24], // None menampung font object
    vehObjectFontSize, // None menampung size font dari si text 
    vehObjectFontColor, // None menampung warna dari text 

    vehObject, // sebagai STREAMER ID object 
    
    bool:vehObjectExists, // Flagger None status object slot, true jika ada, false jika kosong

    Float:vehObjectPosX, // Coordinate dari object ketika attach ke Vehicle 
    Float:vehObjectPosY, // Coordinate dari object ketika attach ke Vehicle
    Float:vehObjectPosZ, // Coordinate dari object ketika attach ke Vehicle
    Float:vehObjectPosRX, // Coordinate dari object ketika attach ke Vehicle
    Float:vehObjectPosRY, // Coordinate dari object ketika attach ke Vehicle
    Float:vehObjectPosRZ // Coordinate dari object ketika attach ke Vehicle
};
new VehicleObjects[MAX_PRIVATE_VEHICLE][MAX_VEHICLE_OBJECT][E_VEH_OBJECT];