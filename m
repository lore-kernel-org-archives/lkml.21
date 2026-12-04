Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421853;
	b=5p/IHkLmnuH54uuun+Ny/hpZ2jIhqZPaRCb6wUUwWxb1o4hvpsmzxkMgpN3CXX5u/w4z
	 fvMcjEpdCFXY7+fIwByjYfOwZDUN6HgAkH3ywB5OsGNeMsubdC6mJNZ7/3U6Jxe5tb91L
	 0fS/LDkjzBzZFnXd3fvfqh3xhZwKb3vqEZTtP5fekycNeXx2XiJEfdgSD/bIBAVCZhzkM
	 EccLnV6Y/tHG4j2v9Sf/FaS8RS439OdcrCNpnh9OUWwg2pV8bhkc8MNAffMMzBKRzsqrj
	 wgThCAAzuRvY+D6F5QGnMQ9CkU0CW9+JGrrmGPoX6q9fd5iZHQINg2fZPzYGVWbkrBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421853;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
	b=i9YqenbbYe6XGj2YpolMYKiGfwUiVvvlqWVt/IXgWICf5TxJR8eLuZXVMQARSFiXWGXK
	 KP5NAYMBLjg2/PB3k/VXf7edCOFHd4zomLgYyTujqSSI8GSWQi3qjijZWWcaDy0julM1C
	 bSMNbUDYU3Hqbzw0y8LuqjQoXxXg2bJ8fsgmVdO8ak0i/m254zgQ5Zl87ofQwNo9FYEUq
	 4YP8Lo5Tu7UdeT4CyKioQievJtsGGFYuW7+wiQubd9FoncfV5TIlD/2ThgM8AIqDlnzeI
	 RsSH3wG3kaFQQ98Tr8qNJDGbDwYeoV93uzX7x14HNtoeqbiYIBOzo4Ft5tUc9eQ8KGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=QSoZMnQ8;
	arc=none smtp.remote-ip=66.163.191.205
Received: from sonic312-24.consmr.mail.ne1.yahoo.com (sonic312-24.consmr.mail.ne1.yahoo.com [66.163.191.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC659606A336
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:04:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC659606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=QSoZMnQ8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421851; bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=QSoZMnQ8NzUcS/J/lRkxijxHZcHkhLT5OnXpoTg9Gm3lq/hU0rkONTfDXXYVt5/s88HP5SvI/Jk
 y/a2+bFB1LcXElewxLYmN0xOjLnX0cbaT0VEf9Z+V8QeSv2TcpqVeCmPWtWIn1N5DTXfME8+V6qBW
 m87Wk1Cj1vzh/A+lOulMn5w8XV0bb7FHP5Jqmp7972yKSHvt9Xwk/YWGsBWAJ6iuuaCvIsEXtEf81
 BOe3nqf0KdqrxwVDw537u25vRKPuyVIw8bm5/oRsCd8ioXHU0CVDbVa9ANjb5436B+gEq4h0R/rFG
 /0KGsaH7CNWlIfsK7nvBIJrdTMgdpb/KaHSw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421851; bh=U+PfX6lK+UNDMCdJiUeIlJJy+N+m5jCo+Q4JCT14r3x=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=LqElhT26fu4S2fPRII5cM622JOO
 h/nQaO6sttxhA9T+2V1HPMsmkLaxCzAP4hqMmLd+Y3hikBFQi7/2s325pSkio8fhhHv1ARB1I85IP
 OCowb9llDUVb8lMzK9dYH/4nlNtfQeWiBekywbMXfL6OfhRLj3m+zrkpWFoUz5J+uahmC8p4xL6vU
 opHlNa/GLHVySXRIctCEz/ognHjJcH4xjzFORtyoyIX0FOt9JCOTm6dteU2ZbZuilO1K0+E/BuvBQ
 ezML5iEo8mmq+HKMpgbKdt19EWXILKelf91H6fnPyVyLlmlS7EjRy0qkWeH7XXIVBD9EDZPOr8qpL
 tG+Q1jA==
X-YMail-OSG: XS.XQIoVM1nqgwRQhhLPLYwDHQvDOVJthKfUF2uWunPIozpul8NsvgYOsSDkizk
 xJlJk9Ag0U4qspWrT5cT0kP5Ytg9.nBlfCIjVlN6gPmJ8Ze3j519gSu1AN58c_fVpcXZj5eiwlnW
 Zcq8GAFzfnaTCPihSscRK4bChsAmz2KCId5ZzWTVnpzB2Fe_ghRVZh9AjXhcNB6lvI1cDB2QyxSm
 RH7EGGJYNcFNG80._NUS_HaT50I9n2wY86X_GdsDSsOa.L.miu3VH_QTCTOq7l759I4.hjnRXsga
 2xKmZS1JWytuHHKbfPuHPymvxpNx3_kFs7YxXt7sTjPpR9Mu3udOa22IuoAhQRaYTdd6AgAAlsOL
 AfkeHeTedg36qjGQkEDff0F5VhjCaLQu06_Kf7QzV3sw3lf_h6XbBWjT0ykFCKE40mce.IZUtLbe
 QBakQPGzUet.BE5oGXmioVAFz1buNeWvYJ33wD2h33f.iuQTiC5sbydLQRn4psrd50UktJzKwgC7
 WoBiFrrMADiisVItIC64DaJ6jsa_1lZdEOTPX.c0Fk9D8U7WGkRK.ijRcnXsRJ4XC.XETyfKVuVp
 rJ03C5eDmZzIyYGLcFrr3wbBv3mCL0zS7d_zAHWIen7PcswRmJgUAypTuMjDjus4oXflvXXCY9p1
 GLWtSo5l.ryVs4FAVrfE8ZVDwT56gIFk7QgxM.VvX93Gm0THXfXfqglsuk2nqcoZl5c8wSgdsPdi
 Ep5UVD2EIbVsV3Xq13IOivvVZHsXBY6FHJHvhIAXDiEUGbJfo4mIfOoM5.6zDKt0GUs1cYBCRuu1
 a4CMA7TQptWLK5Hy5Ik7BbN27f7PNzXvKxKyguc24Mv5Cs7L_iioVSR81ZR8UtsUeHufbBJd9d9g
 gKjYQNCeZ64_RNGNkUIVkQMkOXtGE9Vqu8vw6CtPoZfgSwsMx_5lAP69FCWGY17R0M6noBA7nfrP
 YLe.YJRrI1wUz078C5N69q0dMRxCVnjBnQAyRojRkHA7dWVs.yzAa.8l3YxomcixhvBP7AHUUyJg
 cz7lEO6h5yYjhrhjiN.YbfaxARkBWn0aE88sJkvwuggxmLZrh35l9MyToEWYpx1YONHFgZeW2UbE
 CGTyhqPIkVVChd7njYwYFDJL1AUw1UGipl0orXll3Wbsb0yXpm1WrU5Bu_7vzY7khlScOuf6SJrQ
 WixXGRy07XRIe3UV8G_wtOwp7EdCfSsgVgWHMy8H_ftRYJG.gSL9Rav3boG_xWgHWfxfXgeJ2_wH
 pCuOVSUZ.HT5nvgGytVi8aXv2sJuS0J433.1q278ny4SZGDAfCoSgtWQWCynyhyW6w_EfzLOvEaB
 EGPd8FYI0rXHtXWTTY6EL95urI2ATkKSMYFBPDsJ9OrhDXZmQJgQqvgxz25vh6a0Cl5_uxFJrk.5
 qCeFsNDTdlmoLwZjlUIiQj_inQV1KTRSERCSGlANH97dQ83_TLQaAgyy.lX3nToVVCS.X8tRKLZj
 n0XidsRsvzfPoqc2oSRG7OiEbzsV_v5pQuZDz59dByM4BWf1PLi_ZPs2eu3abvPiPwHvA5OEGzy7
 NaxoQSkt8aoM_ubvpKAgJ8DUKYDx0H9wSOysH.byfdnEP4FCkgXB0e88NjMH8ZA67kAnziG0DDqn
 E8q9wUMMYtrV3qxST5_DIWFyhMlpGjT2UfVgtTmy_ib0d_vQXL0D5qF_ChBFbYXopLFa.o5IoT6c
 Zjle2I32fOreWQAw_gR4szYauwv0aQQ0IROrbHdutDD9lcs8mQVwDEilcdE5zj6FrIK9CelCsCct
 3vdzv_SFQlQ6uZZqyZnrfNhvzS7AyqkrKLUyDxw8KoV3oq6V8xdzGWURe4X4XvTCC7E5xqn_mu8l
 qkLwDfhoo6O.4eyL8ub8zCFO1PsRFn23LWnxbvQkjKFFItqNZZ_rfDPaRjd22UOopYfRpM5HqCtN
 9_Ga8JYBsem8MDR0R6bkxnzljqJC_wdZ2j.bSVK5Cv8qs5.5NzK4pPeA9uulevBfuiLEhKg8pZ2N
 mScrqpdyn.1i6leYbhVegCyXTMXmID_Hx65mvUGuyXESCE0YHyyZh.8hirWtqpNLJuAtaNyOi3BG
 FCDnMsNCuZpsqoRYBNB_wiZccrJzeAUKnO9yDU0bcUtPftcxH2GDwP26_j19nhssYAofSYVTFY44
 7tHzERtx9afy9X0zaLaj0E4pxLUsXGinOc3x09CZ3aFm1RfhFuzPM5B1IlrEkbYB1VLKIGYDCZ70
 wGePRGASFwGv_d4qDYfLN177Lak6iaTx7n__WlcKfGEh3U4aj5aW9cUS998LxMndVtb0Ha69iPSF
 TFwWHJaG5NnY2UHTYmazFGgQ5tMfTuU_eiNXCgQYGdQ--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 7241d469-4aff-4a71-bbbe-e8c28336f470
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Fri, 4 Dec 2026 22:04:11 +0000
Received: by hermes--production-ir2-7c4859dc89-v5pln (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0abe10b5635fa41f1f98eb338a67a9b6;
          Fri, 04 Dec 2026 22:04:08 +0000 (UTC)
Message-ID: <151fc1f7-2638-4dfa-ac4f-713ed8767af7@yahoo.com>
Date: Fri, 4 Dec 2026 23:04:06 +0100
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
Subject: [PATCH net-next v20 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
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

