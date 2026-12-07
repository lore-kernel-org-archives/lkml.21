Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675961;
	b=MKnK7xpUF5j5Qhmz02St2NkQ6nmFPk1rPo+7mlmqworMYlE6G6bvdyuGd9Bnw1WapTfc
	 GxxAegrG/gd1yr5iGegFmkbCGmWCVTggQVxNtzBkbzqdXs40/z7BqGII0hjAXdPMrnb+T
	 WobA3X99JoLYmRwQt/9uQH+VFyIimTmb9QUt8eP62qUR8Z2Ks2i62eJf2Fyy9OX2gRL4Q
	 Z3Hvcdilf3k1xJH3KDBjXBrAKRe5vTBiWlO58lVW/rJOlKVMXZkGTrDvLJhtqcfXbesfx
	 SD6tN2PuPLJ7Ilh46kWAAD4PFvTHlynI03O4n8o1hKh6sWdzk2U6SsbnscIGIrou6TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675961;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=83+Dd6AfDWYcA1B5SXvXpNoLGGpVkCT0tcTywCutllw=;
	b=Ya49pyblpcL9P7TEecfyzv07saZIX1tTUL71bJ14ffqmCY+hoqALrAv7OT2CNPxbSroA
	 V1CHT8CIWaAPXPx4YwwzV/nE5Dx4NVnIm91oAye3l5hfUZbvCuzvXRlm64tWJ6APVn0YF
	 Rpa4TRavvyU+nK1RPQ0qzNFXyLNEkbd8JzDAVY42kUywSn+H1bR86kAqlnyDBlIrlRKuJ
	 UUFRRVN+JY8LFQj4YdgoT+G+nIvs8aDTENXzH3gkPzNz5dhkzdY29/97MNmKxDTi0bRsf
	 BGf8m9gvQ7j2TdN3UuMkBP5rz1fU9bH35MXoIVvSkrZ2HdTIj+eT3AMoQgMIbHn7RLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=a260Qltg;
	arc=none smtp.remote-ip=66.163.191.205
Received: from sonic312-24.consmr.mail.ne1.yahoo.com (sonic312-24.consmr.mail.ne1.yahoo.com [66.163.191.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABD2606A6BA
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ABD2606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=a260Qltg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796675954; bh=83+Dd6AfDWYcA1B5SXvXpNoLGGpVkCT0tcTywCutllw=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=a260QltgPz8M5y2M73beM9ynhSJFP1XGGSK6NEJTO+13sjayYLVYPuRbdKgWj1YmB0fx7JL3zUP
 Tk385xJSoHA0zf2QAxZI6xRgDU5F6lAJSMCuViRly6uxY7/CALHn3mDXB/OGT1mnlL7rlqDKD2Wy8
 IGBK+qW1fImFZ1BfjYU7DaRMIdmq93Be21pwgxobdpi2ml1jJl6pTIK1dmePqf6n2585wRVV9DB+6
 JHJelX4fEaRMqNgNgNWugfdSkRBY/pRLtuuO9i5/HVV2vdEMlptKHsyzNWJq/70ltZvMMH2iqXiQY
 HujWU47LWK7tMjsg9ojrsdQ/bEfiLWPw2QDQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796675954; bh=S5zXqlXfub/jVIyI6LDkDzpb6KH9D1LWac8a+IlrfOF=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=CKCQIoZYuLeBUAUve5EOfg7+npG
 TWeBA1+XvrNZc54cekDC8SuoxODG7Nok89IoS6Ax0LisStff8qOiB1LKLbg4DBHClSknqMpmJUCIh
 kfUcH/UbAp59tApfdMQ0rNnY9wtz3/fYUPNuUAxYk4OrsZZ23tE4pDOoBttuv7Z8DWGrZLbSB1d4t
 98kJPNDWcJw8RKhS5L5bpmIlRDhDj3lIuk5q28gRch6Dh4polrtjcdwr4PiNmGvuP0GPUqeJCo9KR
 MbZR68g03IUOYgYKXYMLObhZ8HeY2VAs/prUH7Ai7EV001luV6FEDQYMihGytFca1UqoiwvcXtq/k
 7JFyUTg==
X-YMail-OSG: tzMwsJoVM1mF_kM6j5ACvNHCOQh6zq.ZkDTQfELbZFRNKTxom9p7hoTepFOg0lu
 Ggc89F0fOQSR_c_pYyzuIdMgntOdxnsynjtGEENpIQ0Jsbbact5cXFM8ldPHr3zoY3YuyIggSbUi
 8aRqFExt0nuZYjKKY_XPXRlhpq3LbxcePsSx9ALYP8RNQyBR.fj2Xe.wlCQIgse7fQaTm9xWL6F6
 SnJv5YIKbonCZXT3LHqFXzn2tdx10UttFa.qnshmu_M43XD6zSgd_vwIzYOPI.dtABgpN2HHyQb7
 gSE2pDtA5RI4vASYxKi_0Fljab1kg_Ix6nTlywmd3bh9Owi2UCv3frQBV3PMsLhxKfwR2rg7a19u
 DaV5vFuxy5eSvJiQjXOllRe9liZbfpK2nlvNOcTDRNVwg1sDA4YdND7xSydYG6sPlDoIBV961ill
 eK4jL9ilg0HAEv7Sy.GwxPuR7PqzF1sZtJnB4jQf4_cQl8Rfm.k8w5aXjkq5qOPFYO3Q.EukxkGt
 al4M7YhaDRtFlicJJC4M6ywIAPwfROijtQXZHCi7bz5wKcWjFsI8R67SVfCcsJzvHJfrvAQnl5JR
 mIGWuSqng5.pOisBBGDWhJF0etlmGzUTdUZ.kp64UT0AzEPnb5hB9ld3L1qUDBYz3e_5hEFQWxZi
 67e_kcBCb8mqExWF1Ed7u2CFWRvtnKl1QrGrzBdwiQOytERMB3QmkV3REmNJGxizzD5VbGkzAigC
 PMVaxCueyO3fAn46Rk_XWhiHZAK07.yezjy77h81R__5I7udlSp0y6ZdrWsDP17kBXs_4MvXhfih
 RSUpM5LIHQ2ZzIQgFCrpMUTFVwZBkKA1tuGUIznNNZ0lAsjmgmcbGWrCplBfNxeUlrqKWgnee143
 civpt4S.NiOKHT0Yh72JZ4saOwRN1X.q4Sj12.W._DqD.2fzvqBPnNO6ZjIRI6X2EzzLb5mFSGNk
 76vSS4cQeOrKVPAlnUaR.JMSqJbkokAdTgxDwRdzNVgEnrdrCxZVrnwOE52.bieE5sY4cW.UA9FH
 Wt_2zMZXLzbN0LSWzZF5Dc39jNAHaU6r5n96qljDMQsBYfqIxzCv1ODixDo9QKodDoWjc1b_A913
 Q2PsnnWUWEcVwAzVV730B9TIOU0iGcvyUYfxUptg5br7Tdhq59j13FZKyQqrE0BRBsNJjYPmnH5j
 XZ56SprQ8KEiq2tlhjGglnX.nPm68I.Seg_cESvJlWdVtWogN27pKg2PX9nT5twZF0WI_D6XoX36
 Uu8N8b4kXY6Ege1cQt6ZnqQmr7zB828_KPSAue55R3FZDrMCzbm7l1tgvv_sC7q6_znmrn0UKOew
 ZVfUn8jaUHA28v3ynLos8248SvcIKbktzHluyTJXw3w2njZUGHGVIigfP2Lhcmuz1slmGOKU2kyB
 _eUhpSrRouezL6WrrK0N39KhnjQ6BF_Cm_xSWXw_jbD7bZ5DASjrjlRp3xNP5rXSA7yaN5y4IOos
 hFRtTe9O97FCbj39psiPEOn.FwtjdLEjMDYoiLJoTPw5Q1gf615Aip0H2Y8zn8qTBk9WacjRYi4F
 urf9rgJ3Sy6zQljgx37yrnMH3Nesf2hkZUhaJBEPw8AKnESorvr1S0as3WInvBFaxWWUvPW1Cd6v
 Rr3ZCrlVq0wyMUycXBoeYFuw64dfDzGHdA9VUqWW2ENxY6WgzjTpeOuxtaqhgQI1TPUCeH2UXJkb
 naIJtEGKZ3NSpZdLyclotovnM.flVUZpWOREARtvddwhtThJqBoaXmfyAxBHRKOJceHyUmAHxdkq
 g6XpZ2AEgWTE8guDTM1f_dJbyZSZbD04sJ._NyxGWHByT7O7GAraOiYuSyFyRkbhOfluki_RxhRO
 ar0s5tZDspZqbvx0tKodpa_zkONWO1r_ilP3DO861A6rhbMA2XHVTwZY6tw0HAmcGoAsLZ6iDHhW
 xPBhCneuKkBLc2rZGBsT2a1i5h.fwO2dLdIreCmnHW4q8CQeOi1QQMjOIq54Ix5cnvUFmYXU.wMK
 jPE0zhh.opT3XjpyNLG0LE3_tezn8wkBySva95u6qdys29BEe7K_hizMsm7oVXlPS53oG8oXD61i
 07WLVNbss1IHGFvVrTmAoHJ_f8O_nNrYK8_iOfkfDJf2ZmQzA2SHdqvM63hrMMcWXk8DlImU0k5o
 wJ8nMjS2l579qUEMOplbq07ucm4tXYIGkrANykMTU3zjdA9yLuUjzt6XTa_5kMvuENNOU.GqlmW_
 YvRausekOqTY75n.4I_wRzjgdGE8HOBEntgZeFGQA0FB4iEpeXL5FyAsV9TMsHJhZ_lkNClX3C8w
 cm5fbKnf9L9U7fWaERZQY7MkTdsbtY64qArjDCm7M
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: f5e3fea6-0a71-4d9a-ab79-dd73fc06d330
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Mon, 7 Dec 2026 20:39:14 +0000
Received: by hermes--production-bf1-8768df57c-4wzwx (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID f632f7a3147823e49dbf1636a6fe9ee2;
          Mon, 07 Dec 2026 20:39:12 +0000 (UTC)
Message-ID: <4d5fafc8-8624-4c1e-883c-08da3ca36267@yahoo.com>
Date: Mon, 7 Dec 2026 21:39:08 +0100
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
Subject: [PATCH net-next v21 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
Content-Language: pl
In-Reply-To: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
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

