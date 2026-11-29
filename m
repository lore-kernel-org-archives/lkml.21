Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964825;
	b=3wlBEJ1+KzEzprHBgmQ0UT7wSthLY/6yvRNdcwb9gHSVctaSO85Hipm8alrM9drMpYBM
	 Z7ov166dO4F45c243ner2hokgckDKeRnmtZCsVHHYmDA3EW2yj9WSZP3tEhdhZgQyWYAn
	 6bFohCaxSYhbtSQhr3gcyEG9iApi2ruzABu+pUrm4Rv8R7pzvkAcSHAoHrUKt6RuKdSbh
	 CX34A09vmTBPOWp0uWys5d8GFsaWQFbbUD8YE3SBnfvNIKQxqqp/w0vxjzuFUhETP3ccP
	 2j5+Q3Aki4mPEUXGf6/Mmn9ItrcodFGcZzAzVU0z1tHZCD77Cz4Yz4xwScuW0WxD3yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964825;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
	b=KEKEZeWANwtCRDmXMVMLLW3X1xy2NlbD1wAkwkMnDXpXvD+5Jf+rm6x1KcB08ZblZABm
	 cQ8hu6aQQHAPS/0Ujn8EchOXZtTJgabsrsuSd2cki4885CrJG3VNGRGcdl9chaeotyfPU
	 3PORzD/E8xPYHYhlIHaayNsH6/dXdseGVy3XiNelLXGSj7jRp1IV0VSNzkf9yDhOga/hx
	 yyYPXAE/3YhwABRv8/tGPU9i7Pf2+1i1z/I1g+E0IRRIKcri1Jyweq3UWBqwNCZP4vfFA
	 b0HfCt7SL7dfQN5GbvekhJnNvrU9av1sA2X74eCJZBA+tURbq38VYxK4FttS0gyiZiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KzS1Cwrr;
	arc=none smtp.remote-ip=66.163.191.204
Received: from sonic312-23.consmr.mail.ne1.yahoo.com (sonic312-23.consmr.mail.ne1.yahoo.com [66.163.191.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DC2D606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DC2D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=KzS1Cwrr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964824; bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=KzS1CwrrL8SjsY8h9iR8E+8vaRMEzqbZdqs+b0/PY3lbVtQ6DsKsxNA1o06zCKZa3gjibkDZ/bLt/uSkBVdSmNveMz0/V1qIJAu6Q63T6ptldTNYql3Yz6eQvM1JcV9/skW/tgcaiURPpjfay2Qq7VLoVGLnIrSEt9r3boS/5EH3afhNlZwR5xnuubInUshXZEacD+xbMK1yRE9lUIt/gkYGMT69UlGGsLXxWOTQ6U8cddHPmuhRJvfSt6n8+R80cEaUqnjO5QBocLApNG2tMw72ZTWR5ZJlCoVmpdIMlyA4UtIG+525jMg+tjzC/d1aMp00RA7WUJTN25Awz4aBxw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964824; bh=W8+qUaKDGd3JW2G9Puom9zY+bO83pga5qWhTOcMFOY7=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=NICRabQ3ZLwXOiP2FQFIfHXROdaRclkF5AVXj5QrTXpGS/hbPqlU8QVev5R/EIXUKD30inr1mU6jEoHZ2VeZLo4t36ii52R67/RCsSn1Tvfjtm0kgEGeCWvFqHGcwyrZ0JQnksd6WN5hFCoceScCNO4CBggKopwjMsREnUYbCWSX5PRfkN3UZJb2XijuO1inZVHCONZ6/+NAocLxbtXwAtxys+GozHCkksdmX3lB1RotFXQZ0E7c3iZXHU+YLuYuhn1qP/fPdyPNSWwrxQyWVCqpm5oqSwuElt1a/4eoYXSxBgaaIEtEo9cb+9GGuXuvTED39c3+AutvAyQDFYVdQA==
X-YMail-OSG: WgU9lNMVM1kWbWj6PFiYD3adXI8QjkpyetFsz6OnkXloAqVRu.y1cu8g_8wiqKD
 qN3o7LC7RMr8.o.FASbKlIKc6_Em6.oFgi3.xoUZbr6gu.LdcgHV0lyg_OXCs8ppp3ftTlTfkzxx
 VErWmDPcMnbkh0YF_OdGH9FtJ4F9mxuk2uUIBYQQ1nt0uYAJKU25WtzUVp_SpGsHl_HPH0PM0IuP
 .F.S03mb_BxuFP8bZjnQM7p4.ui.CDWWJbal9NO4AMfbB0WCKE5AMYo_5pQ.huSb8XUTtLuAuHjB
 mDvXHYgdJgw4..ePaPxkMb141PqnWalKJlFUSj7sPNfLbhOhukP.ZjgUkz3G0XgnezY786LQ9F._
 Z9k2AR_kq8pgGitD2ZSe4cqsvNRIUyVDWLg_Tktg9R1hBmgA_gLqymTb04GrhdvC.DQfesPgReSd
 J2gDQF0eKsEQAsKtSxl4X1q91dP_ZPwAArGQA4gmpoD.L8pcMWNBKnO8iv9nKpK6YzaT.BC.go.i
 F3_oBFyZTMA0drCe2xI4qnhKNChkf60IkMd1hXfkfkmVSYM9eGmNjhQnT75Szt9UdxOUtnsqtroj
 9JG2uHDCgmBIjvDoQeDnWx3vfgIzrCWI13hjfRIqGTFOm5pZMwLv_42DvgswnrtM65ihFLxv0gFP
 lrNruMQpiOXjDSrrHQogrXttR8fF0Jt20kBhPHIW2ddV6avF8GKDiTL38PT.8nrDvNTaj1PTQHxj
 160.I.ELPbuNGLR3KvOnRaKAXOrALlYrrug.FMsLdvywZE2F103SRHaZvy2d1tRdqkw6nP0LuTPy
 o34wIXYfAYmVj3nd3NgeoK30FDlmzhsOF33S5DkJjc8Q9IDdQEHM68xCT932XVV73lu9kgcwEaPV
 3fc7endqApiIGqMtYo.jM29R_uUN4HPkzPHQeps0rdqv2J.dXht2XFaONnu1jtwB6bSLZRzn78o3
 r4wu_Yws6D1WPI6dk.tvBaGMN33w6IxclU3LfEyNad0X3JeKIIKDkfXiEvgA3YfVYFRP3GIQENws
 ROTryNreYnP4VqT9TyIHG8WHNM512S4d2YdCFhSB.7CkxnkjxLigBxnvEIDTWEIaoXer6du0rGiN
 khgqWOKId4dtsU_NKXHScr.5KkH8DGbsLjnBreNqKwSOog9GArUM.6lhfTBw6jDIfyU43PbxxzB.
 fzLrUykChp5tFF_.RJfE.5ZTS0b4zkdfnunlZfJjcmn5VwiqCWBf6OSZdZ36yUJF9wKQetoiIW4Q
 fPPBeB_cLBGIicmU4sL1JYCsb1dNRL78SNjFYQP3joIEwg5x7kK0sDSwFep54wsbM9xdnW80ysjo
 ad.0DRjBbxT7uFYCfWAaXAi6cuDS5I9JoDObrmlobybldcQ7lh7Bo.Ewe.jumMX6C2XZHJuoTdZ.
 gdzgUPbQH9XtaQ0jgC.9f8U77nbWJx5YEgJj5pQt88lBn9TxY20m1DYEAA9dv4h5qCQUpYDXOqzK
 jp3JDEbYbdCOqpOJd7n_KA92bFABrVHz0zfR_TrmYGpAAgViV1F0LobO68yfUgDsZtrUHdL7Ry05
 bDmV8VFk8yrMlvSWmx94NxHN8OHbJPoVrGOowizzefa_ZnYYTpPP62pcKMEYsugVzm.aelQYiYip
 GnObeP96Bqi5_lw56.Y4c1OzobSxfru8qumYOkwuJEh5lVbgK.3j8vXEnb12mX81TYCpUgipK_u3
 Dvv8YXU7AW_18FNUBH5nddqZuai5DQETt_50nlXkG62k2.xHeA.zwNmgiWqQVsA0zBBzGPs4hx_e
 hnbCMmr6J8vDQ_3TKKigKfDqHIY5MdRSLj4A3aaT7TyImMMbfocdArGX7UgykdTkAhp.x_Rq_9gT
 GfcIWOtAiAknYTmPCCUyygro_tcYbd9rRzv80LgCkIn4YvUMHPqGTt6EnZYsVgGUFHfasdeLyZWo
 5dXGQr7YT9h9FENLh0EM1XCfILSMrvMlwdTNjWw5qdx.Eqcc2JLHMIvF2MUP0qHJY71lMKTQUem5
 gLWLhR.sbudu32.0afqCNVcfXsAJrcSjFbnNBYM6ryuzGyRb1I_mpLWWb_3sKyHh4Bx8X7DNqvGf
 YD7tfA3BQO_yiz49PK8djxmUYl8xuBoB5Ut7ZCdsBnglUZr6p1Z5G1CnLXrRAxtAIyZWwjmXXCJZ
 tI96GmXKxRi5kjkhYC_V8y7M63YSYfm8G1wMoF93ZLXj3Un8VHQ4psHXFoANNH8UpeN1KADw.pGU
 _UHQQK_e7zOIB7SvGvdXEGgstARf8XXvEwELJxT9axhT3wwg7Nc_hoi4cc3kntW2tysP_YS2rSET
 wALZnLhl7ncm2QPtifHBnejrEtgZ3EHXGIo_.uw--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 3c7f9d4a-6f07-49b1-b2db-fff46778731c
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Sun, 29 Nov 2026 15:07:04 +0000
Received: by hermes--production-ir2-7c4859dc89-jpc6b (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 6aa8edea2c435ff0277586adbcd6130b;
          Sun, 29 Nov 2026 15:06:59 +0000 (UTC)
Message-ID: <12ac8542-fd62-4217-9640-1b94a4503e37@yahoo.com>
Date: Sun, 29 Nov 2026 16:06:57 +0100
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
Subject: [PATCH net-next v16 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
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

