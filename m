Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.190.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069345;
	b=ECVNVuH0SHS2MnTpsgeUnGVJz0donbNNzy/wede/nEdrO+CJIccbpxyZnH6do5jD7nly
	 x6H/HIjiKaiTfJx64ytWNw7M+lo+nszbl2vZqm97GR+dp/U+z/oxy5WAvsETncm1/IhHI
	 Q0LdIwXskOmdwbuz9BqlZBJoUnMkQr/M7hxe65o1HFcxYy3HuaaEQOBlmTdEP18SLg8xA
	 DqS1pEvO8GiofjOYlzUxiQzLoshW5DmlJ2DSC0+44kxVb5tBPekbCJs+OzEVFgda1cgKs
	 FSHMKBfG7Knf8JvdLaYnmFqcXHAqOqikZjyUGdur9jGL+WsXe+eIh2K0pFoS9ATi9tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069345;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
	b=VJikVdZzEN0ajEsXOka7fK3X9c3V3hIXK/e5PEzmhXeeSjz79vPT/NgMFdqtKlqP9pvC
	 OPilwwf+F162+UuMa3EFybJ71RhcDobzirpnkH5p6UMf62UDZnnS614IczrHMN45Ezi/d
	 8SJHfOUA+w6x3x+a1+6ocyeINlxbK6eRoy8bIB0toyX3zr5SSaaeMr9kFgcBqgOVBFLFG
	 cGH6WN6OltykiHaxufHX+c453uZfW5WQCuqahaiGtbPxyITJocEC0ckrDqY75QZTJKjZr
	 e7NvLFsglcTyc01RYDP1p/0j7vZRdt7ApX0HOtH3T6gm3ujMgJonj3d1pEsILgatpYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=r+aRtbXA;
	arc=none smtp.remote-ip=66.163.190.32
Received: from sonic307-9.consmr.mail.ne1.yahoo.com (sonic307-9.consmr.mail.ne1.yahoo.com [66.163.190.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3E79606A690
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:09:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3E79606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=r+aRtbXA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069343; bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=r+aRtbXAf9oCDHg8hwLhsAnTID23N10neA/wX5OIK91L+BLkYkqiiamCpWMyM7901WMTUpwet3DtxuF2xnzKxKQSJqu6UiaiZMcQebfCzifU2a3kDhRCYUIbzSEfE7cTtKH8PIWOnM8s65hL6scMdtoWFPWToG36iME6rEbphba1kjpfw8nXrbAfQ8lj7W84KOwv8HeULzNe84tsaX3NRwJenRo/bAnTNb9N3xJ74XqqaBNzvzPh7XDQFT4NfK4+xcnLlAdOr/AFIzFlp8z7GLxHL5Z/rz3N6MoXyiqXX06zGM7FJgEbvGiGS7LKNTYK0IWJDxAJHCIL56v2ut+SOA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069343; bh=i8Gqr4QI0UgVlhU+mNPO8OtqK/qZ9UP8JM8OC2O2QVN=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=PD1KvcTDuIFQ1NK0PGig7CKszFdBHmGm0nou9b3zLiTCew9UC7RGktNc7T27lD+u5hV6Ky8IO96RwM73fe8nujjJZDYt53yCL6xGNhKRLLhbJn5pUpUwTZ9a52jS7KHtojeCxxexThdEKjYVvtL6vsZCRcCcTCfN6eAr5OYbk1p8ug/TDoiUB76wEkYxkv/Zq+/nHKoiBRo/rOR4JMIKQ937RSGnvs/Qzo1nHkuvnzYjPjCUBD+04QfY1439NdAUAzbOtwizvUmndk78YFyrOPzkcRMDdyJr1HmbBLvIQ1hIkTdLn6IDJqSki55nMvH7U5D2wCnQMKBzAI5jHhC30A==
X-YMail-OSG: axeMDbwVM1mlda8VzdfO_xHhFICSIMsvbPjFjpR2QjlB5wYg7_i1JYLVi0hpk0L
 awSMWQNHzAlGT5RsOg5mQhiCeoKTrDmoEPH36rJMt6TfHq7Dg44NbQDnlYvi06qt_CaG7SJw3xgy
 9Dol3oyNU0hFFnOLLYooZrL79ctBOKdtdIcb8wIq1YCJjVnBmgo.trxHJzy9MRDrLdaFfob4b4hK
 8Estd.EnQEqk6EdUZOxiRniloE_rSbJfeCHIcNAL8jWjozdpBgJZVenmlnBTIjmtK_oKbHEAeP4q
 xDKz908tKJlKZpVxFk1cAChdLDg9gq4Ry7TFBdVL05EDcVNz5iaPDwOvEdbwJFv2dT8rTczgovd0
 rhjjIpcm31gC.HrSgUY8P_54e1DYWfV5nt5YUWSHJxglIfMhcI.Pr6ZgCI7TNJfFzX5veioAKgvk
 w4mVb4x2eor93wzuBmfJ9DyxHv2Fz1QHbI8RgeRAIiK6iSIgIpJPKU1HIPrAvmKTBre.NRnpexgG
 bZV58MfzyHc0BabhR1y.4NBwXfJkqcjDm3PfEb94v7sBw71_2b91lMDNwHefHfPoX_IC83.SRpeq
 nF6ZhW9RgOaVl7_VSYQwXkTTFkvPspiWlVqQ0N0Yom8T1ZcUNL7WC5M6QsR3DEcqyVWzZeO2PjHj
 _eB_1wfvIiXBCGzBiB9mvJy2qrNHoX.D60LcqLDSOn6w31hi_bI.dALRzNUaN8jPz1FxEU_NNo9Y
 exMBaKKYkTmyYWzF3kR43_yUNki4RvZjip9jBz.6kgCPees9Jnb39zzFcC_eIbiv9kbACOevwkxj
 bL5_WG.IpA4_sMS9dzM47xU0EYghNYy_nVhf68m.PJXWF5Mq3rwvSoCTp1URBlmxi1zMCe4.l0_S
 e49pypJQzLBs5eEDwqsW1WoNtINUZkxFzJoGp.LoqtlpvtGuTRo2.8_NSt6uOqDuy_bf7aVTyG7i
 T0WrEuE75qY6_mIYLNUqw.3UDRjaMgDulAbB5TO0lRQadRZfmiQ9rx_QEAcDtuh5dyaLcJ7PfqYi
 zesYWXsa8EpjUK2BTmXqyjHUq6Jw9m4U_vT2e0e0sSMAtnJ.lb1ydFyqK3m2vh_QpwVugSuse.yo
 3P3hfqmK2ZegmbC3zihG93MKAvNgIow.s_DBOV1yFE_Q08gdR7iXC1RRtWzAn_mr7liF8Ypx_BXu
 EnKiiTHmAopBn5hI134ou3esOnBnh8RLGYq2WUrUsb6pBoHgQFe8ASBgrC.rhgI3.VT9_y7JX83Z
 lc8f8jcDpnX75zp7luLd43u1WImJ.cp2bEJD7TF62ruAY6rswbRjIJpMk89KOKLgsgQrpbqiX_.B
 ZaQdvXUuipw1bizB0e8GXeFsIHgfHaT4HK1JLCD_WqXPHR7XPLZ_zKhaX6hy7yH_5gxV3k31lCSA
 PZVcp6OpkPQzM34i1Casemah1zHfh3FVzuGUMXJ.Voy9LV89Pv8YpZZPVqTW95jjmOfopH2dJw8b
 pHSfgOam2rwXdo36ElO3GO1qogrutq4IIvwMM_1eJGF95AZe.ajoNF.27eRhUxBzY_r9EDeIXd4C
 p2HNz_eYKlviaBgapp7cRjNX5ZGT6FPbnQQN_m.JRlm6uKU7UXkewgLwQCKFVd24Pdmox4HflX0O
 MgMHHXWi_w0RKFItDoo3kuUmmjLc7GNaeHgL3ksepCjbJppHoM1AYLwx0J0EgEWqBBuKpuHeJRfg
 GQzmfLBhrzzkUM_nE77tvZM6BJ6xKRgGHCxwJfYWHnoFBv4vdIooOa6AmKixNoqARoPnrL8L1rrI
 okgxFkutoLPnakvMFvyrfX9xv148LtjRpfxvtm2xD1oATQWH8PdXaNT8u6f_JwEtVNnn.grxesXo
 6n2ydvWIsAbTjZhknx0KwpB4ZtIP5j3DERQuOmHDOZbyyWAmUPo.ONispWTEf3iPwfE5YhJLIF3B
 KJGuZnRFlsrdOJ3g7FUBwN4BuWPVAggVcToBLP5puC95qurQAuOGQHtX_S6w0_XY.VMmcJhxE9c3
 3hevBV2JA.MB1it9hHTwZcrQnczCqWsf8hfyZ0JcZEMfp5R8EY1OJy3s_3uPn8v.mxVRZq00vxkP
 UhwsfwA_pe_UDolTN7MD3H8HYGTe_Y_gcD3i_Nj0XHK.F34k.4EO88mru.o9rcaM.b.hkHbVeNwP
 vNvflIJ3GONVdSOTYESdZM8yTIlScePZxLqdWNF0R1ndt8W4DwoDcC1EgK4GN4iwy73FKTZH1wum
 qUTJYyeHT7ev_WbnYGslWsgcgYUMX.MQJR0k8q5LBE.IDNx7k2UlP4ShEA6.YElRel1SBCtADtLv
 tUX2Ddh8PPy51g2zvkcidS_KyhZeMOtksLt5WzyfM8Q--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 9fba4ba4-f19a-4ac1-a698-b34418d9fdc7
Received: from sonic.gate.mail.ne1.yahoo.com by sonic307.consmr.mail.ne1.yahoo.com with HTTP; Mon, 30 Nov 2026 20:09:03 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8b41667fdd8c7e04803f0eb16d128817;
          Mon, 30 Nov 2026 20:08:58 +0000 (UTC)
Message-ID: <0f620977-30d8-47da-9c72-1741eef70b5f@yahoo.com>
Date: Mon, 30 Nov 2026 21:08:54 +0100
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
Subject: [PATCH net-next v17 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
Content-Language: pl
In-Reply-To: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Move the external interface force-mode configuration behind struct
rtl8365mb_family_info, so that family D can provide its own versions
without is_d() checks in the shared code. The existing code becomes
the family C implementation and is otherwise unchanged. The
mac_link_up() and mac_link_down() callbacks call it through the family
info.

No functional change.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8365mb.h      |  3 ++
 drivers/net/dsa/realtek/rtl8365mb_main.c | 44 ++++++++++++++----------
 2 files changed, 29 insertions(+), 18 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index 7b0c710..390ff0a 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -15,6 +15,9 @@ struct rtl8365mb_family_info {
 	enum rtl8365mb_family family;
 	const struct rtl8365mb_jam_tbl_entry *jam_table;
 	size_t jam_size;
+	int (*ext_config_forcemode)(struct realtek_priv *priv, int port,
+				    bool link, int speed, int duplex,
+				    bool tx_pause, bool rx_pause);
 };
 
 const struct rtl8365mb_family_info *
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 8c59b1e..d124702 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -348,15 +348,15 @@
 #define RTL8365MB_PORT_SPEED_1000M	2
 
 /* External interface force configuration registers 0~2 */
-#define RTL8365MB_DIGITAL_INTERFACE_FORCE_REG0		0x1310 /* EXT0 */
-#define RTL8365MB_DIGITAL_INTERFACE_FORCE_REG1		0x1311 /* EXT1 */
-#define RTL8365MB_DIGITAL_INTERFACE_FORCE_REG2		0x13C4 /* EXT2 */
-#define RTL8365MB_DIGITAL_INTERFACE_FORCE_REG(_extint) \
-		((_extint) == 0 ? RTL8365MB_DIGITAL_INTERFACE_FORCE_REG0 : \
-		 (_extint) == 1 ? RTL8365MB_DIGITAL_INTERFACE_FORCE_REG1 : \
-		 (_extint) == 2 ? RTL8365MB_DIGITAL_INTERFACE_FORCE_REG2 : \
+#define RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG0		0x1310 /* EXT0 */
+#define RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG1		0x1311 /* EXT1 */
+#define RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG2		0x13C4 /* EXT2 */
+#define RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG(_extint) \
+		((_extint) == 0 ? RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG0 : \
+		 (_extint) == 1 ? RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG1 : \
+		 (_extint) == 2 ? RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG2 : \
 		 0x0)
-#define   RTL8365MB_DIGITAL_INTERFACE_FORCE_EN_MASK		BIT(12)
+#define   RTL8365MB_C_DIGITAL_INTERFACE_FORCE_EN_MASK		BIT(12)
 #define   RTL8365MB_DIGITAL_INTERFACE_FORCE_NWAY_MASK		BIT(7)
 #define   RTL8365MB_DIGITAL_INTERFACE_FORCE_TXPAUSE_MASK	BIT(6)
 #define   RTL8365MB_DIGITAL_INTERFACE_FORCE_RXPAUSE_MASK	BIT(5)
@@ -701,10 +701,15 @@ struct rtl8365mb_extint {
 	unsigned int supported_interfaces;
 };
 
+static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
+					    bool link, int speed, int duplex,
+					    bool tx_pause, bool rx_pause);
+
 static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.family = RTL8365MB_FAMILY_C,
 	.jam_table = rtl8365mb_c_init_jam,
 	.jam_size = ARRAY_SIZE(rtl8365mb_c_init_jam),
+	.ext_config_forcemode = rtl8365mb_c_ext_config_forcemode,
 };
 
 /**
@@ -1649,9 +1654,9 @@ static const struct phylink_pcs_ops rtl8365mb_pcs_ops = {
 	.pcs_link_up = rtl8365mb_pcs_link_up,
 };
 
-static int rtl8365mb_ext_config_forcemode(struct realtek_priv *priv, int port,
-					  bool link, int speed, int duplex,
-					  bool tx_pause, bool rx_pause)
+static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
+					    bool link, int speed, int duplex,
+					    bool tx_pause, bool rx_pause)
 {
 	const struct rtl8365mb_extint *extint =
 		rtl8365mb_get_port_extint(priv, port);
@@ -1706,7 +1711,7 @@ static int rtl8365mb_ext_config_forcemode(struct realtek_priv *priv, int port,
 		r_duplex = 0;
 	}
 
-	val = FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_EN_MASK, 1) |
+	val = FIELD_PREP(RTL8365MB_C_DIGITAL_INTERFACE_FORCE_EN_MASK, 1) |
 	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_TXPAUSE_MASK,
 			 r_tx_pause) |
 	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_RXPAUSE_MASK,
@@ -1716,7 +1721,7 @@ static int rtl8365mb_ext_config_forcemode(struct realtek_priv *priv, int port,
 			 r_duplex) |
 	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK, r_speed);
 	ret = regmap_write(priv->map,
-			   RTL8365MB_DIGITAL_INTERFACE_FORCE_REG(extint->id),
+			   RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG(extint->id),
 			   val);
 	if (ret)
 		return ret;
@@ -1832,12 +1837,14 @@ static void rtl8365mb_phylink_mac_link_down(struct phylink_config *config,
 {
 	struct dsa_port *dp = dsa_phylink_to_port(config);
 	struct realtek_priv *priv = dp->ds->priv;
+	const struct rtl8365mb_family_info *fi;
 	struct rtl8365mb_port *p;
 	struct rtl8365mb *mb;
 	u8 port = dp->index;
 	int ret;
 
 	mb = priv->chip_data;
+	fi = rtl8365mb_get_family_info(priv);
 	p = &mb->ports[port];
 	cancel_delayed_work_sync(&p->mib_work);
 
@@ -1848,8 +1855,8 @@ static void rtl8365mb_phylink_mac_link_down(struct phylink_config *config,
 	 */
 	if (phy_interface_mode_is_rgmii(interface) ||
 	    rtl8365mb_interface_is_serdes(interface)) {
-		ret = rtl8365mb_ext_config_forcemode(priv, port, false, 0, 0,
-						     false, false);
+		ret = fi->ext_config_forcemode(priv, port, false, 0, 0,
+					       false, false);
 		if (ret)
 			dev_err(priv->dev,
 				"failed to reset forced mode on port %d: %pe\n",
@@ -1868,12 +1875,14 @@ static void rtl8365mb_phylink_mac_link_up(struct phylink_config *config,
 {
 	struct dsa_port *dp = dsa_phylink_to_port(config);
 	struct realtek_priv *priv = dp->ds->priv;
+	const struct rtl8365mb_family_info *fi;
 	struct rtl8365mb_port *p;
 	struct rtl8365mb *mb;
 	u8 port = dp->index;
 	int ret;
 
 	mb = priv->chip_data;
+	fi = rtl8365mb_get_family_info(priv);
 	p = &mb->ports[port];
 	schedule_delayed_work(&p->mib_work, 0);
 
@@ -1883,9 +1892,8 @@ static void rtl8365mb_phylink_mac_link_up(struct phylink_config *config,
 	 */
 	if (phy_interface_mode_is_rgmii(interface) ||
 	    rtl8365mb_interface_is_serdes(interface)) {
-		ret = rtl8365mb_ext_config_forcemode(priv, port, true, speed,
-						     duplex, tx_pause,
-						     rx_pause);
+		ret = fi->ext_config_forcemode(priv, port, true, speed,
+					       duplex, tx_pause, rx_pause);
 		if (ret) {
 			dev_err(priv->dev,
 				"failed to force mode on port %d: %pe\n", port,
--
2.53.0

