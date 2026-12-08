
#include <open.mp>

main()
{
    print("==================================");
    print("       SA-MP Z BRASIL");
    print("       MUNDO APOCALIPTICO");
    print("==================================");
}

public OnGameModeInit()
{
    SetGameModeText("SA-MP Z | SURVIVAL");

    // Local inicial dos sobreviventes
    AddPlayerClass(
        0,
        1958.3783, 1343.1572, 15.3746,
        269.1425,
        0, 0, 0, 0, 0, 0
    );

    print("[SA-MP Z] Mundo iniciado!");
    print("[SA-MP Z] Sobreviventes aguardados...");

    return 1;
}

public OnPlayerConnect(playerid)
{
    SendClientMessage(
        playerid,
        0x00FF00FF,
        "SA-MP Z BRASIL: Sobreviva ao apocalipse!"
    );

    return 1;
}
