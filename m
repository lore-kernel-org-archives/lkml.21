Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179001;
	b=qw/W8tFKfQYepKK5A7vXo1QWDu2+/9mjsZDFmSwBkAHn+8K+izzHnO7aU3uaMT5l+QBd
	 JAmJ9RwZ1ErUYAYEpHzBSDYBsM7s3oUTHYRm/b5mpFaMII66Lpi5K7/fMNHk8hRjhFNXt
	 Bgo3d0pxVtwDzNpoAGf7z0RtBZCVkGk2Dp9wyCAOiJIrdHE/4T1R1z9KSZdDXkOWl3sUv
	 xNYiBei//+KV3M2Sec3eiEt7vhQpDij7gQAhOKyV2eoS0KkQApk5S3C0FujXltyCBfNbZ
	 QGHlw37d2WjPcqBqIZtMK4MJAwQ/hSQ2SdGvQ62Gh1l0U+wy8QGyaIYr59+R+nsaYng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179001;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=XcVQcrwJ3ulj4rkFIaL2lZ057JllgmpYNE4iFdmausk=;
	b=X/nDqp49yn+zttogMwcPFA2T2DrEHI9Cf5h2YCvIOnZ+fHFH2JuIwIQVHMNPdzU1SDaW
	 0AcH/bq0QL6OjobJTPqZbU/+doneOmoX5S2ibon9pdR363X4cvvCeXbDeGxVFzy+1Eodr
	 EnBAkH47QcDUA0Htc2Lu3fmJG+VEP+8NrCr2hb7y4Em1DW+X37jet6kdjjTfqFAYFbPvo
	 IyqQdpe4Shix7XBJvyvWeYy7kNdys5mP9n0UA7ZOkFECFIPO+DYuzSfgf6LtX4Tm5EGJ5
	 M+SSJCqXAFFH2LWEYoNTiUT6GOtI7Oft3E4IDsiWfCh7ShEA9h1hQUKC6nGzJqURTcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ak1LxcE8;
	arc=none smtp.remote-ip=66.163.188.147
Received: from sonic303-21.consmr.mail.ne1.yahoo.com (sonic303-21.consmr.mail.ne1.yahoo.com [66.163.188.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAC5606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ak1LxcE8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179000; bh=XcVQcrwJ3ulj4rkFIaL2lZ057JllgmpYNE4iFdmausk=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=ak1LxcE8W69VfLlLwrhqnOBCaQDFvwZz1GgiAq4+/L88fYS4y0zhnqtwRjgRXDbSWIuwJ9Jg1vX
 gUEhIXl3k73izngkbM1JXDDk6gH4niIhaHpkQX40fel47nyYrm2xL6dWPbj4AbxSTNFveaw2xzk3M
 6qZ15+QrHeSsvVpbZ0dTlXST4pjX2ckjqtWu1r+LDNYFZ5T/b+OvMbqS1ACtrCF59MlCzAhYlvrlD
 ydWQw6S6IegHcRxyIvLgS9Xe7mLmP/xtnXTkzUbNArqnQjCqnl0VHNNmibN7AmPLUx054Qmf6I5qI
 7wjUqSPORe1Od96694WikRU032nBLRw4Be8g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179000; bh=gw6OchOXCk09xYJUHrCALDXr/RYHtUZ+x1LzWT7bAwf=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=aK8ba8mAIE0rdHZREqcndkMjrXG
 XF+7TH1qr7ingCPbD60GoJoPaPxMg29/6+/XiZczUnmRdPDucqxeNlQmjPB/F5iW6cmXRJgLuWx50
 c+FvqrHoDkT6CWT1SQ75JGB/wVEeVupo7RWPirAK3+h7NWUVYJ3Ru8Z3QJMmkt3yhPmiK3WHAamgA
 W359qPlkS7PmsuQ0f/MVRfVzeRCrCiYTUO3S+p91L2K0igz2Lb72KNPfKhpFtgz+WL0d9r3tCCLok
 bV3EDvzMQ+hujR4f+zWtZJYHgReSxolEhCwKzi4SDoqj+Tr7xfVX0i0k2RO3v5xte3Un47iQOTND5
 51rkA3A==
X-YMail-OSG: T_vfv1QVM1kX42ptvL4DN7sbIHPRUB19l64XyHpJIN1nUHVGxnGQ7kOUamYYxEo
 CFaO5B3C4qU5m769jt4S80bP8e8eRdV_sp8UZP.Q5l.ze2lSMmc9avWuZazTx2FLkqvvOrEZ5qN.
 ej93WxrqbK_seb6TUZa0s9YKAG1Fw6bqbQiwJQGc4zvA7j9EleYwII7DUXuqVN8spZyWpY3fJRhL
 LhP22ubmXg6AUa1evPa2v8QOS8boXRvxWG6svohzhRiEYCe9CoTsiNgkgWi_2w_XlMu1FxO2Bjac
 9QwrXrri45W_569jXVK06TrcRtexBn0iEJif45odZtw7ISOQz5C.6hNo4y9v4mFKWedZOCnf.M4A
 NNnZ3DDZ7sKpFR_gstDIcFYjtS_ROcLrzaNKPCgxTR8BbeXH__XaTH1ulhS65WPElwWB0FV4_C_W
 Rc4ErAQhhR0iPpb7Zv9LbwxN3aZBbi5PuuvtSgBcq2qz3p1QCsTjFKMSakXIoDyaRVDDH2W7ou_l
 Vd.ZkHn7_5SHZSxwKa82gd9L2wjl_OVkeJP4yeG9dg7KNbHnmbEaUZN2mYDwzDObRNrlA4minPdh
 ELSnVxUMVDxVMB59VuJSjSLh1X9B4mV0Df9sav7gdqoJv5GxGkRrYSm5WYLAO3Xvz0MpAlENf85e
 FyAc4EJepxGpBrwdyziKF3b5gGSrz2._cdOBY0.kD5SmMe6Bhl1F7MwnwFUEVI1m7I6iFT8YpHuD
 SeE2joJ4beQAoIIC4plQnAaUuvHjvKjEsMEs2Xqp_6K74IsVc.WPV975lTInW1FXzjQWykEoS2FI
 rNWsdi0nOoVBhDxa0gJQYHpb7ftmKLAypkibsR1QOnH_kGo0g1gG.LNIQURrRjzy15CvWiMJNwWd
 5zh0249ts9xzOfbMQIcCSjRC2SX36sW5EiE3T1HMXwJaJxuLSCO38IYavClxFu6_dxX6K.39kZib
 c_k0fYe_28CFsP3kCFf68hjW3rjO4fyXZ_6sVG4jC5hVi4q1XMND0nDleOwAGTtK02ybKdtpUeeI
 rrRARL5WR6rSSOTe1kV9x68fQEdk6dc5tqwPa9NzU0WdNje9CUrReEVTCxcfp1eI_5JcbRqOgsWY
 Z5AU8ZykgeiWq5D_Q24t1V2hpl_rIRpb44rAQSTqidunSnLgbPMh6_bAFL97HFKj4vO_z.jahGO3
 T5pKMvShLifKhmF2t19M10uUjbN0Jv2RlbFMYUdHPRYcESYF.opQse_3reXVmE0DkcpWdHmbqVCO
 9su9lm5Y9VQb_nqsEUoV7UpEO22OU7cIJ4hufvx0W4Rxhi7Az0HCkPdDyjtV.TpmL_t_BfQJDlg6
 ivOgIMs7_XM.MGwSvM5OovBR1Hxwi41Jo3bVuTGAMMHzy_8hXwqQCiuzPjKFGzDejMaOEb9Ba2BQ
 YSOoT8lUv.YaBRoddOEJy3GyHXyD5.BSuGnu6vpltnMkZc9f8L0xHEDrTBZhar7nTMrZf879kQY2
 r1rmGwH0baVR.zfrvKs8Y2dr96nON9zF0dK_w5rKyx0nLO02DzJu3T1JLF.FmvSMGGQwWkiCQkBe
 m.O2lpHYHTE4cWhmM0NdvmIbC1a5oPorNbNKPa.0hep3Uikudsp05XanVnvOMVoSrpavVWkbsuMj
 J1E1FqRtqW0BSrJWvB460zyyfPeBtPDII_N2a.wf5IfwKqcbhwlApOVV.yJ6U4GbvWOCL7oJ7oa4
 oKTgx22fIia2bXT9gtAhROLE.QdaZuIk9hBk43CuPuRUrGFWzDBlVxQPimpP8E2iPXsfSKjdPWA_
 Do3Q2TGNZGUMCzV_PODnecZQer5Kt.zqY_uHcjG7Dz3ysgJITp25ECVS9srU0aogNLyQZDMj7aXO
 DZs2RMgXgrAv3LJPYvjSnOB4jCYQDztOU_KgqrHFnRqT5TcDPz5QTpd4KFS4cBlIP8xYsdA4A82.
 0Fotp6H35CWWenzkpATyjq.B16YSn5B6WT54IylduSmaJ_CGAIC357ERlBL3X460vZ_H5oL_4Qmq
 74ekK.8zLsSH3CfcU3jGZZ5C69oi0SfbVNkty7pvkiIZFd5Bp9DvlnsBaqU589O4zIgGkHGsoZtp
 5Dg4nVEOLNSjrgdNZRkAj89SSaiw14qLeDkJrSLUbzjNec0kQztY8QDBMrgVhvlU5OZboP5XIM5r
 14iMeKOTbR0sEzeJAVM_NM15CjO78QGCSUQqj.FVhPlQjrvOO18brQqsSr4x1ZuaQHQ36f9l4fPQ
 tnk8wXCpay9Q02WSaFk14W2kBhptGBmx8sLI95gWkKSFPmVG_2tvARYu0bLqwKnj_w5ExhhJ3izE
 RmCi0xqhGCEnaR_FbAaPpZ46r3._qBAYsSDeKviuqFdHBFIh_Oy8-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 4e15efb2-7c60-4a00-ba57-42e1c5fca259
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:23:20 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 7266be8ca227ba113abdfd34ea72fa0c;
          Sun, 13 Dec 2026 16:23:16 +0000 (UTC)
Message-ID: <e03b873f-22d9-457a-95e5-c7e09f14b21d@yahoo.com>
Date: Sun, 13 Dec 2026 17:23:13 +0100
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
Subject: [PATCH net-next v25 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
Content-Language: pl
In-Reply-To: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Move the external interface force-mode configuration behind struct
rtl8365mb_family_info, so that family D can provide its own versions
without is_d() checks in the shared code. The existing code becomes
the family C implementation and is otherwise unchanged. The
mac_link_up() and mac_link_down() callbacks call it through the family
info.

No functional change.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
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

