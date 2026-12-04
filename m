Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421860;
	b=YdEMUQnzO2d+cbNQcQ+PpubYUGwRyaBeCc4K+Ky64BTBZ6OGgYjeUHvAVCJj+LapwFfX
	 MuljQ8UhWOSu5DkOu1iM67zXDFZoM0DPYi8R8WOP6zQg54wuxJEzYnGuQ+vlE+21vX16y
	 +Pf1LhCTHRRbSLX8CKnUtgzdyGQh8ZkfWOjvPNZXXZGgzn7CK68R1tBWpewXzPMSyqssp
	 v/MYpAtzGrAxMa2vae3nEnsb39uY9GNS4L5hG2ZfEpF+TgF143ylTCuW1q8VjVOX1m262
	 aV8HfZ5vl1OICOabrnQOMPW4T2QXbVKbllpEisa9VDlA0oSeTwbX4ocrDdFbTrFAPdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421860;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=83+Dd6AfDWYcA1B5SXvXpNoLGGpVkCT0tcTywCutllw=;
	b=CJ79R4gDkfIIm42yZRayQN5eGNURQmUgBci4KDT/xpoAEeWm+MPf8TtxPqXu2poJMB1G
	 LpsXSyLWs5LxFqJOhWV6vBMpuYe/fd5d3EmiG4P6kLXabWAU+2YJ0w8/32dNAYWapmLu1
	 KsAcRjuXSGxHCKCQBSdmDValjeR7vSAOMT5csj5E6H8va9oyuz7sEm8Tf4wIq4sXDqxlB
	 g9gmvphDhtd/Z0xQLLaoBVwcrNpkfhm3xiTTHS7Jc+t4mpQHxMdB92LzIlSrsGdOVsEBt
	 T8pPyLc+7jKPiTlB83wZ5OX3NJI80Ee+/FOUB5xRc8BmYg1/18+O8gNDCftzNsbncqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gNlZ6zH6;
	arc=none smtp.remote-ip=66.163.191.205
Received: from sonic312-24.consmr.mail.ne1.yahoo.com (sonic312-24.consmr.mail.ne1.yahoo.com [66.163.191.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0935606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0935606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gNlZ6zH6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421846; bh=83+Dd6AfDWYcA1B5SXvXpNoLGGpVkCT0tcTywCutllw=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=gNlZ6zH6iq8PDIDbc2lRi9cTwUro5n875A356cWddB8nzjmDc9AVaYywWuczF04bKpPYY4mWDhU
 ae0V8PjAYSGEjLbV6r/JhSJ/iQzmezB+Q1eVH2fHwDzGrkneSlwVOdlhC9ZREVczY4UepGmVaHZdl
 ElA8F0f/StjAWuW/jRpCGBCusOYsdD849ooAhO/1oSUEWoPMWmG1JE7RURQG/9xabYGa6metG3blf
 HnHPB8G5NWOoxcit/cftbtbCx+PE7H3xELi6VdXyB4fp8Qgn79+q6vgFK0IVPsEvNYUvjXh70gSXy
 gENDqZt3qz2YFjvt2iWnngWbE/ioGY73gkfg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421846; bh=SBJg3G1SilTAjqW8g3QhtcjyzDLcQKwG1KBSEfnHJCe=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=qsJPY8nqKPcuYGsHDhDFoiU8N77
 d1qo0th7q2zxq+/pWEgV4jEYePm3jDjdyPjXvNAGybrNACqfLHe0mltmhEXKr0mjVU1/+zmmq4r5A
 RulxJatZ7RsvikZ84OAoW9IQQ0ap++FFEtqOcg445ZL/uQ2Pc/Z25ZhhdDI+MNaaO9aXczOGXpObp
 GTbh/nD5iUppZrzq8F8h9ydNOFK1KHM7LIBX0HfTN7qivgZ5tzc9UPpcQIDnwFH7wrdQuE0OxNr8R
 tM4x58Y8Ia05/XlhXI/HrkOR0spMA3YncKiQ65G/t4+iab0IdJQk/ywhWGn61hBZYXh9TgfMoDtpZ
 RbonY7A==
X-YMail-OSG: x.Cj268VM1nGuSZjrYiChOOJURZeZWJOGOEkGDX1SEJW60MdFNThwOiuB3wZR5u
 8tSeezyqN4xmWyId7v01UbOwKFclY3vsA8f4AGtB6HSExuPdAC2TwFTvyayf7GEiiWcLRBlnkvnT
 l73EbiKiGeE7ewSXeDGvn0KhwQdEWjCLXa9lyd5a80Op3MkQihiewaSF0gzBEwSiqlQRRbFsfG4O
 xmZIYLz6I6mC_9hsAZfgkR8k8WPUF9LqlRXQENrBi33zp1XlMdGpqlw5bOynvXISWiPZeE8F1S37
 vafLOjKO0wyd_Ulj8CTvqcI1OvyGk6kgiHBFypp9HYklPyNH6e_5EmtDWNsFdh1BUNBgTW9AbW5k
 gfg9G5v.rHsEzBLtrWyIMzvg_L0M3NHzwUVGN52CsrEOGGRXl.vTmM0Dhdlg8kGkU24XAoX9lDo4
 K3c7qwJ0pi8z_QqBkUgf_V3V.37aAX2HdXJ1pMf4tfte1LX8AsCBYRX7l3GIKLjsVz29Gfdq9O.U
 DxaSeXO1j2UP6k6YMIxMo.JpUZNSyNg35j6FtPQRlmxNIk2LtCYmc9LhnrwD8Zc3XDJVZo9rHP1_
 GHm.L1rF_wjO.YZI8Qdw1L6PGsdBNeFhldClu5BE2fBO7Y_agd5EpZVlB3D56vJ3aYgNjkiApPuL
 7Iugh98N.oFp1svYX8rbbz1Egjf2jVJ99EqhWk0zX6YnY4x.2ybkZOCQ_7iS92e0T8.KA_ckfNVc
 cxDb2UZHzw4zWJSBw1kTeZ93fVXQG043vbvEXhHJ2VqP6haaSmABxnYN4fLjcDsPJjNG2Ho3zKIl
 CRuidd8vXg5QHWzO86ewl5CHAeO1632ABwfe1DgybgPNHuDZ14Ma2_KE4a8UJ_W1dNLNbAZSeIVE
 i5CfW3CCNNfSUD0RKFTKSmyJPh9zdct1gbv32xXZzI8CzhYgdRMRAarBzItj5es7Bj_8uAouOjZ5
 _0zHInfuadkuWoigMVmoAaIOMTCUXtolpBXRY2vrehW9bmLWUG7pZ9h64PoDZy9IosjmfYdkmt5B
 xuqJ1Rwsg5YRnqqmsoxwgmDN_JniqsnEAX9fqxugQlQW75psgtifM4I2aEvOo8Al9W7YwWOFWf3M
 tpnGeGdr._N9Sq_45Ewx.NUVV1D1y9thrHyxZUBg4uEu47okJXgifwmuF5jPRPFbtD7hnummEcNf
 FzuP1bIhnB2F6N12chhStLhvVCDD0wm.WdrnOyYS8LeB3Sf8fr105W9Y7uVpx0cKucxivfURLLqk
 F_gkO8PlGO0jef31O6R2D2fDWUHCdw2AXnAwWFIe4ebcTk6zrgAVf6tzLOurCCDS_o0jVpCvceHw
 df6sATY1IduUgeW.61B0lvYUMHpxvGjCqBIhs_ndq3pU9YCkQVH8tx6FgaDbmTpwMqFCJHjJDmu9
 WroYt98wtWO3bOig5NwScxjLa19Ak24Gp.Pr27eES1mzkADKj0donD0X4DCNETugT3XfMcGnBUjQ
 9vhB1czufUF.Ed5xeoDBRHZjK3qS0rnZHolctAAtPCzuofOkfNihyEUcGBdnlOxem9GfIeIizidT
 14KsgBEGV9jgn44oAa9Jofp9y2o1bWvcHLyLvta_3aPRfVqnY44Mz3k3527IjWEygdz9i27S0W9P
 k2mtcDBfS93zd.UpX1WUTiyk4SLGbhscl_YC6ddqW.TKObxjV8ONlQnCWa6Trrn_XlmGqmHMzD1Z
 LmcpYVNbXvaRHJif0JHZ0lTR56bd.btTLj_KOuqgvGCWG2afx0xc6O_9WU8Xp7jAk9Q7cHCSypzQ
 g7RAHSRpp7WZL2B_zsfEZJmhD.5j2L.Vs2jRP6Xi_SZmRj5OL8_OrDacipu9P7ajwP87s4uTzhdu
 BnF169N1Fdf9ob341UndscuTjhy375_y7KHvTgSFFQsyq.Wm8DTKHx26RA9li4C3DllYvBEZHS08
 BCLfvNK15_qWoG42nqzZA6KOd.hQTcW4bW94YaLPPocgS1YFaqoPlaBUaISLgPofAjqoSDgom9gU
 WE4to5V.XbNnT6o_i1w91fu7IZShRKsl28.vc_dGtCD5OX0SM0IP8TA9TzLI.YT4w.uRjfFD91iH
 C4FcOJ2I0sksHkRtiUvPZcd5aYM4KC8w59Uo6CZFiBMZW7MUUmVqUv.1z187SLDcA_Ipdkt9Xuij
 3Oj1XNc.hQx.sLaOOo42biPnU6Of16tVcrCzDIZUbkASdL7dA0lt7OWCubz7l88BvuRD9Z7L.RmU
 PInHLBedW4qF_S1antU7RZPKyR89q5mH7FgxtcsEbYO9Nqs3VYEHOIOEY803Q3Kv0Zye1Z31YpUY
 gX38sUSgNqWA94HrVGSyZMKC62dxsQ0RNzCb9Wg--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: ce2ce9ae-8b54-499f-9275-c4758a9ef32b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Fri, 4 Dec 2026 22:04:06 +0000
Received: by hermes--production-ir2-7c4859dc89-v5pln (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0abe10b5635fa41f1f98eb338a67a9b6;
          Fri, 04 Dec 2026 22:04:01 +0000 (UTC)
Message-ID: <e76907a7-5a5b-43b0-889e-120bb57d1e36@yahoo.com>
Date: Fri, 4 Dec 2026 23:03:58 +0100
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
Subject: [PATCH net-next v20 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
Content-Language: pl
In-Reply-To: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

