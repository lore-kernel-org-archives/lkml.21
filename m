Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178996;
	b=asqSaf7znwF9DGJvzUQzlyNHLBu8cHSrvhDQYtjdbGvUweikl9oI0idAsFzsAjROdl3L
	 AMFI8674g0+2YDjtNgwdUqmT+e6h3IO4ZhDvzI0BRmtW3VNJw6z+YGH1LkuprL7JoJxtE
	 8IxcRW1qWn0XB4s0zZ5CXCqOFVobpEQxrC4W0g2fXdt9Ox8jD2XoBeSG96LjkA4SjMvKn
	 h2mzs2UWvpAMKR0s4Y8t4yXS/WYJP/+BAFegkzthbO6M/2nXqvbB90UO8gPIpe6YcdWJ2
	 uhVv8e+o1K2nQ+CPknXVfHfTiGsqFv0wB8bXTDzoT23SKdiA1Sb0xbDRt9KfLwBv+hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178996;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=meXtanY51CNPQ3Sj/PvDsNOhGQ7+BYpHx5+IvyU1JuU=;
	b=fvJUpbgbIIdhGU3KQukUEfzIXWxJ4QnW4n8taq2ZKv+cbjMV2XAZMLfWE5T3EgPoJe5c
	 lCC+IOYb9IaK8Twm2z6IA+Q7dHBQHGbAXiaiJAwESypnQn7VzYm+bAk0vwxFamJDT7Fts
	 Pgx4kvaSWS6QmFhPjdXr+cfDOKBBJQvy39RPak5qcPUAEoAaL7cLI/ZFutnjDLHwXpzkH
	 YeyVVmbnyq6EBn4wV2+ZZuX6KD4LZuGouIIQTxoq9er5/3gOQGWBDVcLhYRaRtDaPt08X
	 UgVHKnHDA6OwvdlIdbL8RjEL/eepONPmK+HmtUXa9vF037KVqXsSg720LXCjt4WkgAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=YBNPDZeb;
	arc=none smtp.remote-ip=66.163.188.147
Received: from sonic303-21.consmr.mail.ne1.yahoo.com (sonic303-21.consmr.mail.ne1.yahoo.com [66.163.188.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BFD606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29BFD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=YBNPDZeb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797178995; bh=meXtanY51CNPQ3Sj/PvDsNOhGQ7+BYpHx5+IvyU1JuU=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=YBNPDZebXov+D8RAvxzfyi0y0TMD1oAJqX0q3fJ95Txij3yro2euHBtFRqn4ZR23E0mFHa+qenK
 1L2HujgWAeF2bhnovrmzvjtkxNzeYVj4ytskMKjgHmyEKA2kqeYx7CO9jfCcQbpvXCdj9da4q7VDN
 zm01VA0evBZ0VWS3tLKyhq/TErA3Y/B4CRG+jbAc1m2L5DsOEuzN93KI0Tolc3pITiCAqAry05oy1
 sL1oLOfFvw4Cfs5hFwifyLsARFtB0gOLa0wVJLnP7kfx0Th6hUSO95Hnt0oA4w/W9gRD1hoyjB7n4
 2GauUF3nI6QkYtfLaQxbO3oPgxv8AKiT9jMw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797178995; bh=7ZlwWm8ByCC+KgosZXXmdH4g5LV5+KKGgUKm9bKBArS=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=SwzTuJJ9zPkM8uFTg3rD+QW9UmZ
 LZ3dH4n8/0dUtoMfyt22kS+YohmvkElSOFUX3H2aEDGw/2hIIhnz6KyAhK4ICRrrVfhMIYBzeZy0f
 4h7xdUzR/8Gp9xuDSuNBmo9R1IwXL64B8ZJy0NeivgTFEGGce1E7Jnj9rPhsSo1nGDYG3GUaJBAOX
 nkld+SF639tUmjtsdeR285qUBtWifiDgCQ5n9aIddP40slXmkXmW2dLLuWKoTs5S8RTB72JGUdYH8
 5lu5n5x9p07X5GPWTu4dWG+Ae2NMSQ9FbWbJjUPH+TN3N+H43BfUESsQ4cxdWzYy+q73yAMT39X0p
 qgL7ZdA==
X-YMail-OSG: seaUzYgVM1kWu_tkHLH8xYm6I6IFVc6IGZZjiShSkjcH2I1hcvnNvWf1MaxIyfR
 Ja13bq5qoakcTc9rWT.nzLb160rZWrPiP6kuzkWqWKGTnHDageOiuoHGD8zyXhnd1OUnwfjO_UDu
 rirJBNV3Vzu.LpBFz_pl_NuQ9tHXReRdwxc58.M_5NQ732HTRLg5pNzD8fQgYqTITxLgtk4wTYYW
 ms8XmUtbyCiErgcXAZw3iss73MX2v2eH3mwo3No1BTdtcoSjQLHnwgXn3OZEYq4_Z1NXuPD5GFXF
 YboXFW0y8RlVB4pduT4QppikX5UnDX6.hDAWuOQHqCN2EtWMwLLX3JjKQtTsZmvszTObDnQbpf8p
 FMYCKQGltunkx0xiEpeCfuxt1aR_gBSCYxOieMv9zr2aKGjEY7MmDwkmiZhxLGIO62LTLnio.tdX
 FZFib1qYwz7EdbfoI.lY7NbA.FGreuIQp6XYCbGK.P.KmWlgY2TeH_47a2Pg9WqMIwdG6LKjhV7f
 lUJAX.EsUfne8grgTmjgh0RKUPoT.wbO4HZoDhxPRGWe1sMBCgzcQGIZxYoU2OE3nhFeiRjIPWLx
 VMVotLO0ZaMpx3cVKBVI70RwOSHhm9M5Vsu0XRGyBSZSr1B4G.PRZnhxmiV5.rMKGaPMcdbUHl1V
 jEWRn7asgUJ7QMHmFBPlhc6aakKOQ720WlmsXZkou.vQj24jQCIxxPsbcRpTzMebbCUU_YB9U8zS
 Rw3KJZFDetmOpQ3exYNEIDfpJsNAzV1kcC9lFqrQ99WTEPfmnvj44gA.a7hnCRsU.YwjF0Kw3U_E
 g0FsRN0w9of4HUdnxRW4KnoR1HkBCrwXGcj1syJsxgUIfpqcYT0FmVsUxZsBr33d7AyCdSFHsQzI
 lNMXfY0N0O58PUiD2dvM53vH0mp43_H1x1Budsr78SrsHTdBbI.Cj8QGYBzrIQKdCqsPhpAufRL2
 DfwbnUPVD.EOM8TY4Rj6nPdJkV_8uQofqzi6ABI5F4iy.JgwCxai4CYgH1aqXi3260awOeorWChn
 Jk96AP3ZHVe_6C14TCZnbl4bbsFjL1VVX2YvFkNt4cGjReDqVhfAu.CLaWmim5lFr.dasfos_Cvv
 fwUhxnvHT8XiPecX86tt38_LMdd3qNS2qvQs2r9eku3k05M1Dxoow_GKOtIOmakn331KwDgJDSm.
 UU8WqtLF4dVlzd9P3SUdtaT_8RRfu7z6ubC4UzckpjtmttaIatHT3U.y73QEnbMYzPu6zgF3LJjP
 FKLQfniWVl97kTgsC7ZtTxUeFAk1iEfXB..qp_RVXOMBY9nF57qhxCeeHFbNuyauKxdat11ArTK5
 jr1M9YE7WOAWNd_9QuQjAxXOdW1X.gHDssBaKE_oW4SQOx0vBITMXcAkwmuWko9uHvjO514gQ8Pr
 _T262zz3WY_NLqtIn72uw.Lt47URqirTYA_ayphmnn4.eGEDNZhjV6UoYIwrDil1H_CFNZiHqZSI
 gTbFYBtlp_GQnDdyrJvWSZHCAGE3Ilo3u8WewcW4rC177ucw12WUVZjM4aUX4OGU2UYy5alT88IZ
 Ez4aL8V5zJdA.EuxkTvBHp1P3IM14CwdZMFUDfWfcPVByaWz.MRhzRwgEU5iFbC5zOPBfiXSlUl1
 Cp1SbQYUq88VlxwQGzLeh82GZ3sZspVWk7WjzdAV2nGxKNRYp4G1HlL11ioIZs.UdnR_9NE2ddre
 QHNuup.OuOsd8iB0PU5ZCrWAhEOiXWBg1PRsaHt4KQQxcK3GLVJcd6IsV0jVi8CRPPVLG9.0PxuQ
 fPJ27Wsb1qJKDgtH65L5joMW6pifAFgUulzGPVc_TV7srxyg8pv4epru68Sc4qUTkfk_1H38SvKe
 44hPoeEHDy8oIa3unP_QrcqbBLTs6ecUm18jDrNgfpCXPr.u3PUjIkHpuZufF5K6nKq6.XzXrCoA
 fxGQFnhFHJaKNt4pqNnPMV75jLDLjkLifKBg5b8d7V805WwYyCsvZr7JcYytEPOU94HtvyyMvIXE
 iVVM3w56gNWVVhWKawHfKQUJvOOfqwO9IWjDeE81SAKMGZPUvgrW7E3mofz7UPEKuKe_BebfC3u7
 llcGK3NcC0cE1ZcZZCwz.YFo7ykZTT7fZVju.tEnQYhjd1SM3tfDooCIkZ3ELSOD2s5QXxrBc9px
 Vpm5biz837XJfhiylW19K_O7csLrr3J9gax08DdUf_SRiI3lAUoT.9yjvT1UOAX.hY1LcGgGeKc8
 71MB4JvCZiXGQT.yjI0j3l.BB6AEM6aUo3lC1SSb._a3aW2DIZAFKExYPgRXrykkIizv3HEd.UQG
 ra.mzaje1p0sI81cJ2TknDNzt8IFsvJqDP6kZIYw6eAxyv5.jF9g0
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: fde58ea7-7ae9-41a8-9f10-fa7003e086d7
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:23:15 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 7266be8ca227ba113abdfd34ea72fa0c;
          Sun, 13 Dec 2026 16:23:10 +0000 (UTC)
Message-ID: <e84831c7-96a4-4410-956b-27012342bd7f@yahoo.com>
Date: Sun, 13 Dec 2026 17:23:07 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH net-next v25 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
Content-Language: pl
In-Reply-To: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Add enum rtl8365mb_family and struct rtl8365mb_family_info, which holds
the data shared by all chips of one family: the family id and the init
jam table. Fold rtl8365mb_init_jam_common into the family C init jam
table (renamed to rtl8365mb_c_init_jam) and drop the separate common
jam loop from rtl8365mb_switch_init(), as family D does not use these
writes. struct rtl8365mb_chip_info now points to the family info through
a family_info member, and all existing chips use the RTL8365MB_FAMILY_C
instance. rtl8365mb_get_family_info() and rtl8365mb_is_d() are declared
in a new rtl8365mb.h so that the VLAN code can use them too.

The available ports of a chip are already described by port_mask in
struct rtl8365mb_chip_info, so the family info does not carry a port
count.

RTL8365MB_FAMILY_D is defined here but no chip uses it yet; it is
needed by the following patches, which add family D handling for chips
whose register layout differs from the existing ones.

No functional change.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8365mb.h      | 28 ++++++++++
 drivers/net/dsa/realtek/rtl8365mb_main.c | 71 ++++++++++++------------
 2 files changed, 62 insertions(+), 37 deletions(-)
 create mode 100644 drivers/net/dsa/realtek/rtl8365mb.h

diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
new file mode 100644
index 0000000..7b0c710
--- /dev/null
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _RTL8365MB_H
+#define _RTL8365MB_H
+
+#include "realtek.h"
+
+enum rtl8365mb_family {
+	RTL8365MB_FAMILY_C,
+	RTL8365MB_FAMILY_D,
+};
+
+struct rtl8365mb_jam_tbl_entry;
+
+struct rtl8365mb_family_info {
+	enum rtl8365mb_family family;
+	const struct rtl8365mb_jam_tbl_entry *jam_table;
+	size_t jam_size;
+};
+
+const struct rtl8365mb_family_info *
+rtl8365mb_get_family_info(struct realtek_priv *priv);
+
+static inline bool rtl8365mb_is_d(struct realtek_priv *priv)
+{
+	return rtl8365mb_get_family_info(priv)->family == RTL8365MB_FAMILY_D;
+}
+
+#endif /* _RTL8365MB_H */
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 6c11c36..8c59b1e 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -112,6 +112,7 @@
 #include "rtl8365mb_qos.h"
 #include "rtl8365mb_l2.h"
 #include "rtl8365mb_vlan.h"
+#include "rtl8365mb.h"
 
 /* Family-specific data and limits */
 #define RTL8365MB_PHYADDRMAX		7
@@ -638,20 +639,16 @@ struct rtl8365mb_jam_tbl_entry {
 };
 
 /* Lifted from the vendor driver sources */
-static const struct rtl8365mb_jam_tbl_entry rtl8365mb_init_jam_8365mb_vc[] = {
+static const struct rtl8365mb_jam_tbl_entry rtl8365mb_c_init_jam[] = {
 	{ 0x13EB, 0x15BB }, { 0x1303, 0x06D6 }, { 0x1304, 0x0700 },
 	{ 0x13E2, 0x003F }, { 0x13F9, 0x0090 }, { 0x121E, 0x03CA },
 	{ 0x1233, 0x0352 }, { 0x1237, 0x00A0 }, { 0x123A, 0x0030 },
 	{ 0x1239, 0x0084 }, { 0x0301, 0x1000 }, { 0x1349, 0x001F },
 	{ 0x18E0, 0x4004 }, { 0x122B, 0x241C }, { 0x1305, 0xC000 },
-	{ 0x13F0, 0x0000 },
-};
-
-static const struct rtl8365mb_jam_tbl_entry rtl8365mb_init_jam_common[] = {
-	{ 0x1200, 0x7FCB }, { 0x0884, 0x0003 }, { 0x06EB, 0x0001 },
-	{ 0x03Fa, 0x0007 }, { 0x08C8, 0x00C0 }, { 0x0A30, 0x020E },
-	{ 0x0800, 0x0000 }, { 0x0802, 0x0000 }, { 0x09DA, 0x0013 },
-	{ 0x1D32, 0x0002 },
+	{ 0x13F0, 0x0000 }, { 0x1200, 0x7FCB }, { 0x0884, 0x0003 },
+	{ 0x06EB, 0x0001 }, { 0x03Fa, 0x0007 }, { 0x08C8, 0x00C0 },
+	{ 0x0A30, 0x020E }, { 0x0800, 0x0000 }, { 0x0802, 0x0000 },
+	{ 0x09DA, 0x0013 }, { 0x1D32, 0x0002 },
 };
 
 /* SGMII SerDes tuning parameters, lifted from the vendor driver sources. The
@@ -704,15 +701,20 @@ struct rtl8365mb_extint {
 	unsigned int supported_interfaces;
 };
 
+static const struct rtl8365mb_family_info rtl8365mb_family_c = {
+	.family = RTL8365MB_FAMILY_C,
+	.jam_table = rtl8365mb_c_init_jam,
+	.jam_size = ARRAY_SIZE(rtl8365mb_c_init_jam),
+};
+
 /**
  * struct rtl8365mb_chip_info - static chip-specific info
  * @name: human-readable chip name
  * @chip_id: chip identifier
  * @chip_ver: chip silicon revision
  * @port_mask: ports the chip has
+ * @family_info: data shared by all chips of the same family
  * @extints: available external interfaces
- * @jam_table: chip-specific initialization jam table
- * @jam_size: size of the chip's jam table
  * @num_tx_queues: number of egress queues exposed by the chip
  *
  * These data are specific to a given chip in the family of switches supported
@@ -724,9 +726,8 @@ struct rtl8365mb_chip_info {
 	u32 chip_id;
 	u32 chip_ver;
 	u32 port_mask;
+	const struct rtl8365mb_family_info *family_info;
 	const struct rtl8365mb_extint extints[RTL8365MB_MAX_NUM_EXTINTS];
-	const struct rtl8365mb_jam_tbl_entry *jam_table;
-	size_t jam_size;
 	unsigned int num_tx_queues;
 };
 
@@ -746,33 +747,32 @@ static const struct rtl8365mb_chip_info rtl8365mb_chip_infos[] = {
 		.name = "RTL8365MB-VC",
 		.chip_id = 0x6367,
 		.chip_ver = 0x0040,
+		.family_info = &rtl8365mb_family_c,
 		.port_mask = PORT_MASK(GENMASK(3, 0) | BIT(6)),
 		.extints = {
 			{ 6, 1, PHY_INTF(MII) | PHY_INTF(TMII) |
 				PHY_INTF(RMII) | PHY_INTF(RGMII) },
 		},
-		.jam_table = rtl8365mb_init_jam_8365mb_vc,
-		.jam_size = ARRAY_SIZE(rtl8365mb_init_jam_8365mb_vc),
 		.num_tx_queues = 8,
 	},
 	{
 		.name = "RTL8367S",
 		.chip_id = 0x6367,
 		.chip_ver = 0x00A0,
+		.family_info = &rtl8365mb_family_c,
 		.port_mask = PORT_MASK(GENMASK(4, 0) | BIT(6) | BIT(7)),
 		.extints = {
 			{ 6, 1, PHY_INTF(SGMII) | PHY_INTF(HSGMII) },
 			{ 7, 2, PHY_INTF(MII) | PHY_INTF(TMII) |
 				PHY_INTF(RMII) | PHY_INTF(RGMII) },
 		},
-		.jam_table = rtl8365mb_init_jam_8365mb_vc,
-		.jam_size = ARRAY_SIZE(rtl8365mb_init_jam_8365mb_vc),
 		.num_tx_queues = 8,
 	},
 	{
 		.name = "RTL8367SB",
 		.chip_id = 0x6367,
 		.chip_ver = 0x0010,
+		.family_info = &rtl8365mb_family_c,
 		.port_mask = PORT_MASK(GENMASK(4, 0) | BIT(6) | BIT(7)),
 		.extints = {
 			{ 6, 1, PHY_INTF(MII) | PHY_INTF(TMII) |
@@ -781,14 +781,13 @@ static const struct rtl8365mb_chip_info rtl8365mb_chip_infos[] = {
 			{ 7, 2, PHY_INTF(MII) | PHY_INTF(TMII) |
 				PHY_INTF(RMII) | PHY_INTF(RGMII) },
 		},
-		.jam_table = rtl8365mb_init_jam_8365mb_vc,
-		.jam_size = ARRAY_SIZE(rtl8365mb_init_jam_8365mb_vc),
 		.num_tx_queues = 8,
 	},
 	{
 		.name = "RTL8367RB-VB",
 		.chip_id = 0x6367,
 		.chip_ver = 0x0020,
+		.family_info = &rtl8365mb_family_c,
 		.port_mask = PORT_MASK(GENMASK(4, 0) | BIT(6) | BIT(7)),
 		.extints = {
 			{ 6, 1, PHY_INTF(MII) | PHY_INTF(TMII) |
@@ -796,8 +795,6 @@ static const struct rtl8365mb_chip_info rtl8365mb_chip_infos[] = {
 			{ 7, 2, PHY_INTF(MII) | PHY_INTF(TMII) |
 				PHY_INTF(RMII) | PHY_INTF(RGMII) },
 		},
-		.jam_table = rtl8365mb_init_jam_8365mb_vc,
-		.jam_size = ARRAY_SIZE(rtl8365mb_init_jam_8365mb_vc),
 		.num_tx_queues = 8,
 	},
 };
@@ -897,6 +894,14 @@ struct rtl8365mb {
 
 #define pcs_to_rtl8365mb(_pcs) container_of((_pcs), struct rtl8365mb, pcs)
 
+const struct rtl8365mb_family_info *
+rtl8365mb_get_family_info(struct realtek_priv *priv)
+{
+	struct rtl8365mb *mb = priv->chip_data;
+
+	return mb->chip_info->family_info;
+}
+
 static int rtl8365mb_phy_poll_busy(struct realtek_priv *priv)
 {
 	u32 val;
@@ -1375,7 +1380,7 @@ static int rtl8365mb_sds_probe_option(struct realtek_priv *priv)
  * the cap has been observed on hardware. Raise them likewise, to 0x7FFFF
  * (~4.19 Gbps, above the HSGMII line rate). The related HSGMII scheduler
  * line rate register (LINE_RATE_HSG_H, 0x03FA) is already set to its
- * maximum by the common init jam table.
+ * maximum by the family C init jam table.
  */
 static int rtl8365mb_sds_raise_rate_limits(struct realtek_priv *priv)
 {
@@ -3059,30 +3064,22 @@ static int rtl8365mb_change_tag_protocol(struct dsa_switch *ds,
 static int rtl8365mb_switch_init(struct realtek_priv *priv)
 {
 	struct rtl8365mb *mb = priv->chip_data;
-	const struct rtl8365mb_chip_info *ci;
+	const struct rtl8365mb_family_info *fi;
 	int ret;
 	int i;
 
-	ci = mb->chip_info;
+	fi = mb->chip_info->family_info;
 
-	/* Do any chip-specific init jam before getting to the common stuff */
-	if (ci->jam_table) {
-		for (i = 0; i < ci->jam_size; i++) {
-			ret = regmap_write(priv->map, ci->jam_table[i].reg,
-					   ci->jam_table[i].val);
+	/* Do any family-specific init jam */
+	if (fi->jam_table) {
+		for (i = 0; i < fi->jam_size; i++) {
+			ret = regmap_write(priv->map, fi->jam_table[i].reg,
+					   fi->jam_table[i].val);
 			if (ret)
 				return ret;
 		}
 	}
 
-	/* Common init jam */
-	for (i = 0; i < ARRAY_SIZE(rtl8365mb_init_jam_common); i++) {
-		ret = regmap_write(priv->map, rtl8365mb_init_jam_common[i].reg,
-				   rtl8365mb_init_jam_common[i].val);
-		if (ret)
-			return ret;
-	}
-
 	return 0;
 }
 
--
2.53.0

