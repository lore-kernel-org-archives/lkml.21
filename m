Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075086;
	b=Xih3v3wL2oMn9sgcfvAzh7Zp+fuGGZLJqqDvYTfX48DgOcUdSTgQmG6Gi3KKlkq+AlcN
	 YiDLNgUP693jPcoGaOTwrT0/JXDDkH9HzUAAbBPgBPo627tN6UlGS1eQx9kFdpQXpwdm/
	 yHXZ7pqmzBM1oUdBn2XWUTaxu29okBbQBFBqGGYtJw7+iPSQcvU9MpzJFcNpxWaonFdEo
	 cP7s8WTHcyd9yZIAg8lcwDFlUaYXydPigWbX+TGGC1SsRKl3inmgMQCayr9tAlySLGzq1
	 75bQMEvS5QIH8ApfNZFeoxUcX/C6qHbWLb1nrRl10IbnmPkyRCHgAXxUDx3hLq8qFEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075086;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=83+Dd6AfDWYcA1B5SXvXpNoLGGpVkCT0tcTywCutllw=;
	b=BUfgRuqecB0HLaRkWEFkUJDIhl8ixc3FEOytyyhnfzFQQOS77fvj+kvNCw1og9aBHbYo
	 b/1hxH7sDkNl42RIQrQPl753btWeZcgXPfJD79MYJ+XAXXe3LM6Vl93HwXb1VA/OTFtpQ
	 4YcCdTwxhZMU7F0lp7AQJ7Lt52dIrHZosvmcabLrw/kmwxOtlFAbvT0yJHVxxJBeU6+L9
	 MeHZX9ZmOPv/3Bk6jSWreSQIUV7KkUhqHVtCZyj1V03Q74ve81u1rmhlMIkD8GcxhYufp
	 PCt1H6kIaijnTSP2bYDaB6TEBwNW/7hgSOYWbmCekxgoNtJEyD4VEMIDGyxlusXF1iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=HoJLbZH4;
	arc=none smtp.remote-ip=66.163.184.45
Received: from sonic317-34.consmr.mail.ne1.yahoo.com (sonic317-34.consmr.mail.ne1.yahoo.com [66.163.184.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0170606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:31:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0170606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=HoJLbZH4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075084; bh=83+Dd6AfDWYcA1B5SXvXpNoLGGpVkCT0tcTywCutllw=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=HoJLbZH4QLPnhS/W71rH4wEKmqDgn/jIgJsSwY9VwpsmBtPekL4JB+UG/ytBatamUX+LpHmWwkj
 JfDYGiqOltwPYjoqCleiUPodbKu1iO63GyQJICsmWRqh7RzbulSZYYcGWMgXU7atN5UPer2O8RpoF
 GpWh2MWB2OUWZQe0GM1HWGM8l+8aIJx7ssjFrRvHa5bGm+0pYL2gF4lwRVhYzjLR852AY4dlMVvDf
 SSOQhG1LGVzPs6UZ6jN3ydU/YI1ueYUoYNI+v1Ck7vC6Q71N5b3mE5wfNWku9Xs94ixlaixGfbTry
 zK5b8DJ1sPEvxxcc+Di80qDIEXG3Rjfesdmg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075084; bh=k8uVqVOmxTQYC3bCxw2ucOxdJuk1BItYM6RDh5a6yGs=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Lo0sx7NSjgAzYYKNr8FxhKC5W2l
 Tvl5UBStpKKGL5+JQcY5zKYFAIRnoR0XkI/V6S8Dv09XvGg+k5aIKzLstIvwi20tHHGrvc2McAEEh
 0OLZ5AwaLglN9apx/e5MQbDaOtmV0Peyn83K37mwYWNYVJ882HWof10fXhlwebsE1pPPYgD3bUZKO
 n+vO3n0y0WYZT9czmXkJ+8jfCVofiyyv6GAMykDjf7pfu+QR4sOPGxxFFfxiIUM89RwYr1ybiPIpN
 /Udb/TgjRhHk2C+zq9GOLwYE98xmpV164eLamTHObH9LsIgYMJPBDhJEZaYQzwLHaypbYQEiSjPLY
 iRz9/kg==
X-YMail-OSG: QZgvWDsVM1l2bSq.D.VdmcZlxB0suXZ41KbN_akteC5ZT2bQtyhSJr33FVw60zl
 p0gMeZnerjvwoeJQzsJMOScIxsbY9OVm_zQHkWlUlCbjNrHn4dzj.SwL7kBMDbAJmZ67jK4P0193
 eHFdcYCwjZhTqtXYUK4Kflao4JWb5dG3LLg9glXM1lSWyA5FdkW4UkVW0z5P2RVXijfku8ap2uSC
 oapXEq5SgK4dlJ1tjOguu27FeI_tOIXh6hK8HSEV12TVTB.K7xCiizxWiPv1s_sey.CYUMNXfqel
 yCiAR2UrpRxj4AwVB8JcRD0JIIKLN5xyb3coYlcVokYyYWt1LXar7szW_12JGs3AVJY7hx8hI6Ma
 7dKTQEXD5l5pQIU6eh84T_4i7DBg6Zc1rfiYRMrHe29HM_NmNleoQC92wUC8E02fJiLl7jXKuXY8
 OJI0KqtYMDuensSdcQChX6hmMF97Ka6w1klCEXRsijpFyeXmppdWCtJbfgGuEnplUQxkiq8L2Lx4
 OBy1Pa_Knj6oK9rY_7sXP9vzrTB4dGDklq8DR13qDs3iU7uH632HeGda7V7LTz_cS_kBE2uttErL
 xjycOMioOPZNM__q_rybQXIHjj0mMBWinaeNloCDlUhM6vLzQLW0viZoeyus17.jacPV5uhe.cAQ
 cCgpRSeDiyYrtL1RsBst1Um6aHhXO68vDLFsiijeamwuDs20bJhHSqRvn1BrZYBvTmgR2r.Bgc9u
 v1L0dVpNYCuTJA4tkEw29t2rNgSUdUOyut6HTESu7Xy0tZyuG2sQ4yUFzBrBEOYuQQjYfOBpim2S
 mHJ8.HuO46WUHL50MY.O9g9cCG2s61kF2zcrmN3wTWi4fgVkwXWTLI93BdGIb_n1_3umKQEXPaTT
 HLuie9aZ_OzMyOAh_jnguAkpWREQCXZAwjKwgaOUuww8dfuoVcbrk33boyqzaO6GiYLIO5gWtyxV
 8qVOUJpzs6wsQXpXmId0OqOPQJPb.wLFCboEJgHYnpnSFv4AkDmjb5.Rae2ECGTum0S3OWoX8K0F
 vYxE6fK31KgvgUcn.J3jV.FZjt8UObK.HDe8fNxJ024ggcWuAsI9urUSO8t_kDsCL92kdlOpmfMZ
 hjq4wzdGoS7AKe7pL2ZFePZi.6Le2EZ2IbdGUNPih.Ddnx9jRLx4XU1DnOk13gPIIpBiItVZD9TG
 FD6JmRrD8rWKRzKuGYMHLYNx__56QdQzwA92ZXBj3_k6YvIz98.8KxeQuFwavv8C481AuG_LzuEp
 33QU9xMUPTD7ZEehna9sCbnM8rFlQCy2ple8h86dfI8omShISmwJ6r2LIPfSxd7EWHWNKfPIaIQS
 hl9PkMjTtC40uKweQTc286ThX5EuMfX3SYR8E1zEaQIfKOvqvPCIKTahlB5brBooE3jAV6J_jFv3
 H1r1OqGuq6a3b9RHFWnz6ByH3s2xx0XbulIx_gavyGkBqkXK2lYecGVd2Y86hNjZMMKoH9QTyrC.
 9bPmqJnhOptWleZ6lmJeoH1RgbcrCfmu_UhpLJvWUF6tEol5IWPKpuFwIJF3l81ID285AR7QCW_Q
 QJGrOprSxDpH3gg0XhUWVccHKySEtkuovj5kZJc1hAEGFHwa3EbspU5hVCIiXI1lxGu77Evc8_6C
 wJQPK2Jn1fXyrlf4Im9D8HXYXaVGQMiYXROdJFSjbwzwS9v0qteesCYS0sO_H.bJd0t_Muyky2_P
 I5cNELH7pLrahZWSA1g4C8T1H0hbPzlJho1iUMDg2hbYR6E9zwzQvZGQf9IfZako0CF7pBVySfR3
 c5BdrDHuB.F5bzN6RGLJDAzxMeuvE5NhL86Y8EeIR2OfuF67MKX51w79F4S_xdwpWMQl82ycxT_E
 6NtPeIPTQ_yTs4ktl8sRhokjjUs..T3QbCIWDTmHvi4jShYd7wR9zrrqkt46TuYnUH32N.wcJmuR
 aJDt1bX39QzTv_nVdQoTvMHWiftrNfe6pcvT0HZXBleoLuNhAxq9IVyrJKglGL1Q4mrHlkohJsoE
 7srWGrHEXFsNNF0msE7jjMWPTHmm5Plezh6o7cqDHWIC0TSBdx_pu1ciAz25z9L7ubV3FdqUhGzc
 XNKEOYD.2jARYJw8upNRXrT9dWDtNFgBKgqo0Ueph8swRMeWStMqGfv.mHdvlk93mnoVt0sjNRpE
 Kc0.T4CNU6gm3cnkwa38exUnBfUBRIb.K350Jnl_4KUQ8xx1C.9BV.MgAUwcZBI3KOhegLzObPS2
 rQ5JmZlFdY2_dQjtiOcPT.UC1kNlQI8jMM4kekcIpLAxBlCrY1MZ7hEzigG9wPvQDL23bQSWeJ37
 iorlKXTpkhB.Zz4lgI1Qz8e4H4LDKRg7Sze0CToEZ.g--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: f4e2b3cd-ac9d-4091-a185-8d05921d599b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:31:24 +0000
Received: by hermes--production-ir2-7c4859dc89-4b5bc (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8048acf8ba33f38c744cc1a0bee4760c;
          Sat, 12 Dec 2026 11:31:20 +0000 (UTC)
Message-ID: <6e7d9a71-a2a4-4852-84b2-0ebc9a7148d7@yahoo.com>
Date: Sat, 12 Dec 2026 12:31:18 +0100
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
Subject: [PATCH net-next v23 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com>
Content-Language: pl
In-Reply-To: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com>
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

