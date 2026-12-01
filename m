Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169078;
	b=GLdRprd9Jm0ecqD7+dZpJlm9mV4GIv30D6tOX/mlBmwcQWgTXP1DIic/NmeEfMcaQ4vb
	 NuOITDBrG4zWXg2pn5dqQQ1eFg+BXdQf7KE8QKN29NcsvNRw6fI3lyfkfMiBiaFx9/zVP
	 wQG5t/5jum4P7txC8nWWxsUQ4RiT1+ANzoayNqRG/YWA/WXQOhmYBbzNK1Dy/zrshLFrw
	 VqqZ2BrwpNr2cHYzupf4eKDn8r5QsGhzJ0fXnEjZqlWc9A+27pJhD2fosKju/RjIoAN80
	 fwpM2C32YxH/m5KwMGkh9+DVkQ+hA4JZf8lzPZuuniQrjf0F34CtQqCKUeBNrVntQWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169078;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
	b=t+u3qWUNcr2iyfDcCKpycKqIxkzzu/XbhKfVlFw8Fx81V+dZI81pIepwaO8lmuBZJ+kL
	 k7Sh1JhW4qbnisguKdzJk8p0K3/m/BUBcv0EUlpHl8odw97JmdOB8ZeKKOEZe+9EUyeJ9
	 Nr4KullQIRju0UrEfVJYSgvwtFvxPWcrm9w4vY/cTqVi5baPlOnB2u6PeiuKKQAyW1mbH
	 7mmqY4z9NZaXuHfNEoMnvbB6DkHLEaY1Nt+m3ba4fvuW8zgSaU+/qg4TZHg8wb9f9l0jC
	 uxa0lHKhJ/KG7iArgkKbKdgXNIFktRD+K8mwM0HIC4WhRTggcEt2OUoGGPBELK5tYJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=DyM3Vm1j;
	arc=none smtp.remote-ip=66.163.189.84
Received: from sonic306-22.consmr.mail.ne1.yahoo.com (sonic306-22.consmr.mail.ne1.yahoo.com [66.163.189.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F20606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F20606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=DyM3Vm1j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169076; bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=DyM3Vm1jdoulmxQVUfC9qY5y1vwP+2YSXpwpLOh2z67/MJeKHZUy/r2gsMR38HLUngJ7VybmSSm1SYhrsMSzvO0Cz/vGmu15wtra27SOUTJR9lEtcUX5LyoPVGQtG9sdTklCpu/I0nccbCw0OrLeync3I8OxwPkV8R83SwZ7bePjGjKRlw3FfjckWYFPzVw3o+Crf4jTP2Ag4TZntpLSQtZzXkBIdXYujRloKivIzKTxxDvRprZYhY24e4V/1v1q6vHCLrWiiviBwsKOxFhMqdpggougD1nJptf4ykrtZyUpzkTlgr4bu/i8bYYWOnySBaR77PkilWU7N/ailW/LCw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169076; bh=jGyNS4MCwqXkwjxiHGmlHct3p0foMAyoySq9/a9tGqz=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=D9rBpM4AWrUIEjnrVAH+gidR0Z3eRfC4boitOzSZd2HvybRwYq9/0bjE3x8B5oB7W5bflNgxVe1uLJI4wF6+fBIZDKDV0ZJ9q2uapE/I5rVY1+/v/y4i/7/jVkKhiWCvl/LTmyRinwSCzm+uRiYYj5YWBqgu0oWNujXnfvTzA6Vz+eBSOO2a4GhNZLsVfymF5jdDUxJqK7DKYTuJ57nsGYyztUbQZ36m6Voww/NbHl66QIhgch+M6nA0fPEnEuhJXad+d9N7TOjnvg1Teg2aip04oq7TLAH9pZg9ikmFbLt/+DA5TzLrEvzqKeSUn0yF4kw4o0BMAnxWATxU3CC2lA==
X-YMail-OSG: E3pI9GgVM1mhzJJiZ40_9cau2P_dpRIslL9SL5wHHZyTcrgwWObAeSHIc25DUUx
 1zJMIMEpCLNAm707ksW6s6XLO4MCChxRHmmJBgAgRfb9vbjjFry.EIPEzG_PbGYZMPs0riWHaZ2w
 Q6Z.ylB4eEt6Y3kSXj2X0LD6Vd_0_zNeTGTxhRJPBHnAh4v4iJBiOPDG5Jdu.iapZqBgnhkp.Vu3
 H5eg3yOh2qPKxVSGBJ7416eKQhabZYnkxbB.fs33F.kuR2e9FPhnPpPqPgfiloGwzqJiQpGklmAP
 oyEITOt_4QatY_LlZY98sbYiHam5KIkepkzHzJv_aslqcEroarD0q8YRdHRY59D_aahULZv1ileU
 fK5lUoTwzW7s3LS9l9EVcrpWNrOJjZ_BD0ygPgNqkWKixPgKSPw_qH0xlmhgbPloU4ltAtygilJ2
 xFK1wTH6wBhJEcsbRylo9ymZ525VwadFxHypA.5wvQ.mN9W4hIqoT8DuXrP6TVnY4IqgXGerPRgG
 bjQXuvCcKt40BADiFDh3sdmjCe83Lf0ktMtPk2mpZaG4EjQyQvdRgkDnTKkwiK0r.0N5nQtlZrAh
 HpLbPHYGFJvnDwPknsMyn2qC84T6vCs5wJelYg9YuRh6N.tyYpvEShzCivPggcampRlHbULCVbaj
 Z1mrF6qvJyWNqH952loU408n1VkT0TK9T_02FXyn5d3n.CQykb.mJkmXYYeKQXb_ko.CwTtDWzAf
 t1XJn65AzumsvKiIz8Ki05Px1RUHr0.9HpMJHYJGNlD_J4VRpowGaZNn87rr4Oi3R8bzY_c5httw
 D78VV4PwSkZ.kSaY62IkwlxtVmphaqtABJEbqFFnKshH.jLZ9l1Oaa3G.FCuxbsCxICiVKIMv7zd
 J3ukBLjR7lxokCukpxTqWhF2U7_ZNwU3ojYV09Mj8Z.ch0D8r7DuBaTHkISAbux5Z2ov7sb6jbMl
 6fbvTLnTl5CwP2twacl5N365bDML2Y3p2KLp67Yg.YlizW35t_oqsFvg.q2D9Y87cSg.edLWpE7C
 IoBVWAwOPHA5YH.BLaUbx9E2w5BdpjbV91UcHouO._fhxNIQ.AhqY4lH4IFm1XScwMgLg9AaYtrS
 kf8Z0O0eTG15FaqQIdS3C6FzAoYDk4KF4crIg4_JgJoDTyFwOEGTII1kYUScXjrxzphoxN7yPLc.
 aycYemgs0DaSwXPdI3x7V4bIL2bCWDUIWqXeVrhJCTBNQbSQ0o73Ux3tbNkT3bEQ6Dvo1mSfp7Or
 NKh8D7pdCsfWi2b_H7P48k2a4JNc8r_rYtr2BGrUzPXfy.OQjUQZLMjIk02IO.Xu3QOaT8gz6aIP
 n1Y9vGXMF9oFrQLkTKo_TRD86yRWpor9wMNhRcKuTcXHmFkAhQBNwX4fNoLrcRFSPH29dqIcRJ_r
 UwGsriQWR.1K4ghXGYQZG_oAb6oUjBxojv4qkIrcqgqKRVAYebDakaQxHcUbk6UqNQsNDjfRh5AU
 rWDUYBBWbCiOFe2sR4g09rWB.l6b80HyM5alK2kEaC5e6OYECcuvDUb2mpl2EcjmhaWosmqCCHr.
 QGkC178E9wq86Hto0IdmdTvSPM7pmGNmeKwyI7PfFZqN3.hIY9_y6s519KNeKQihFavF2J7v0D1L
 NAGAbSk6xW3Rr3JoGLlUQ8MzSdreCQrxvlfFMf2hd2a6Xg_hyC5N1TgNWaO_JwZ.cNE2tmoG.pak
 CKGKMB3h5.8UXMmTwS5JYDmiZjBlRoNJyoYn1yditjZbWih42GfyKTtpU1gRcrPRY0X3ib5y1lEB
 .toDg_MDf7XvygaX8p3bkoAOFivaFf9KSJUF71dv2Yq.E02J0Jl3_aNPKxyPKcxoN5i38ymFzcyz
 X9xt73rc.9OrwIROCnfnJ2NW8caUTdmqvddOD5gydMYbfXILz3FoVs1EC4A1Tl8f.QBVahQKiR0y
 IeDmSEgHST05Hm1SrU8271Vzpn7LKBa2Zw8_Mkp_1LW.zcr8Ls.rc9aP1t4Mp7OGSyiYOrsBMt67
 kEvNElR50CSeAq9dIlednuKTMm2KZRneYfDJoy.WfGr2dL80hRBHXsD0uzhlQjc_Eqcy9UhlslVv
 LCAgZsLkb55Gni.K7ZbJG5JnKMtl8E5KC13XK3cREThFBjjzp6b6dKGF83NQvxROPN5x_irsMga_
 7eJ3Ql3.tpyTBNZBUjuq1GncHYAApsBdKaLvzymDuAMXJPxFdUBpnVRLK7pRoT61w2wVe_1wgwUM
 TW6aS.MAbYzY7UPUK4Fon4tKTCF5UaWZPk8n26GqqWaBybvA1BX5XyVHvdgH2GgiYF8dadi44hD1
 krzaY6hJgdXrqVCQKJY4eAxu.jiuM4s_li07Gqg0j
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 7db3e4ec-37f2-47ad-ad0c-f02ebc1f3859
Received: from sonic.gate.mail.ne1.yahoo.com by sonic306.consmr.mail.ne1.yahoo.com with HTTP; Tue, 1 Dec 2026 23:51:16 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ba7191a6b730f2b38f5e0f0cf5c10cc6;
          Tue, 01 Dec 2026 23:51:12 +0000 (UTC)
Message-ID: <084774d8-52fd-43d9-9728-da258b07acde@yahoo.com>
Date: Wed, 2 Dec 2026 00:51:09 +0100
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
Subject: [PATCH net-next v18 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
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

