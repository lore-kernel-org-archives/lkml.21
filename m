Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169085;
	b=IZEgU2yCkHpaywLWbG5zLVfyaNdaVVqOQUMfMhLfjBncLLkWx5JN7t5bj65BLBPCHDrS
	 tpW0xcnHxG7ZI4YBHU1o+HLnnGz1w6eQU5ssikhHgQIAf5IoGjs4H4jA1GMe7utYzIo6Q
	 pEm1Hb7viWOSEa6CU40Aj+T3N5XwdoF5ikmF7FY+3woCv7CFWJDwMlUWP+hg0yE1n8z6G
	 q6ICeS7EqIcuMdRPE6+amvBxtLmuub4MoOiV0jmviJWEP9G7NwX1vslksrtKjUgpukfyS
	 lzKjVYIScuCM3MYvq37cGcb/GV1gjTrTXGKvXUI8PYjG2QNQcKLSX6gv2M+4GHSaUQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169085;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
	b=lOUvAzi2kSU5+H628PsKdnIc0EdJtO0PkuFbhdGHcqe8hVRY68MQdBA37FKHa/zpVaKk
	 kPEzQ5dhKd0rTmY8eQId54S2/BlfWr6/E2Nf56r+XgMM/M1TOzxkkPTG5p1aMnsEpLybL
	 orIYQAl7RDY0yiATGD8GCcTEuOp6pN8VtqvAaVsPpMib4a5VL11yMjIFFyz6kxns8YtSz
	 KrkBxjPSgrul8tTlDGM7dH+Ras7MKgUxrP4if2odbtBzSFVTrtzsT4GwgYEavzkQcpNlS
	 wQ8ahiI4WLUNsl4btAL9/BBdOXz6Y5/1hidzmNI2JeartWm3uQU65Q3zAa6bjRSbQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Lk9cv1Em;
	arc=none smtp.remote-ip=66.163.187.147
Received: from sonic316-21.consmr.mail.ne1.yahoo.com (sonic316-21.consmr.mail.ne1.yahoo.com [66.163.187.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9F9606A330
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:51:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B9F9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Lk9cv1Em
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169084; bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=Lk9cv1EmGwMZic6K+7gq37si81lgm78z2UrSHJrKaYWJiUj7YsuvDjf1SlI+sV8lZntXWGOr4rErOEmYA9rvB8BAEok3/qnfGDy+z9q3NRDPGM4ZaNFmxMTCNMS9dtSmsT4NV0T73pjV7qpJt1Bou/5CGpCZBUFZJ55DwqRuPfra0zLSz5wN7EWoLbAmCRZGQjdZfbyQCPHpZnemdu2RprnUftmIODrJ9Aa5pNK1yASzNTuElfyQEH1+HFnFbqK+GboHYYoJK66Y5pHQ/h3yFv2B2W02iQozW12YpCHm8aWvx24cR/5CxsHq5vx4ZuPJNE+usTRzPOKo4L1COuTcrg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169084; bh=Ng+TSYNDVWcxnNvKAuX/HlCzFTr3VwxxzEMT3kYZs2n=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=f1JWE3YwcAFju5ckte+qKVqqmpW4chrkN79NuyAq3XnPVMa1Wwz9uQIznok3QIOkA2HlKtUww4ONNg63EIeQzjDSWT5QYOFrgeFNnCGhixVJu2PEhclotf91/U5zdHm4BiKVEAWFbZypus/sFvtHNPK/p7CAmhEUEUugVU51DZs5502q7KWXOvE0WvMxvcmDqZMCisTRm+bNmMmgL5wdijzqJXc3+QJv4A6ClToyn527bsnxja+KICeyUXKSaBEF2BGC5MH5L3ZxW9tKc+5Nbwc8IgWyZfZ9VjMy6epQ1tYqAsBVGjrRcvFBcwYd/Tq69tUBv4ZnvyjoHYzApIPusg==
X-YMail-OSG: PaGik_oVM1l.ZLrQ_fAfCVQ_1Q1LV7HeRbUomS8uPOcmOlVlwyGR4dkwLEfWhaN
 dbLhW6_0u1kG243HJB0l9f4c3.zPn_CA4oDZkYLIfDmcj8ezSNYs2GRcMk8ADr62SVlyRbzNNbxh
 r6IBxYmo5zsTZumDyQRbZgWwjiCj1A80tbdaC_xuQv.DAUg00HIrsckTVbH9Ir5ssDNzNu0UnPwf
 h_1gsbXj2ZQw954I3dLP3NO_jYaCwJU_kgHC2NwHzrpr4RdxfW5Lrt7OEfUtN8mpR_NMcCwQ86Tq
 ddgjcDvhbcfFHp3QePaaoix3Qdpto3lOixfaoTtivnwzztAeHG8WRW0FiZXqZnmZYiK491kIq2.V
 i8xnYx1Gt9eKxlei_WXQIjXGX6_bJ5QVzfnA.YWemhXafcc48YJafnkEubwtw39_NAPx.S60gdQI
 I7Ob7GSyY4HzzqG9jdZ7jXP7oz7oG1UAi5faOCsQ926PV4wX1nDcnPvfW8xVknfN.d4ZpCroSrRW
 V4xM4NjOvasmG.t7JjQq6H6bn4VsVd3vWq7i6AuldzGfydJGQZXyhESqFOUkMVwFxETM0D2WLzxh
 YPHWT.gfFWJu21C4FnDT87AlJDnRopMszCivx3MSWnG1rzbTEP0KeYLuLJRbokmjOR5xV5YfZZq1
 vH3nPYmS5Dd3XqKlxDwONQ5JOYV7uAcXyf4HdWc0sCVg91FLpGQtGHGD8to__cnF7TGP2jsLf7mj
 r9lSc2GjfQIK7Mg2x.qfHKV4LPUGMKKMpYirOLEzyRkqYYC1Y6zMLtbJeTAil5b3gRFWYY9Aa.6q
 8F39vCwkRc_t8NYKut.byQMuaOq7Mm8NuzlQSUGg4BlBivz.pBdQP_FvHPLTiXV6alDJBfuOVnn7
 iaBsdeIDHKA9EW521Xjy5UJv_Y9MgGUlZQ6IRqQKoT.PEp0SF6r.Yo_t1FpHVuHErAjQhkF2lnW6
 za4UvWbJPY.BAH7JWtu950sOMuFGfNYCmWqZFexclDCfl462xvoS.MMS8SvapTi6kvXMr2WCKh8Q
 EkQD2KLVKcEbPf4nDDzZ7lCnTVZ4GgXHdfJoqVSaywoT2defJfLBvBM5ZA.RUedkPJWeBlaFc5gP
 sfLfebHog13VpuE60HpaqFez0xs8qlNqowfn60vc.FQiZIZzL7XCEWAcN1lo7mw5mUZi12GcmH.b
 sMzEmv0F50OJ7fEfcrPAKaesyKwGrGeWluMHSJY76nVNqGjazkHdMyJ7qT0y.7g4uqhLzNnjl4NJ
 H2svNjMF0FAVEdg3GYIgzMS7f8Q2ZIItLffHjI6n9YzYDen_NG5AahSlZpeuMr_U8R5IceRnI1sy
 O7A61wr0AigF7JwV_bQDW.BeTs2rMJFGdNbdF2dSH48g8iGAsdxLqO.QzfmFav7sgK_QgKllfZDb
 l18cibVRaFkOVLFEU3RNTqR.FbWcbe1DFkF9qMrjn8guoCxY.ktlK1.Ww6PWiSNM1gitxY7d3oMY
 Xm3hILtZ.Tb10XE0t3HKzkZrjH0Ku3P8GlAOqjFJck_lMlWhJMtdNdUCeyDzP4bfZ_XEuq0ErOOU
 8ypg5D7vHwC.hD3qsef15GjSupL0J7pxe5HDDTVX9sbVL_DyDIiz0BZlUQRQNQDt7.VSf5PSMGyt
 TS8LuyMgrbeYyD80aYrLV2nEOQLOpHDf2wsSp.2D4T_ZydwdKFFFFIBtgIMRIovk7Th3pKiNWIKT
 x.QznLPSDCYbWRSTwAZVyOw0wHaU89gyW1yGGSaH1cohObygRMh4toOK2z_.Z4o094yZA6RruzmY
 txjg2ZmzQOhoFNdi3XRtQabjf5DRKajj.7aA4EqqGd_n_Vb7mDN_NQGVq_70hE1nJ37YQjLfeyOa
 iqQqc_prePHFunGPt1iK.lQd6_7avyt7kCk3me_6vYwHcpK5en837PdOWrCTam1ktAhSPd0udB7K
 ZF_xQ6VXcRK5zg8jtoItqlZinijkhN8iB1wrxNSvRQWRvGa5a7.M48bKRYJvFcJFnGGB4Mc81WKz
 ChvpXSPz_01Hynh1gqXEO5cRuguhdH.CRzZYruMTqYxEc4LKkvPCDssnKFMpBrVewcu0DDFTrlaM
 NvWcrnU.qcPhVvZ8FuKiBdokfvVXBcT1iroBZnGvavvPGAQsyFClCXjVDa_KHYU_GUzwPwyUX0Qj
 E1DK1evNUVvvn3unajXeGTfBl1wjxRR4_bAiBGmKR2pc2oSzwUXXUXeZTlzqa3WXJsPDe6FIDu1N
 5Wqxc935FToxMetuKUL8lXh.TmdA5mYJWMdLYiG19On7CijRlBJcq.DvNKm_2_o9tlsa.xZW7TRr
 6B.paKVlEh0IdcKKwLUgn6yNFjdI9e3_y7YZTWF4T
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 1eb25770-c437-41d3-9cda-7aa8f8f708cd
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.ne1.yahoo.com with HTTP; Tue, 1 Dec 2026 23:51:24 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ba7191a6b730f2b38f5e0f0cf5c10cc6;
          Tue, 01 Dec 2026 23:51:18 +0000 (UTC)
Message-ID: <5173cd35-2f08-4219-979e-29c74bbfebc0@yahoo.com>
Date: Wed, 2 Dec 2026 00:51:16 +0100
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
Subject: [PATCH net-next v18 04/15] net: dsa: realtek: rtl8365mb: set speed
 for family D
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

On family C hardware, forcing a 2.5 Gbps link speed requires relying
strictly on the HSGMII SerDes configuration block, while forcing a dummy
1 Gbps value inside the standard digital interface register. Family D
introduces a dedicated hardware link speed value (5) for 2500M. The speed
bitfield width has been expanded to 3 bits, splitting the most significant
bit into a new separate register field (FORCE_SPEED2), which maps directly
to a distinct per-port digital interface force layout.

On family D the forced-mode configuration (link, duplex, pause, speed)
is written to a per-port register at 0x12c0 + port instead of the
per-extint register. The bit positions of TXPAUSE, RXPAUSE, LINK, DUPLEX
and the low two speed bits are the same as on family C; the upper speed
bits go to bits 13:12 (FORCE_SPEED2), so FORCE_EN (bit 12 on family C)
is not set. A second per-port register at 0x12c8 + port enables the
forced mode: the vendor RTL8367D API writes 0xFFFF there when the MAC
is forced and 0 otherwise. This driver always forces the MAC, as on
family C, so it writes 0xFFFF on every call, including link down.

Add the family D implementation as rtl8365mb_d_ext_config_forcemode().
The shared code reaches it through the ext_config_forcemode pointer in
struct rtl8365mb_family_info, so it needs no is_d() check.

Nothing points to it until the family D info is added together with the
chip table entry in the last patch. Until then it is not static and is
declared in rtl8365mb.h, so that the build does not warn about an unused
function.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8365mb.h      |   4 +
 drivers/net/dsa/realtek/rtl8365mb_main.c | 108 +++++++++++++++++++++++
 2 files changed, 112 insertions(+)

diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index 390ff0a..a9bf4f2 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -23,6 +23,10 @@ struct rtl8365mb_family_info {
 const struct rtl8365mb_family_info *
 rtl8365mb_get_family_info(struct realtek_priv *priv);
 
+int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+				     bool link, int speed, int duplex,
+				     bool tx_pause, bool rx_pause);
+
 static inline bool rtl8365mb_is_d(struct realtek_priv *priv)
 {
 	return rtl8365mb_get_family_info(priv)->family == RTL8365MB_FAMILY_D;
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index d124702..5c2e470 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -346,6 +346,8 @@
 #define RTL8365MB_PORT_SPEED_10M	0
 #define RTL8365MB_PORT_SPEED_100M	1
 #define RTL8365MB_PORT_SPEED_1000M	2
+#define RTL8365MB_D_PORT_SPEED_2500M	5
+#define RTL8365MB_D_PORT_SPEED_MSB_MASK	BIT(2)
 
 /* External interface force configuration registers 0~2 */
 #define RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG0		0x1310 /* EXT0 */
@@ -364,6 +366,26 @@
 #define   RTL8365MB_DIGITAL_INTERFACE_FORCE_DUPLEX_MASK		BIT(2)
 #define   RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK		GENMASK(1, 0)
 
+/* bits[13:12]; bit 13 reserved, no defined speed value uses it yet */
+#define   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_SPEED2_MASK	GENMASK(13, 12)
+
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_BASE		0x12c0
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG(_port) \
+		(RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_BASE + (_port))
+
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_BASE		0x12c8
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_EN(_port) \
+		(RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_BASE + (_port))
+
+/* Per-port force-mode enable. The vendor RTL8367D API
+ * (dal_rtl8367d_port_macForceLink_set()) treats it as an on/off switch for
+ * the whole forced configuration: all bits set when the MAC is forced, zero
+ * when it is not. The meaning of the individual bits is not documented.
+ * This driver always forces the MAC, as on family C, so all bits are set
+ * on every call, including link down.
+ */
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_ALL_MASK	GENMASK(15, 0)
+
 /* CPU port mask register - controls which ports are treated as CPU ports */
 #define RTL8365MB_CPU_PORT_MASK_REG	0x1219
 #define   RTL8365MB_CPU_PORT_MASK_MASK	RTL8365MB_PORT_MASK
@@ -1729,6 +1751,92 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
 	return 0;
 }
 
+int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+				     bool link, int speed, int duplex,
+				     bool tx_pause, bool rx_pause)
+{
+	u32 r_tx_pause;
+	u32 r_rx_pause;
+	u32 r_duplex;
+	u32 r_speed;
+	u32 r_link;
+	int val;
+	int ret;
+
+	if (!rtl8365mb_get_port_extint(priv, port))
+		return -ENODEV;
+
+	if (link) {
+		/* Force the link up with the desired configuration */
+		r_link = 1;
+		r_rx_pause = rx_pause ? 1 : 0;
+		r_tx_pause = tx_pause ? 1 : 0;
+
+		if (speed == SPEED_2500) {
+			r_speed = RTL8365MB_D_PORT_SPEED_2500M;
+		} else if (speed == SPEED_1000) {
+			r_speed = RTL8365MB_PORT_SPEED_1000M;
+		} else if (speed == SPEED_100) {
+			r_speed = RTL8365MB_PORT_SPEED_100M;
+		} else if (speed == SPEED_10) {
+			r_speed = RTL8365MB_PORT_SPEED_10M;
+		} else {
+			dev_err(priv->dev, "unsupported port speed %s\n",
+				phy_speed_to_str(speed));
+			return -EINVAL;
+		}
+
+		if (duplex == DUPLEX_FULL) {
+			r_duplex = 1;
+		} else if (duplex == DUPLEX_HALF) {
+			r_duplex = 0;
+		} else {
+			dev_err(priv->dev, "unsupported duplex %s\n",
+				phy_duplex_to_str(duplex));
+			return -EINVAL;
+		}
+	} else {
+		/* Force the link down and reset any programmed configuration */
+		r_link = 0;
+		r_tx_pause = 0;
+		r_rx_pause = 0;
+		r_speed = 0;
+		r_duplex = 0;
+	}
+
+	val = FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_TXPAUSE_MASK,
+			 r_tx_pause) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_RXPAUSE_MASK,
+			 r_rx_pause) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_LINK_MASK, r_link) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_DUPLEX_MASK,
+			 r_duplex) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK,
+			 r_speed &
+			 RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK);
+
+	/* Speed is 3 bits on family D: bits[1:0] go into FORCE_SPEED,
+	 * bit[2] goes into FORCE_SPEED2 (register bit 12); only 2500M
+	 * sets it. Register bit 13 is reserved.
+	 */
+	val |= FIELD_PREP(RTL8365MB_D_DIGITAL_INTERFACE_FORCE_SPEED2_MASK,
+			  FIELD_GET(RTL8365MB_D_PORT_SPEED_MSB_MASK,
+				    r_speed));
+	ret = regmap_write(priv->map,
+			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG(port),
+			   val);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(priv->map,
+			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_EN(port),
+			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_ALL_MASK);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
 static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
 				       struct phylink_config *config)
 {
--
2.53.0

