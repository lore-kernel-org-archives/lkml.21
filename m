Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675982;
	b=F5MbxCxuO56IcyvqRoHI5bRT+uIOyzMM9ygHoMW7Csr8zWmI3T8CDAoARZ89Kb64RrQI
	 z82EM9fHO54mjnkcC468A3zY1B/JZ9qxrgsnM375p0RpW9gTqrVoE9MrwMwNH4nkqV4Sg
	 uaIIK4GgbzYM5xHviZdxmu5DhzmNvEz9W6h+3xxbHn3TJvJrkNLRt16P5cX3ddg/YHHN7
	 +SsSbsC31+F28bwYFYky65Dql7aYt2svXgcRfx7G+z6W5iPAy7xLulD3YXrwb+Sfli/qN
	 jGMnudi8RBF2RoPUdwoMR5v1zcn/qcLiddUKr2pUHQOiN0ydO2G9fpbwLXSZgQ53nnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675982;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
	b=wiOifUCQnzKN2snqeQGgvLLhV5MxVU2BhsdT33BVvv/nWpGCQTFySuR9kk5nQ6wBOnU3
	 h2Ra3MyUUiHj+4crl9Re4uPbs38tgyDwnm4rwtPT9xu0JrS7NfvPWQcMY+ip4l+DOyEwk
	 0NrDHb+AYvvgzxIb678b23XLSbh7Gdr07Rb0FEVuMsu+6mOsprGsC/C3wk7BGbDkVblFS
	 aCdGDb9uoaIDCK70Ec/k3nRMIMQGb38EMzf8mOE71+fI3/o969qLe9VtARNnPP9LV8F6v
	 ySLgPUv57DomtSM/FJai1Gk9ryoyPpxfnbBrynAIEgEeollLA70eA9NJhPL4kkJ/5oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=kcPXBXqw;
	arc=none smtp.remote-ip=66.163.186.205
Received: from sonic310-24.consmr.mail.ne1.yahoo.com (sonic310-24.consmr.mail.ne1.yahoo.com [66.163.186.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50D74606A6BA
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50D74606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=kcPXBXqw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796675970; bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=kcPXBXqwORBtWeoPDzVO5h9TSbdproWTqeAun/7GwlSCmje3QX5EWEN9pHl87QYGAEOmGLvu1yx
 fFhGkbc5XeW1kjEjw1POgkZMEiq7YMXxW3xJUzuyVg31gsTFn0cdX5VzQ0KKD3PDC3aTot2iOdXJt
 3PSL4IPg/sxUqkwvoUuBIjnygwSQnG4QF8U0QKeKdcMCOFO8QKmcB4oTbe0X3EKCGDT6K11WrJjB/
 oxnl7z+mIAk9W/zkgXUOAnf2Fwplt28nIcI1TiB0i0OllVkQwDJdC1qKyhwi9G9ESnntW8rVrnFdY
 4HkgimcOyYHVVo/tZddbqejOnGKHtJrwuDvQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796675970; bh=zSxOcFd+FZ/LSysJ7DpG43Icx6gF9+nFpGe9OaAVy5h=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=XlPBGPC20MUJ7JZphMYHBFi31AG
 aKmZyMTTDQGix8OzY91HS2ORS0IkL/qQbBEmKB8VLG6xfP0kQB1/XJHgiydcqUYM024FTzqhnOfCb
 3m0itq9KG9pmA4igNN2ecUTTBLwWEYzvytH1UZh8+MQeEPFCIa6TPEzNMiR56yYy+9wAhVHC2uxI5
 E7swiU5/P5L2NQgLBaz11vBgmgMmSDW3Fq6av2ArqvXto2phDs4bwk7yp5HaE5t2ejCHkbLd9Kjb/
 ZpWmZ0C2iDaeBLrzwOZZx64OCsPSghYgRyY5Un1MItxwtfjqcaBZPgS/xxzW4/aHsm7xLDbYlZV44
 mURJ9Jg==
X-YMail-OSG: B3Niz4kVM1kvg2qLa6YK8wAytpscKtVVSgOFaEYM33fWU9zMNc3U60S24oQ2bBX
 vRz7ZNWy8E9L215ia6xwJh3T.797rWl8O5O2vFXGPxT._qPzH2AGiSywTG6uI20zR9Qp_Fgsm0.7
 .LhDC3xoLrPmjA8qkB4Pmsvr81bEhtdFd3eAuFjeQDPiZzaB.Oy5VA4vjKfiNasTxHaRorTMpKHM
 FkkzcN6l0OoY0T.XNrPzCrCAa3i39BmqCG1nd2cK33RHDLvN9yhVVF0ShOjFcDitXpqY6Qf_n.Hn
 P0ZDYmsETJfOneybQUHzfm8o..9mY0eP4AdFkOwiCs4xaanc_SCt7q3TqGw5zJWa1DGyJs4ChmGw
 utGm6fFMy01liQYY3lBagtOPLYSkF0uw6Xy33XO8jQak77tI2mGh_veHHPgSTAZAoLIwVna4PSoU
 kpHYUUEjjOi6bUFTllT4.2XkpOF.TPYoM1Yzga_g6C8HYOOEZ2j0RoK7Gwv7_dS626w9B6nmR6Wu
 CHohfAGe6cJQCT8RADrGBcZlMbOX_uHtZSRIlfBjM_MAoV9j_Muxj9Jda5pkQ63p8Baf63MfqRym
 PT5XmBl6pwXEanyYHOs8dnxgeNTzp6Z_gyHBEo5Tt07wRU6v5GOiy7cNwVmnG.G9b3VktoViyWv0
 eQuYsdwsrylba5wwrV8jeXm4X93B5hFZEhHLv9XPJ36NCg6QQ.P6zOUhsM92r5oGiijVEUTqndem
 NEQ8BBaf6PxLAGuvYvi9Bz1Uu.ILnIe0y7on3MZOLhW0bqUsIiyvbFnFIqKkUob53gGdQBUtBbRq
 Ew1bWKUZAJtBS1cLM.IIBci1Tm5IL_kZTY3FgHOaQqPkeZgiGgHwQWO0nzMpFzmaC37P0QeStLk4
 9zit75SL.P_fCymzVln4o3HASOpG8YueE1Aqki1GtenZw1JISQCQbO7iSvU7fBCB1egefes7tvt7
 eV5qTKG5q2Dxv5EUoqKBzx25BNt5SO_x5pWugVEqbUHbRjfacT0gJ5UT1n5sn3Wn4rLzHC6vMqNW
 rs4xEOF03F2gVTsaiQIbmfLG4mdY3aBkEDcIeoQq2oLn3zzHX8LdxDh.UpZa0.R92iuGmf1B2D9U
 xnUmw4Xj9btEiDDnMr_dKf8yqnD1YZHKr.0Om36NTyEwKnHCN2G2HzopUuPpH9EAASX_RTG2Ngq5
 i8PcMQ7ExFVG3xlbK_X11.3kkeHVzDY9J8AqoJu7wjNOAeHFnRpz3g.ZCMHbM4RVM1VHwJXGdaM_
 PZ2hNkMdqbtu1RQ5g.Xq0WtZNzQyW9pAvU27IK.PE1NIe2_sujv3n9bq_gxZ7r8UqGFvWp1Hi2kA
 .DVZOy0CqX5856nU26eVrirQcS6usVZOPV9VnkMH1i7mV41CAalVyW7XsZ0imN_73tG7a4F8rtgn
 4fiiWJyRolH73HlpEwzRx8YFhNZa5q.5.eT.7MNIhdYDwG1KayK4AudDDbL6Ak4mcgQ35hFPLg7R
 FHyyDXXe0ym435MEl9DJK.qNYg7U2mqTA_AChNiapctnm.awssrukWAm2Gix8VcMr5DymwaqOtZA
 nD6EeMpYmvGkUt6X48Fst2IrLircHPVYy0WUH_8xtQm8wk6xkelotALtvcFr73J_ssmYRj7.EKlP
 yKUYIK.N8qz_o_PTmSz5GRM5OGpkDsSl0QVPTiju1ZOVMhciSN06jGyqesbFrJPvgKdOjPhBDZAJ
 vXRJlov6sAPMNKtbYwGA0PjsM01AEj8CWYFJ8Ip9rdM.FrgcYdLvueb7wyvrpcSXC8LM8zRBF.Ky
 .FX9oHY17_30MQk9HFe2X8gJVnE9r3PQU5QUHhEmNmA8QIOuqPlabyacfx3MIULGSUe1qbwolvsj
 H3S1YZRRMpBOzf80oCChXz.nEjAkJctI4qgRtdTcD75w2HDW8leqixzG6lQidsW4S5VBqjgKgpBO
 ZnUo9lz4y8DjCD8ivtZ0QaLQ9MgNLMOO8FyR4ij2jKXMykMnHIhnj16yPtSsEqYdUB9.2_98M4rO
 l.dv2nECdR2QmVgiCTgA66VAw3wFE0TN7RyyZprv4GNg3zQ6aKlCAD.ZgxbUioQgxY2SAMrtO_4E
 RXWrKR88hjmy3rjtvUcAKlkf8vsAL8KB1e3f_EyvmMjrtisfyF2Me6veg7iAiqK9pdwDKwEjkGov
 e6zOW4jI4jDk6gpvBzH6FSSCdgBTfTyiPcm1XZdWJCZxWh2YrPsz0wky3prPzYeVA7l4dBXllVq6
 d.hl3BdJyvb6GoTX168fAGph.0aXP822GFPGXkOO5y9jZ2NGxswwNsJlV.taWfXuxi0A9OGWR0LC
 .uHq_lyQtmgUh8clgqFBLEDXLfb1xr2F4QXWzcGPyVA--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 635a66bb-e3ab-460b-813b-b9ccd02d76ba
Received: from sonic.gate.mail.ne1.yahoo.com by sonic310.consmr.mail.ne1.yahoo.com with HTTP; Mon, 7 Dec 2026 20:39:30 +0000
Received: by hermes--production-ir2-7c4859dc89-l8wgb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 1ee438e4625a62f615295759c15442d6;
          Mon, 07 Dec 2026 20:39:25 +0000 (UTC)
Message-ID: <eb4ab001-b6fa-4398-aaf3-5f4ef8ae60ef@yahoo.com>
Date: Mon, 7 Dec 2026 21:39:20 +0100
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
Subject: [PATCH net-next v21 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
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

