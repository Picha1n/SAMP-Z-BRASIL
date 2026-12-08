
#include <open.mp>

// ========================================
// SA-MP Z BRASIL - APOCALIPSE
// Sistema inicial de sobrevivencia
// ========================================

#define COR_VERDE 0x00FF00FF
#define COR_AZUL  0x00AAFFFF
#define COR_BRANCA 0xFFFFFFFF

new Fome[MAX_PLAYERS];
new Sede[MAX_PLAYERS];

// ========================================
// INICIALIZACAO
// ========================================

main()
{
    print("==================================");
    print("       SA-MP Z BRASIL");
    print("       APOCALIPSE ZUMBI");
    print("==================================");
}

// ========================================
// INICIO DO MODO DE JOGO
// ========================================

public OnGameModeInit()
{
    SetGameModeText("SA-MP Z | SURVIVAL");

    AddPlayerClass(
        0,
        1958.3783, 1343.1572, 15.3746,
        269.1425,
        0, 0, 0, 0, 0, 0
    );

    SetTimer("AtualizarSobrevivencia", 60000, true);

    print("[SA-MP Z] Mundo iniciado!");
    print("[SA-MP Z] Sistema de sobrevivencia carregado!");

    return 1;
}

// ========================================
// ENTRADA DO JOGADOR
// ========================================

public OnPlayerConnect(playerid)
{
    Fome[playerid] = 100;
    Sede[playerid] = 100;

    SendClientMessage(
        playerid,
        COR_VERDE,
        "Bem-vindo ao SA-MP Z BRASIL!"
    );

    SendClientMessage(
        playerid,
        COR_BRANCA,
        "Sobreviva, encontre recursos e cuidado com os zumbis!"
    );

    return 1;
}

// ========================================
// COMANDOS DO JOGADOR
// ========================================

public OnPlayerCommandText(playerid, cmdtext[])
{
    // CONSULTAR STATUS

    if (strcmp(cmdtext, "/status", true) == 0)
    {
        new mensagem[100];

        format(
            mensagem,
            sizeof(mensagem),
            "Fome: %d/100 | Sede: %d/100",
            Fome[playerid],
            Sede[playerid]
        );

        SendClientMessage(playerid, COR_BRANCA, mensagem);

        return 1;
    }

    // COMER

    if (strcmp(cmdtext, "/comer", true) == 0)
    {
        Fome[playerid] += 30;

        if (Fome[playerid] > 100)
            Fome[playerid] = 100;

        SendClientMessage(
            playerid,
            COR_VERDE,
            "Voce comeu e recuperou sua fome!"
        );

        return 1;
    }

    // BEBER AGUA

    if (strcmp(cmdtext, "/beber", true) == 0)
    {
        Sede[playerid] += 30;

        if (Sede[playerid] > 100)
            Sede[playerid] = 100;

        SendClientMessage(
            playerid,
            COR_AZUL,
            "Voce bebeu agua e recuperou sua sede!"
        );

        return 1;
    }

    return 0;
}

// ========================================
// ATUALIZACAO DA SOBREVIVENCIA
// ========================================

forward AtualizarSobrevivencia();

public AtualizarSobrevivencia()
{
    for (new playerid = 0; playerid < MAX_PLAYERS; playerid++)
    {
        if (!IsPlayerConnected(playerid))
            continue;

        if (Fome[playerid] > 0)
            Fome[playerid]--;

        if (Sede[playerid] > 0)
            Sede[playerid]--;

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
