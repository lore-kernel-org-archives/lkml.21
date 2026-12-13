Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177525;
	b=qXpYW/nOfclp2k7RF7zURda1e0ePSD1eJlIvhS4kZ4vP1IixAfUhlgCVdPG3SsqmjIFd
	 5DvICAAmF03rec0xkPJjMVdX5uO3P+cKyURs+rIrGJYOAEe3ivNdp/5hSYi+cpf0NjsHA
	 PjzoUNjz7K/QuFkrno/lAmnKuneAGunq2Vr7yD8GSrZkkUKDCSF3qokDvgm9AainhcRBS
	 meWei8TGja/F/QAY0y78PTM6IkEx+iT7hGNYb+OCHO10UeziTKtnuhvOR6Dd8xlqh6Fo4
	 4iVPpe48+eoGz5beir3W8pfmZJyHt7JTGzU5tDmSIec8M9hqumNw02gKCd/P5YrNx9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177525;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=meXtanY51CNPQ3Sj/PvDsNOhGQ7+BYpHx5+IvyU1JuU=;
	b=28LtWCBOr+kLAQO+JK8SAHIDgAShG87vlQxsmUaZSRtkN3HzuXmm+eAItsZS2maRQ/j7
	 jNV+KH63ZUpruEGBxuUQGsM2fwjNZhjLdN+3/lWrfTmqlVY1XuUIRdkHqNqnVyMbAXUWS
	 54CCflhxb9Ui85BbNYWV8Ywf0+BXeAgTz4ICOtG/R+sSj2an79ys6XTNor0f3GOj7Rc0m
	 Mgt4DhKxR9pFvMGD7rcdMudMahJ1k3qQ4zeUrYwVI4PjYlQ7QrZeuxDa9xFnD/8dPC/xF
	 iD4PDvaItvm+5T9hCNQ5ELCI8h6FHmkMFjNHI09kEmx7R7S6aH8erteOFub2W+DSHZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=LxIh3Lom;
	arc=none smtp.remote-ip=66.163.188.205
Received: from sonic311-24.consmr.mail.ne1.yahoo.com (sonic311-24.consmr.mail.ne1.yahoo.com [66.163.188.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B9A606A680
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B9A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=LxIh3Lom
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177523; bh=meXtanY51CNPQ3Sj/PvDsNOhGQ7+BYpHx5+IvyU1JuU=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=LxIh3LomWl3BnaNq2tHjDBvurllcjmmXcNPj52E4tGMebtGY0EKiWE68OVAHpxqotEOm3JQHa3V
 Ft2qChBBOTarVQUIYYwVUMxzfLEVlvAMi1CM00/usit+RtodoIb90FAut0Lz/au78QOxk/sj+exF0
 6tKAbCbXfQ2ITlASSeV3+YrcuNdAQKS77qYaj748VmmJUsxyGdhN67EsCgFfaPZ6XfGirjK5EF0U5
 97rGYZoJyHMuPvPUP9u1JlH4vaL3N+r79hgBBnRqQ7zKQO+R30IJjHUjuZwWOY38w3L0zZ+Onaktt
 TElFWVlL0CrBkKhgdSmXskJRmviiWUNTleSQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177523; bh=Hkgdsvc0ZaG4SYutTGcO3I+CggNUde3VyMKgegk7+w5=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=EJqFZuUCgL19GcaOPxa3hZEFB0l
 9z9sPM1U1U5DYC2zag22VDTOkEtrSkZ04V+H5MrFZgQVwn6P6jWVTBvluRy94a62nVEpEPS7MAgjN
 ZGMrORqFu3f+V7HFZlaLx7h/c4rm1ZBYINuJ/9+97hQnB4GWjz0P/NQHMNUlZQfVMfyeKtA6VzcoE
 ehpi9p2RA1cAM57BHO1BAtbuzqTp3PRefvI4XuNJ9tWLLDQ8qfTFILIQWM4Pw+OhknN67zBP30EtZ
 umQNfGQVDgokRvwmDtDaSHa5FcTnJVzWPao7M/SOiz0x2gWwW9GGXEAAlsX38fWetKir9gA9kv08w
 znOTkSQ==
X-YMail-OSG: 143I_doVM1lfT9lTnI7HHbUN_sBEImEqjGOFxRqkpxVYwy6baMjfplCKtWErCUH
 krpXQVUbDVFmZfrJggVVjn8IHLGqIq33Wyk6qEURilPwkBitDhIJFn.KBUipKbRQz9alHtj5xGw6
 FRwkXBgtuhrV3fUPiELYKPtVlaZiMlWbnyCyfMg821vudgzM3iEhXAOsJ6Qe9zxcyM0g2GVNg0Ll
 .QAsxQo.jwVI0dOHMCE1XT5d5EHhuaISSpF7.8RaOh1Z5_8VHr5VwonF_gIcHwxE.P3Ul.OcA5Si
 4iLfKgxsyzAgPxGuzH0WDZbMp28e7BIPJYEhKE9xHi26bo_EnPuTCCHRYcaeB5qlO3OZCNpSF.yv
 SaTOQVAbLekhQMYkqE_4vkqS4241yNZnktWl0HHQhjSWkaOSfEvzJCDww11oSYz629RtRILwsA1Y
 xKkcF2f0V.oTysZJX1basFh2DID95zZz5WvQacLsRXd3ePwL8mOmGqHzlsbATHlu52wX4qVgMEF3
 YkhmcSoH8GLx4VQmsh.XHTx5pOn.kODCBdvZVo3_C_dFi0kSOiZruTS3eMP5YK8n_nIph3II8KrT
 6dAfl0lElSBz2TlsU8E3Z_E5sOYCNE4b0_7vAq34.fnPoyRAx_HCHTNEqz2BdO0dQmE0rxzqRhr2
 35D1qYrEcVlGRmKmCEdf74kT5ukyRSeEAO4AVcVcL51Mc_HnixRis4fz2UHa_ySdNfb.cVx8aPb4
 ODQkwY6bkMYQX5qaILjuANPP7WIVzguKgQQnlrL2nvRjv3gf38BdeVtqib1Z3B2m05zYRR9q0hyT
 D5yqIoBHRn8kRGFGA7yg7l7HLkfkRZ4bUGaR7sgjdWB7nJIRFLaJtzGLt9Yr3imoh69IcDs_Drq0
 v4xS1qSUUzxNdYN3kPOAw3ZtuS_RxKLHuqOeh_m1p8r8aiyDZOlU11dVYdeUFB5CycmBbQDpg8SC
 7WAG0WQ9fyFcIwiIBHIhMWk8HmDsz.pArCdK4Ju5gjWJCS_uyFElmAO0RB36W1h0usSY.dRKng68
 UD3DO1p9w3pf5izitmm5Ax9KABxarlFC93.RQY7ThYp_.l13KElvofndTQd5_n0eKTwz54Y8m0Bs
 ltFgqYZzUN1rq7EefZAgkXtuZkflfDaGGWQ8ASLRb_4DJSLDjrWnBfkfwEHP7ZkETSvldMw_Oo0U
 uBki6x3MhtM77XPcTam3TNlYTe.PaIjSH402Wnb3EqfI9ngFMZXz7rPmlmt5BAz9YqtUdW2Kblwo
 bo012hvas_g1sPDCjr56koxDn7ynTG3iLLhkVSTV_79VP3y9eOAFbJO4JNznEnWiFNvjjyUGJMdP
 BAJuHx7Sy8UC8KmeTqzqbsypCQX1Ero9i_knnXK.XwqXNCMGiTGO.FnzmI3OM5rzzIuOzEmzedHK
 XSSX2xalzjcLPd6jy4SeR3Sxrh_P9QZru3B4SGnLdp8qZcijSsT7WY10ZgENW3Y5nWfdNQ6YZ9hM
 8Tb0PEUpjaU3PO3qfhtCmNqjjr1T_fNY0koCxmfrJj8Vfo48nFBHF_qDThppP2WzC21BXdtKlagL
 QXj2I_wCAkls7HQh4FsAe3_7._6TNL5ReiEEIEsJRintkbbxbVDHE5B5G5rzfOS6l1PbSQ_Z09tQ
 m1Yf0EDzun7ETKsSfmto87_qXJUyC0ALvI5iNwWb2SXH2VEnjoOuhleQB8zNzOE8tFvqnSujIYBT
 gf6a2E7yAIJVDuNpq6ivGFFo.oI663NFwpOpGovC8OETKudFGE_JOmXNMz_SbZlOVT7_crOFKXfI
 XqldHhxNO0wfy9p5mEYe4GdN4d9qBkHzdBof9U_TE2L3HjSeWwxxNmrGn3KgxYhiavQmWErLgMk6
 NayCiLertXXoriPEItPJX0hiWPZx4Yb2rYrqAYjYZ0gSCxi6wXQOCYMhLx8gOfB1xasKawia1J0i
 q0LGgki_KQ1uaxmBJKhc8V0iICLv3DZ0MBaMPzjIi2QIJi4wHPzZM8GdOhTkCzGflEC0dK2G96Ya
 _fhkUMAQrRCROVobVY2GAYWFl.nReTqFhs3h9r.Y.ag.kTNUAzjT5UedQNcKi1p1UT_otGY4jGY6
 5VWexs74M3U596GdBkMQtqEizcy8Q4b2g..xY41llMCZGrb4aFj7oZVlltdxtTFK1vhZkSsgvV1t
 Go9q3ztLVeimc6xYJtyyUOHFkHGCjXwatt6HJCDMmJWTUQQ8DWbmadZpUy60Pg3WumJP_0L2urZ0
 NsIZD7Uw54_0CJa0UjkuvkgIsDl3lVVoACGwXNqFXGf77c86gv6vAu67_mBUDU7pH1W67ZScKzC9
 vHI0z.G1aDWQo5Cussl2QBVuODYDUcBy9Hw_a1uleeQ--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: ebdd0daf-4bd1-4552-ac5d-916d65425a28
Received: from sonic.gate.mail.ne1.yahoo.com by sonic311.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 15:58:43 +0000
Received: by hermes--production-ir2-7c4859dc89-zw6f7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0e81fbf3fbce7cd2834250d9f6059893;
          Sun, 13 Dec 2026 15:58:40 +0000 (UTC)
Message-ID: <3c8d0be7-6bfc-48b2-8efc-162a1d453d53@yahoo.com>
Date: Sun, 13 Dec 2026 16:58:37 +0100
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
Subject: [PATCH net-next v24 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
Content-Language: pl
In-Reply-To: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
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

