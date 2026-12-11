Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950448;
	b=hxZKrWrqUHVPV6x9kyljxKot3mObPYGUIG5dBm2bahkPSDQ1igms9p3Su2FnVwWMQgsK
	 gmlf26bUZbdfqhbACAeZTZKFyH+AkhyyWYfGi8XGRb2XMQ4bCA04ufWXgVhGTHz9BDsKo
	 /rJh5SXUc16UfLbwUmraeZWd5rQRhu1s4SBUCXvDs7DdXY0sigLKefJYkMh0gi/FtpEYZ
	 UoFdtKCKjHRk4dYxBltt+q8GSByBvaQrqV8YQGrTDbidLoUWLROMUq6akFS2/YoVL+1l3
	 jGyJ33AI4mzZV8Gqx6wuaBYP24Zk0L+l16Bsr8Hy21WpzDh3c0kXdukbXA5q6dNWYlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950448;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=83+Dd6AfDWYcA1B5SXvXpNoLGGpVkCT0tcTywCutllw=;
	b=IkhxueW3zlhGBIhw7RFsgr49Kq/kzJdnNnF0I1mXCy54hVF5KEUxMu5I25fY+r+b8EL4
	 UkhsBeqbsG0pC3tC3mRUQiSTs7/D3kArzX91f5Va25A7VyO7337OHhfb8VoLk3t6U+WMj
	 5t18ew1OSQvi9KMvdyp4eudfOlg8oasoMNn0ZmbhQNcqKQoJIcyenCthru/g6badGyxWU
	 D/te1TwwyuorMFlo8z7VApH5gRP8Zdr3z58eAGR6x3eTp9I7a9TaHDSgEas8kvndlNrD2
	 uNHjLg2mkek1cv+iVfqvsYYMnpNzH/nnuN8+PEBfsfivNj1eqTEYrZ0INZIJPds79Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=jNp9wUAo;
	arc=none smtp.remote-ip=66.163.184.199
Received: from sonic301-30.consmr.mail.ne1.yahoo.com (sonic301-30.consmr.mail.ne1.yahoo.com [66.163.184.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC74F606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC74F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=jNp9wUAo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950447; bh=83+Dd6AfDWYcA1B5SXvXpNoLGGpVkCT0tcTywCutllw=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=jNp9wUAoczdF71KA5SLmik+FTDZ38CoZzfSLCKDDoeqTgTSanEdMH3tGLWC3is7LDHMuQfj5VmR
 nSijgCW7oZ5NGsoZTRqGz5SHmo9YsM4noW3j6qS95QeNe1d91qzj7Rp6RrjnNvZOiraIJ9q/OwJFq
 83BioEtOZhJiIri4Ij3ldjRl75QR4P5iGr1ykZOuqkU+NBo+nJfQMg/82Ekryt+KwR+xv2B0VSTrI
 ZmUES3ftklJ+4P2NwDD9tWq2+YmvIua0IdMX4m0TJcaYr4IY8VZ1CT+DNjQxuvK4ox8ZO1JqsgDPP
 Ox1IA5XgFnEXi8L+CsKtgU4woe+HcyQ3XtSQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950447; bh=ZbJcB0N8Ka8dDTZ6M7JcGqmTffZ+5t0rFwiGkRT5pPi=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=qXpG7iLvZE6vKZXr/DFIgOcWNVe
 J9HEWMxvB3b0Pd1hC90SOVN6NdHn9a6jIItwmTZZrASMlwPnMBReDaLQqt+aYT+JPG3dT6Ybz9Pmq
 599Cu5PuFROgXe8BYor1i18lrEY4m+0J6Wu1+CfYaMPPNmEvvTCgjIfQQB66zWiIfz7t5MLb72U3p
 lZGaZNgdXreubyEIXxN3I1V00jvr9GsQzBSyoTABtknDPS5D4DBDpz4Y4lcxhbeA8AOHVoXIRCNAk
 JXykF7VdcXtSntPRQtImjRdJqv7dS7/QIBMu87DHszCeBg5vXsKogTzUZtZHRB6uoH5vtwMpSj+Kn
 jtKmjDA==
X-YMail-OSG: KBFAwZEVM1m0gNyd0Blk.gWaUr..cAgw3uY0rzJDN.bxJTC7td5dZCcTwf_TlTY
 crjnpdMmOcbI3kcJpx4u_W6KGttdRsig4SHRqtLov1J.KDYsmCxxay1Pq_XXFlULeOix1z8SBxyM
 EQZl0cwxpy5eJFWSMcczaSJSGgMj3V0RKAQJ6cPYbWXh0rDFwnMjrPXiaf.sQwVlDhoyTN49nAVW
 QTk4gU7GlH958NCdZuVa3SzPO9IMzN.sp5nvUDPllwaKIp2WnECZaP1hGn69hr5.paELB1BgftIP
 E.yNVvVHVU7DuJE8fzp2h5HHKTjXk9Vmj.G1GwnSk4qPj4F2E_4sAwJJuLm_MHFOYHKdU_GIErJW
 cGKszI6oClIWkyXEpuq1lf9qjiD9e9OB9BRiJZRIhjS5w5Ua0zY48VHhyh7dP4tV.J_X56dII0oJ
 Q_jif17quov4UZgy.LlYrIApjrVjvrYRQUC9DcutOgT1.nsrHABwo8_BItzmoygTTajE80JVODVM
 Cr7otRPN9wixUap_4jI7O6yodGrF.qYPCzwij6lvDPvO4wZvtLb4xloDZEKkSExWqXpucOKgyZAJ
 BPvWD275ff3xGo1vdI0vjF.MY.HWLN0mPHLCW.CbSJz5cWOyY2W2qeqAoFfZARBcp.lnssU1UAte
 wWkjcrjDx0HW.JKHhWYgVPdIS5VbujrsKu18fOgCT6a60Tw7DYM7UNuD74S8rBro_10r.a2cS3El
 zVijec8.4dl44L.kTdBC0_uAi.etJHogzoJzFkOxuEVjMXk6uazEi5g_EoibM8MuF4IdkhnpytdB
 ioucgbk9KgLY4YqPJTEr7PjqoS17TRTK1eCLXYdvLfT3nTYJpuZ6yD.Mrgx6eKxz6Q.2KH9UyK0X
 63Lb1Bvyj.jH4tpe4NqiTE3Y438riWkHgcXYRZHksol7iGFtMt_ZqMTtQroId0Q3UEnFOgMHat8z
 ZXHC_gPSBICSfDvWSnZxT2t0FWRlg7sZHBkfJnPk5JckN6YpvidkNz8srDPWAZWOB6QjY_ag8Pea
 l52ydmwzArjE3XCus9W1GCo61RxhkODCKtbEDvBRUt3G7aOSRx18bkbUFfqjiRj5JuYjw918KN7R
 1yFyAKgnK1f78UhmVacD17rB7Zgen_3LrFcdCCxxynShVSnLsVerxJmm5mnc88zk6UBwFe.tI5X8
 PeYc.HY5tgPXGvewndZGKe.hNS15oLPAopaF7yc0Elk3H91EQkt3jdSZ8abrHFdGP0V1fKkLWXCS
 pPP2Pc9LE1Jix4IEgvSd98Xlso7C1pIEarSKsyQrzHquOExDP.g7Y1eFli90y6AFG8KzlwRUhxyn
 SO1z4lVc1f6CeDrpwxKvVFE1q6.tv4L4MMiYfhxgywOjxxnDW_cmOmBF_6hap.NrfsdvKuhBt9YR
 3EFFsGkG28dkzUbrCvnH9w7B9rlb2bSXyio.8nZR6vs1OXY097Hd4ZGcxSwu5R7W9ztCIU8xbu9T
 9nNEjsUjPnFPOV_5TlVrE1sUJxIl7nguooeqCFgKLrM4TY08OqZVe5Al2Q5F9LCRyxoWN2380Ffh
 pLjqyGID0T7Pi8iqev5bbYsUN9Zc70QyIPetftAsNMLIe96WVpucgm7Pq3OHgZU2cJVD2u5TnzHL
 kmLemkOCZe1h799FNQr1nYKOLvEK3NOLmzoaS4zf3vLfVxscEf8NiXHtCcFDbmuSeNgUTHlhi2ac
 cT_7i.ULS5KknHqjoUoiu8.bbrBDX30YGhel1JcfHq9NPRkWw_FkXgpbaPw4I.V8YZ152uN4sw9y
 x1BR_5o8cwxM1nr_wUYAc0NqNPRLeYKi9MWeWlbQwJr8AmNuNl6lvUsZd8jnPU9axJ_F6LqbrtQw
 MD870APOIlPR9eVSubaAUb9W8Z7YBhJovd8O8HXJeW6tp3LePuWeQP3qHbnZTkojt7A2JwWqtS1s
 wjrASZobQZUIis3ygQChSjMKH8mgPdqU37PyWiHwGQkVcjlun27JtPqWypQK.zbFtSUPKCw_Cokk
 7MUaReEUwkE.hDRICxfmtMIzrCiW2AkssBkqtnwpKzT0H0PZG1EjZ74TRbqOJXS9jUNfdKVNae2R
 c6yRboCb4VgciOvv6jmYpexTPW7DAtgSMT5F3pUzW.EWcuQhYkq5K.DTX9PhwD._l4CWORQNPU.5
 l8ukNFRZSCRlopLKgsftVJC9cXNosn5o3JAle_TFfO2bUDdvUSdjRwnfcXt6T3f1uwlK350sfgB3
 1ARsP4IcMnBEiiXJbR60_yimuk6V2nmx2b7pFffmgFJqhkSRGNl2TOaUkaf.hOS36q95cF5qpmAB
 EtXXnZVI3nZyejEdpLXvd._2NGMOoUKAJm30X
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 49b0a797-55c3-4b6e-b31a-57a66a2ff231
Received: from sonic.gate.mail.ne1.yahoo.com by sonic301.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:54:07 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 391c3a7a91f9a24e35ff49a1f6f28fa2;
          Fri, 11 Dec 2026 00:54:01 +0000 (UTC)
Message-ID: <37503764-490b-4ee1-9dd2-b358c403090a@yahoo.com>
Date: Fri, 11 Dec 2026 01:53:59 +0100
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
Subject: [PATCH net-next v22 02/15] net: dsa: realtek: rtl8365mb: add chip
 family infrastructure
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
Content-Language: pl
In-Reply-To: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27199 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

