Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964842;
	b=HVAZNspWcOsVY1J7rWGejwFpk8DhFJklg2gczKDCpQMffwp1Et6IVFsslg7akoP1CXB3
	 4L/iEmBQ6UxQ35/htDpmCUdF0zbOwocpGDcJ58cFmen1GL17GaVUL5lXuiIh/CrJZ6X7J
	 O15A/SE5azmwyWN40QM0SD+QT2Ce43CIt9cWzkkAZN/lBHt0CIdF9a5nxE7seLe92CH7L
	 tGKkAkilBshLrz6Cy8GYn3yzCZbHxrErg66YJA5jpqlwR7THg18LEcTkLLsja/j07OPyL
	 4w5jDoZd6PCszQQ/eq1mMGVZrobeoxp63bIgF8n4mNMULwZA+brD5poDtnQ4s+YEHIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964842;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=zOkOOimEOWE7q/EZLfSMRzoTCm2QXNrvkeJ8HsN7sP0=;
	b=NV/gObNoDShuPBBgtBI8ErnxZXg+PSik8Rilp0z6VtBxwzBW7RiqP91gge8XpLETV2rX
	 MutVBTPF69TD0kJbB9KTv2amxag9zTkbrvU59HF3PRo4x5kQSMYU4XZhu6qEPTv7PLUvR
	 yIGNcSeFzBVf0HbxnL/D1P8FG3Cynnv/rd+ZoDRla6OdbferQXp21NXdWlcMWMVfxxzhJ
	 +4h7zwp3tfwKwt0dhn/d0ETfq29nLSQefqgyjfbWGzxqoglEQc39TX0gsPKPl8VHbElI1
	 jp+ylReu41TPhO0i7odC+OCZI/junbiZzP6bj5UCVOlRiGl3N1je+wG1qF/T7qFZSWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=iCjsdpBN;
	arc=none smtp.remote-ip=66.163.186.205
Received: from sonic310-24.consmr.mail.ne1.yahoo.com (sonic310-24.consmr.mail.ne1.yahoo.com [66.163.186.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DBAA606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DBAA606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=iCjsdpBN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964840; bh=zOkOOimEOWE7q/EZLfSMRzoTCm2QXNrvkeJ8HsN7sP0=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=iCjsdpBN9Od1jgs0cc2SXg2zFBBVZ7gY1yq454qA+x+2QpHr3ydy54SQE/5VcbsvSMRRhy8r1TkVgOpBDL3xKZOC5YKcOIyf+l+EEfDcUUH9+g4JV2OHKmXOhvcvWMHMYtMolADJzvElmWoKNsRs3Clny8gBlUpMDmAmwYKprQEPGwNI4gasYyi2tYR5BfJE9PLcLGswT+Ddy34qVRSveQKxRcAlf0zE8Be8ppmOqjmULvM4rdvqfr7eqzKYzCuSWkUU/PmGI9asutG4bQGBtI2xvzTjHDvuW/7JI463muz6srtMiy7FEb2yJKux84qeg2dQXwG+r2Q1Cs3j4pYIrA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964840; bh=x/73aNBkcl4eeRKwxffU0FP8lpGLAs0eFz+0NLEI3p5=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=DD6/lRswBseSCilhsFaPZIiKvgJc1ojgbrnuzzbjxmr3zU1w+9Mx9MOjzuQZbunO1n0YiaU92kyZKpXyYKtO/ZxMppZL5snNZH3x3NaE/AzHp0N+FCUYTPHXi5bEUqJ0IPrfSKY519XHV5GYkQngqAIYa9ynEGswKF0TKW6iSCMKQHVhWN/Ath3nNZo4/uTKPTg+rER5ANGYEEC5DD9YTtyQLzuunaG2cTnwBGa5jjSfoXKThhqIxgjiwbhMqsH5L0UJLudi3QCa3KEQLoyNEpOCorAAX7s+J2NgGRRcE5DWVJa2gKlmHvLDrUBJ46Gx2qXygHqtCeOIH8HK18wwoQ==
X-YMail-OSG: E8Of0.0VM1lTvMamwTN6ZfJv.ZEaMfmcQ8Oce8WDraDqwn0CbpcbTTS6nMnB5GQ
 gcFGbdBTUY1AVjmmxtCfGPnno7fX1XU4cbtTuXtTVcSXLMba3s7r7_40pTgPEEOiXLjJqqByv4fB
 HaZy.bzAb5cByn5dmNdFvHEUF0MN1Nfd81SxX79jITTkBcqO8K5aj0mgLBfMHnhDQOxUjwYXaput
 BagwMlrHKJWprP_imovwvLA.oMCuVWhSVLcVTJBUJtNw5pZY53blGfN1DxlmMx9kv8UbgcgJMdye
 3x9abXcNNeA9aUvBJeeGDk1Yg0bAEE6fQGFHNTdgc7cRJxIbPA_XwM7HwMmu.dcC_jrNFyoiTOqi
 .orqcKwjhqCMKTEJy4OpfpDxQPEJ5VVH.XQL.M3BmsNoMyiY20pquYbc_Aotw5Fi4__EkwPIdmS0
 datM47VV590El9A5g0Ek_NoG6qVSeSPk0fp6.oO3eHewUSdetATnUBlUSx_sogPwkQbiNI90GC8A
 ifrh0SEBxqZQd_S0UIsCGQA0RWiNE2vKvGILFuV4OSjzIQN_u0w8arxbnM31IRZqyiLdHvF.B2aX
 dlmXufWRh0egaMR9ZTOpiIJ0kz6zjUIL6C3lvuPQ2DbcPDg3dPjrAAztpTR52SZetmsiV945d0Pi
 OOv6KBgFIzTwF1JAGpONOLgxBXAFZPC1o07zKwognh0s4OrBgdrQNk8PIrYIDo9_kBKeKmyUUtRR
 jQvmj8igRA6f_v.YLyEfGd5otqLcSkAsc3B9XoiM8fEy0SQnfJxWwuG1Bgji6sKKfjqGNzyhCPwZ
 NBWnZWBg3IIeSjYOn3ZAhKnqcbfyQRKPKF984H1aaa.GE8KYhPZcprDkIAcQq_QvEwq3OXerw_.j
 T6ZMRAU5xUNuAyn69mDJJmIhCvS1o_cgfxVQZApc23aMI5uAnp_ge5.plflgMy3ZXJ9vTTiCqK8r
 fmChhLp_sE08gMye3zroMogjkPgt8yMIl8CY.MzQwi160OYgcCZON1oJsOlACENRwbrAFLKbjUkf
 3t12dAHnLiaMx5YOU8NvLvHFftQcoxvIodrPlu6dt2xSgZ7BkEUO8eCw_iyUFbwZWfQtupXl3i10
 YzM5j3CaKSP0j_gwqhPoxQ9HHcAJXTpc3w11PpsfQi_l9QwZni0WoDXUU0j7akmXHir6l2GajtUw
 WWi6clpId5ariDiVNNnA9BdPA_wlLlhHdwmWJBBOba5lvF9vWe6.W0W_HYQ8AI2si3Hv9vOM8b81
 UJEPej5FxM8Nm18axAGGAg6KqXhJZDnqV8zxhcKYeuwgI5hge3zbvfQTQkSBbPCAZqIwRilYFFFo
 yv.sm3JMlizzOfxIB79II483zlAy8BaXPIe2NP4gqDgDNXJ9AioiGvmzTxvPAcYiHvV2ldf3lvCC
 WGA_UPFViPYcW6bwvQGgEvCDHpJhL.kfmeQfXiMmZ2uQwE4yvfX2u.HJcutmMkT6x_gzBasW5ikp
 vKtlFiyVZrmOKTkIHMBVbLKbeaFzQtQfuNKC96nituvzB4IkcR7tc0G.j2ejoLYEox6.r9717wIR
 eFpg6FDwczekiH8jmehdBGTdnE8r9dh3P7AgP5bmaQ3kVP74wL7Vkv1M1npnB.aQ4lnzkUO7yYrq
 Kq7iIc40mMlzuiRf96fg03m1isOqrSPSy8kKgJrS3F_NdfBBBaZ7Lxzsh_od3WpnlLg69WmolBIA
 e.164NL5JxnmkD7Nd_Ieq_yFwd77xLQdfi5F0XqKpsX..jLanRs6c4eR7I9BkRCt4kdChWZ4UGD1
 jugEK_jEVh8B0gZYpU6.a6NlrEHvkmGiiM_j6GQvfhalPeyVlJMswY67KvDVYXPfD7yydAKDYRSt
 T8tZqN2mO6wn4y3NSpYzqaA1dWfCoamTCkMOyG4kooHDTxyC1jI5pATr6Jgg7HXCyENvJpARp2ui
 hmjjhd.gcVJvaJvgZCOYjdaY4VFs65hnBuYe3ViLPkM7I3oWsB420i5jktC..joqoNQt1GczFem_
 ruc8nUce07LEHrCqkDErK44gbgpU45jNRDenbskI5grkAQGbQW7pbuvBwUBKeVq5HLq.65SCivp7
 Foy1k13XY6Ld9JMPUcK2WJnFEgdsNeTlV.gKP.Rl6_BYel0aErGq_2DoVaAmJoTvRn2AmTymw1Ig
 wLWPaBnkCKtLA2eNbSxnLrvVaxKdT8cs3dMBbdIsHtTYwok59uKQrjlTH3baF.aERAyeYZGhShkZ
 8QCAWf9SOq.VZZJH.T1don.8.52Ge58tRol2i2epbxQbA2qGjQc82HDejE0oxUtbSuQH.MdpPTZE
 T6HvtAlYDcPrZcitAFsX3_mee8ZBbJR72TI_tKA--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: e182571d-6dd4-4356-b826-e922b1866b3f
Received: from sonic.gate.mail.ne1.yahoo.com by sonic310.consmr.mail.ne1.yahoo.com with HTTP; Sun, 29 Nov 2026 15:07:20 +0000
Received: by hermes--production-ir2-7c4859dc89-jbbfn (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0a821a143201cffd980a6992ca5d6f5e;
          Sun, 29 Nov 2026 15:07:18 +0000 (UTC)
Message-ID: <030d0d9d-f7b4-44d5-bfe6-57c9eb289cf9@yahoo.com>
Date: Sun, 29 Nov 2026 16:07:15 +0100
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
Subject: [PATCH net-next v16 05/15] net: dsa: realtek: rtl8365mb: set RGMII
 mode for family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
Content-Language: pl
In-Reply-To: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

On family D, RGMII on extension interface 1 needs additional pin drive
and slew controls, the EXT1 RGMII TX clock delay field in EXT_TXC_DLY
(0x13f9, bits [5:3]) must be cleared, the pin mux in the top-level
configuration register must be set up, and SerDes 1, which shares the
pins, must be disabled.

Program the EXT1 pin controls explicitly when selecting RGMII instead
of relying on values inherited from the family C initialization table.
Set the RG1 DN and DP fields to 7 and 5 respectively, as prescribed by
the RTL8367D port API, while preserving unrelated register fields.

The vendor RGMII setup for EXT1 clears the RGMII field of EXT_TXC_DLY
(0x13f9, bits [5:3]) in addition to programming TXDELAY in RGMXF.
Do the same so that any non-zero reset or bootloader value in that field
cannot add an extra TX delay on top of tx-internal-delay-ps, making
tx-internal-delay-ps the only source of TX delay.

If the internal MAC4 block occupies extension 1, do not advertise RGMII
for port 7 in phylink_get_caps(), so the configuration is refused before
any EXT1 register is touched. This mirrors the vendor RTL8367D API, which
returns an error for RGMII on port 7 when UTP port 4 uses the RGMII
interface. The driver logs an error naming the conflict. RGMII is the
only interface of port 7 this driver implements, so port 7 then has no
supported interface: phylink_create() fails for it, and if it is a CPU
port the switch does not probe.

When MAC4 does not own the pins, bind the RGMII/MII pins to MAC7 and
disable SerDes 1, which shares them. The TX delay field, the pin mux and
the SerDes 1 disable are all programmed before RGMII is selected, so the
shared pins are never driven by RGMII and SerDes 1 at the same time.

The family D branch is not reachable until the chip table entry is
added in the last patch.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c | 103 ++++++++++++++++++++++-
 1 file changed, 101 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 5c2e470..e239894 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -334,6 +334,12 @@
 #define   RTL8365MB_SDS_OPTION_ARM_KEY		0x0249
 #define RTL8365MB_SDS_OPTION_REG		0x13C1
 
+#define RTL8365MB_D_SDS_MISC_MODE_FIELD_MASK		GENMASK(4, 0)
+/* Shared "disable" encoding for both SDS_MISC's and SDS1_MISC0's
+ * 5-bit mode fields.
+ */
+#define RTL8365MB_D_PORT_SDS_MODE_DISABLE		0x1f
+
 /* Embedded DW8051 microcontroller control registers. The microcontroller
  * can run firmware to manage the SerDes link, but this driver keeps it in
  * reset and disabled: phylink already performs the link management that
@@ -466,6 +472,31 @@
 #define   RTL8365MB_PORT_MISC_CFG_VLAN_EGRESS_MODE_MASK		GENMASK(5, 4)
 #define   RTL8365MB_PORT_MISC_CFG_CONGESTION_SUSTAIN_TIME_MASK	GENMASK(3, 0)
 
+/* EXT_TXC_DLY holds a 3-bit TX clock delay per external interface, for
+ * RGMII ([2:0] EXT0, [5:3] EXT1, [8:6] EXT2) and separately for GMII.
+ * Only the EXT1 RGMII field is used here, and it is cleared in RGMII
+ * mode so that tx-internal-delay-ps is the only TX delay applied.
+ */
+#define RTL8365MB_D_REG_EXT_TXC_DLY				0x13f9
+#define   RTL8365MB_D_EXT1_RGMII_TX_DLY_MASK			GENMASK(5, 3)
+
+/* EXT1 pad controls used by the vendor RGMII configuration sequence. */
+#define RTL8365MB_D_REG_CHIP_DEBUG0				0x1303
+#define   RTL8365MB_D_SEL33_EXT1_MASK				BIT(9)
+#define   RTL8365MB_D_DRI_EXT1_RG_MASK				BIT(6)
+#define   RTL8365MB_D_DRI_EXT1_MASK				BIT(4)
+#define   RTL8365MB_D_SLR_EXT1_MASK				BIT(1)
+
+#define RTL8365MB_D_REG_CHIP_DEBUG1				0x1304
+#define   RTL8365MB_D_RG1_DN_MASK				GENMASK(14, 12)
+#define   RTL8365MB_D_RG1_DP_MASK				GENMASK(10, 8)
+
+#define RTL8365MB_D_REG_TOP_CON0				0x1d70
+#define   RTL8365MB_D_MAC7_SEL_EXT1_MASK			BIT(13)
+#define   RTL8365MB_D_MAC4_SEL_EXT1_MASK			BIT(12)
+
+#define RTL8365MB_D_REG_SDS1_MISC0				0x1d78
+
 /**
  * enum rtl8365mb_vlan_egress_mode - port VLAN egress mode
  * @RTL8365MB_VLAN_EGRESS_MODE_ORIGINAL: follow untag mask in VLAN4k table entry
@@ -1279,6 +1310,54 @@ static int rtl8365mb_ext_config_rgmii(struct realtek_priv *priv, int port,
 	if (ret)
 		return ret;
 
+	if (rtl8365mb_is_d(priv) && extint->id == 1) {
+		ret = regmap_update_bits(priv->map,
+					 RTL8365MB_D_REG_CHIP_DEBUG0,
+					 RTL8365MB_D_SEL33_EXT1_MASK |
+					 RTL8365MB_D_DRI_EXT1_RG_MASK |
+					 RTL8365MB_D_DRI_EXT1_MASK |
+					 RTL8365MB_D_SLR_EXT1_MASK,
+					 RTL8365MB_D_SEL33_EXT1_MASK |
+					 RTL8365MB_D_DRI_EXT1_RG_MASK |
+					 RTL8365MB_D_DRI_EXT1_MASK |
+					 RTL8365MB_D_SLR_EXT1_MASK);
+		if (ret)
+			return ret;
+
+		ret = regmap_update_bits(priv->map,
+					 RTL8365MB_D_REG_CHIP_DEBUG1,
+					 RTL8365MB_D_RG1_DN_MASK |
+					 RTL8365MB_D_RG1_DP_MASK,
+					 FIELD_PREP(RTL8365MB_D_RG1_DN_MASK, 7) |
+					 FIELD_PREP(RTL8365MB_D_RG1_DP_MASK, 5));
+		if (ret)
+			return ret;
+
+		ret = regmap_update_bits(priv->map,
+					 RTL8365MB_D_REG_EXT_TXC_DLY,
+					 RTL8365MB_D_EXT1_RGMII_TX_DLY_MASK, 0);
+		if (ret)
+			return ret;
+
+		/* Bind the RGMII/MII pins to MAC7. MAC4 does not own them:
+		 * RGMII is not advertised otherwise, see
+		 * rtl8365mb_phylink_get_caps().
+		 */
+		ret = regmap_update_bits(priv->map,
+					 RTL8365MB_D_REG_TOP_CON0,
+					 RTL8365MB_D_MAC7_SEL_EXT1_MASK,
+					 RTL8365MB_D_MAC7_SEL_EXT1_MASK);
+		if (ret)
+			return ret;
+
+		ret = regmap_update_bits(priv->map,
+					 RTL8365MB_D_REG_SDS1_MISC0,
+					 RTL8365MB_D_SDS_MISC_MODE_FIELD_MASK,
+					 RTL8365MB_D_PORT_SDS_MODE_DISABLE);
+		if (ret)
+			return ret;
+	}
+
 	ret = regmap_update_bits(
 		priv->map, RTL8365MB_DIGITAL_INTERFACE_SELECT_REG(extint->id),
 		RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK(extint->id),
@@ -1844,6 +1923,8 @@ static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
 		rtl8365mb_get_port_extint(ds->priv, port);
 	struct realtek_priv *priv = ds->priv;
 	struct rtl8365mb *mb = priv->chip_data;
+	u32 data;
+	int ret;
 
 	config->mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
 				   MAC_10 | MAC_100 | MAC_1000FD;
@@ -1873,8 +1954,26 @@ static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
 	 * which remain unimplemented.
 	 */
 
-	if (extint->supported_interfaces & RTL8365MB_PHY_INTERFACE_MODE_RGMII)
-		phy_interface_set_rgmii(config->supported_interfaces);
+	if (extint->supported_interfaces & RTL8365MB_PHY_INTERFACE_MODE_RGMII) {
+		/* On family D the EXT1 pins are shared with MAC4 (UTP port 4).
+		 * If MAC4 owns them, RGMII on this port cannot work.
+		 */
+		if (rtl8365mb_is_d(priv) && extint->id == 1) {
+			ret = regmap_read(priv->map, RTL8365MB_D_REG_TOP_CON0, &data);
+			if (ret)
+				dev_err(priv->dev,
+					"failed to read TOP_CON0, RGMII on port %d disabled: %pe\n",
+					port, ERR_PTR(ret));
+			else if (data & RTL8365MB_D_MAC4_SEL_EXT1_MASK)
+				dev_err(priv->dev,
+					"port %d: EXT1 is owned by MAC4, RGMII cannot be used\n",
+					port);
+			else
+				phy_interface_set_rgmii(config->supported_interfaces);
+		} else {
+			phy_interface_set_rgmii(config->supported_interfaces);
+		}
+	}
 
 	if (extint->supported_interfaces & RTL8365MB_PHY_INTERFACE_MODE_SGMII &&
 	    mb->sds_supported)
--
2.53.0

