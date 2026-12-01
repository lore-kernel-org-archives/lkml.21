Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169068;
	b=mDzN5TLL8OxxUhMCiPKCyp119kXYQh5lYOaJkw+Fbg87+hLs+0KA/FCfNJnGt/ajKhfe
	 gOu/Bm+2o2641oYktiJM70U6Vj2SV4TfO1GzGZ0ZlOmV/VCtOS/nVmQNkziOy91rgCynu
	 I945TDF+NglEruljY8oBdbTqIolMSaC7TssLTm1bwXOio93hn7K8crwiAaUCOkVYPH6E3
	 TxZxAkALfNqXJeygmHcM/cvKja4paqVGBEVgBu/XbD6crTT+lJYTM1tHUv6iNBSAqSDEG
	 lTIQyW9DYCL58V/MbcrsFI+u9T1wpV2X7+Kqi0yDuE+6XzCcyVmPLmMKmIpV7ljkFcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169068;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=83+Dd6AfDWYcA1B5SXvXpNoLGGpVkCT0tcTywCutllw=;
	b=YG3sFyr2bSjXlcXJhIqhQtO296GQewIppCUmEB6x+l8XpfAgzFnkUXT2I1S99HcPaRUI
	 GTFaGfSTdFX20CuuMdENTHEOsyO6Tyeo8SAHwfo7l30oBMTPOGLQDrXP9zZVeR1W9e+rR
	 kGDrB1PNvBfaJOLPrHwyDL6V79tuxyvOnk8Mvyvyr7vj00xZpWeic+19hCOdlIdPr05BY
	 DRypSRavCMwL6uETRtmoULXY/eWZxNi68voN2zYNuxNdHAhP3s0QXOIG4h3SOyGA4oTxx
	 TmvDUa5DaE1UONaf1AAmcfHrC8k7HkHA7drs9XzwY/uK4RbXYfy8wtc/bXtYxGs6qeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=SLnYjbC2;
	arc=none smtp.remote-ip=66.163.189.84
Received: from sonic306-22.consmr.mail.ne1.yahoo.com (sonic306-22.consmr.mail.ne1.yahoo.com [66.163.189.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 931B7606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:51:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 931B7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=SLnYjbC2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169066; bh=83+Dd6AfDWYcA1B5SXvXpNoLGGpVkCT0tcTywCutllw=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=SLnYjbC2/HwNRJVXFTcgwV2a08wa9TcO3s6dBsYhQ3d52Su/QPF+TEKJhJE6uq0kt1MbxfuCu/gWwkz66pj0SCuFzFecIVPtJsuXTmDswugLighFIeS1uf7Qj70SQ6cEb5/oPIO58RfOsy8e6TRh10zZL1rUpGYqHmU35jHrabljMwQ0LJzBGqum6XH/6ysxTRpcwr5pofsUtD88zw67Mdo+mkeh+K0qRFS7jW9JaOEAODVi+r8L46shPbhUtNF66ReYeKcHyIqhAi25TMyCeoCsG2Jw7HW0hWxYXMw+lwe4BxNkRnElIgWDDduZo+OqhpJAuaEBXuJDRbQt282Iww==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169066; bh=yZJaHVNleJTmkV9sI90FXNR1KZQ//5EKMEDt7y1sNf/=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=UpBR8zuIquyV0PiozGSG7gQlse9RFNfp6vYOkCQRycx2uGKW/0fF2MnpxWdCXl1VLKxElOuh0PfxwwBf+P7emtyDTHZJOUHN1YNqGt7rS3Zhb33+HYLkxVt34daLiPJ3+GTEonA9XOO9Avn2J9axIkVOap418V/uwOPeHcQsG/K0tHb6DWtjG4QwaIijQFodaAS25dNDaVGgnDun34J8/xt3PQHqehSCQELdS76PCtfa3zd8C1FaNanPX31UQhgbNB1Nk8/UZ7hDisCNeBZ1CxLgQ1pba7+J76WSaO2ZBewgOMeAeYy5WzfNisFDiQKtZRyA2elz8XnqwTfZ3p6EcA==
X-YMail-OSG: LSL7aw0VM1lhqxNPo1j7yw4CmJubJkKgo4Nb4EHa37ZjcQOcJK5aTINSf.OjMxP
 .X8OIowUuEg.QqTHlk780rljuA9ofSHIn1K61nh0tCwnTLTaWAkPV1zUEXBGxIR9O..piIEWcj4p
 BiPsK1Bv8X5P4oBa0fYdvX4njM2dBttjUg0fLIGU33fDcdJ.k1v6DebCCyK6drf2OYDubztUtFtP
 awgPl.w_3uJ9EigoG1MeUYEyiNoeL6rX7f.QCtVUj4jqpKV_4PTchcXDT5e60PYrdNCGEgX26N0.
 j.fYt0X7d4iDLhE606qTWUQf41MOlBZtEgqzmo9SgGmcjzHF_tpjob4Usar2xW45BlvSAik5SK.O
 _QEebojNiKxwPx_uEegCz4rlo8BlvtquTm_s_pSRLgUcBa53FInC34NVTP_0ruAlWQL2enTkQ65v
 P0uxPxWpVEXHWlp7WWPZN04e00eE7vFApTWDWmpeslhLVd8EHQFipu2aJKVjIo0jsNrbcQDx9YK0
 pihST6feOMo7g_A5k4iF63YJJUpWi8zO1um0fuZgzC.f5Hubwq1XWTRVtAtpT9qZlG7Z7oUe6HgK
 aJWYFN.rnvwx71pffOT_dLS34cUcI2GkPyTVmYKu4NwN.uCF3Hp05eaXqcDHNHM9VK1Z_UzHdLM_
 0Yf.O88iyaBvdXMXURYcOjMhADywTUYEyxBUw35dyE2Uw6TDtx4PlTnjJyXOfwA3HVCpWQDvH5NE
 k2B90iRyL8kDUlaFsCER3nbWSWpqEb5Sry9eyZhQ4g8Rtq2QQ1HYNfbdX7OEAQOHPHVfGSvquZaG
 6PvTX.gatxkCZt6aM5YDAH0xqd.bDcB4QYaFeWbckcFxioxl0zQqFYoi9blBKShlPeLiY1up0pwm
 wNOzrlyAF5KtN4fIW66ulK1OnhH.TF1Zv8nQVJMNV5KTHpFSGATP8ia7ZF7wpuoAxqnG8fAz7wWH
 QtCNwvQPrx8yRa7O4vWMa3SkvvY_TPFzD5UXKTPiVEetE0UCLQFnydH39Vdodoyy9ETUaAvwqlxl
 VwNhUVB7MNyMkO8CS1ytPSd9pMWNJEHgmgopXmZIrBOi8CPKo5FW4CXrFK42UwaaP0NwLd2nlepn
 3uVHTz4bTvNhkKJW.UXQUoS0sK3_WTIgFRPUHZGlXFNZW.jKV4gPDbfaFBDaF1mjrX3XPP.UTTKd
 Yw6eNInjSzCzNCL0ZAaPny__PiodzzbIdN4t0aLiTGtLmE591mKj8Rr0.r313ZJ9tUmXg_Hp78Kb
 Zy6KChG.T2t7femhDD0tX_T4gNOELl9TWTJ4mgzGIRfOwOOYaxa_XlE2x6BKk050W8UFC4wswGnT
 O_NP03ztiF7YHW5xDYSv3g68V9mBiLuvR_.C_lB6H_H1ZK6XTZXA7sf3Sv.8c6M4VF76InSkupof
 75O_jkmpki4Ya6V.wur9IKoLvRESmo.Nth.AbW4u53HN6PizYEb7rhtWnHcRCSOvr1srTDMgM8fZ
 Tcsw2uhm5hpFlKlC4oDH7CK6mYhzp2VAyZ_29fbPGsfjVHGlM069FnPBg3Qhnkm42rQ1VEFGO5I.
 Th0EMnmUrQ44EBQiv.__ijeBGWbawYle.zzeKs8aF1fbvtUY4Bfj9RzqLjyrkR8CzUiyM_wMTD46
 nGQf110oKfSvcXXsfKladhRre3b1ERj6z4Oz9mpTtidvOMHK_6zPZgGxbmgAKfRBGfoqGdf4iptB
 EDL4V5DNks3oxIpYExgHA6tmxtxMe32HLwiQ9sb8iIhWviWOc3qWgz7LimN0v3na3OW646JdI4y8
 5FMd8mActCqP7C9H_9_9JTeIzFBNN0JVVgFuoYM2Og0GedzjUVP8l1.PGLocvmrHlYuBQfFPL1g1
 8aAd8Yuga.Ew92n2Jn70.DbG4cSmj6BjdoTRC4LDwyWr7Bac6.ScPRvVm85_gdwHjsuiYC7KxBh2
 ESWSUGLX03Ht4QaJ25SFIK0YSIdcg2HbJe4yTuTPO5nMEn5V7ZcXb3bzFwV8upEEApRYluJj5biB
 DX.PJrJ8bVqAfQy.PkXt9UT4U97NqcN.PCCuIGfXdCb68PI7vzlbp5GdVDJ9yvCpz.wI8IhffW.O
 L_7qi5IuOucdwvicGiAfQ1oqpoyxxbkFkwZmHf8iAY0g9BzBm2An_WYmWDn3j2eJDyOyfmCDWoHQ
 gWIvmupvrM3liUj1g_tFIX_wBbXrLToQQd_1OhMN2DTW33HnEbBstHnQ50Y0cPtgvXntEtlxrTET
 pbdaCg0P7zkQk4M7tTXecJBMKtVBCyNydQ1.x2lzI4IWz9Hx4RvHYJBobvc9ZFE2lAcfyLFZcGyW
 ZdjtSWfRSVddKNLXu0.3eZJMQbaUtXPOH9J.AEbF73Q--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 9a1344c2-033c-499b-a996-7d270847fd92
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Tue, 1 Dec 2026 23:51:06 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ba7191a6b730f2b38f5e0f0cf5c10cc6;
          Tue, 01 Dec 2026 23:51:04 +0000 (UTC)
Message-ID: <e9fa0518-e345-4613-b225-5c9dde1e6e90@yahoo.com>
Date: Wed, 2 Dec 2026 00:51:01 +0100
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
Subject: [PATCH net-next v18 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <1383a67b-15e4-4c76-8bbf-65d3cbfa1fc1@yahoo.com>
Content-Language: pl
In-Reply-To: <1383a67b-15e4-4c76-8bbf-65d3cbfa1fc1@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Tested-by: Stanislaw Pal <kuncy7@gmail.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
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

