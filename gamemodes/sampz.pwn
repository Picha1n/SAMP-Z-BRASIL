
#include <open.mp>

new Fome[MAX_PLAYERS];
new Sede[MAX_PLAYERS];

main()
{
    print("SA-MP Z BRASIL - APOCALIPSE");
}

public OnGameModeInit()
{
    SetGameModeText("SA-MP Z | SURVIVAL");

    AddPlayerClass(0,
        1958.3783, 1343.1572, 15.3746,
        269.1425, 0, 0, 0, 0, 0, 0);

    SetTimer("AtualizarSobrevivencia", 60000, true);

    print("[SA-MP Z] Sistema de sobrevivencia iniciado!");

    return 1;
}

public OnPlayerConnect(playerid)
{
    Fome[playerid] = 100;
    Sede[playerid] = 100;

    SendClientMessage(playerid, 0x00FF00FF,
        "Bem-vindo ao SA-MP Z BRASIL!");

    return 1;
}

public OnPlayerCommandText(playerid, cmdtext[])
{
    if (strcmp(cmdtext, "/status", true) == 0)
    {
        new mensagem[96];

        format(mensagem, sizeof(mensagem),
            "Fome: %d/100 | Sede: %d/100",
            Fome[playerid], Sede[playerid]);

        SendClientMessage(playerid, 0xFFFFFFFF, mensagem);

        return 1;
    }

    return 0;
}

forward AtualizarSobrevivencia();

public AtualizarSobrevivencia()
{
    for (new playerid = 0; playerid < MAX_PLAYERS; playerid++)
    {
        if (!IsPlayerConnected(playerid)) continue;

        if (Fome[playerid] > 0) Fome[playerid]--;
        if (Sede[playerid] > 0) Sede[playerid]--;

        if (Fome[playerid] == 0 || Sede[playerid] == 0)
        {
            new Float:vida;
            GetPlayerHealth(playerid, vida);

            if (vida > 5.0)
                SetPlayerHealth(playerid, vida - 5.0);
            else
                SetPlayerHealth(playerid, 0.0);
        }
    }

    return 1;
}
