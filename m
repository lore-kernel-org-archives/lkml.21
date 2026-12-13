Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177533;
	b=e/wkcX5jKraLlsk8cNUuu4pXzuzE7XcUPD8t4/BwmB2QX3/DLYqZhyoFyg47h9AX/vRy
	 HQgrzu4qupIt5DKzvOOUvF198ytW4bfUbHH2mhGG4+vIIp8UCMZ9gF/SR/g5PstOq/hLR
	 XDBcAxXGL60O2JCHKGUeBrU9O2EUp+AeEuYEsrmckDBYUsTN9dGUwaHCFQfGwx2c+u8xK
	 XegnhhLBGW+zYoVumg9QGE4/Ya3hsasl+FQfPtuHyZ7WVm8ikrzSf7QPTcUusQg41A+I0
	 mQ1oXEY1Arx6fbHOsRY6IeP9cCeCLmScPRLNZ76nyMxeyt1iZwxrF0z4CDlwYayYWow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177533;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=XcVQcrwJ3ulj4rkFIaL2lZ057JllgmpYNE4iFdmausk=;
	b=cIPiESRKamfJZn4VYLw++2eH8/nRS5ogGsAaqgMK2y2EcdQJwWNrbjvWuOSEW4JaihF8
	 OBHbqn6ZHq1DkRMAvJD62gN7SVNRHKRRBUVLgcflwJCz20msgM7tjT1wRhdatkzGRZk8M
	 qLCkDwaR2p3HTyev4vMk2zse9BZidGe1o9655WguSjxmwxIvACuizt4rtigBiP78aY9zm
	 bWFkcPtoHrrIjvTUGdlqdenn6fIB7GvwbvksJYng1sn6KYmzc22wAlYtf3llk1BjWxvZs
	 VwfuSM15X75R6vyLXsrjRnRiIGyYNe642C5nEb1LSzga6wbvZjbj51nZh/W4MgBC8wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=c3+VKGC8;
	arc=none smtp.remote-ip=66.163.184.146
Received: from sonic309-20.consmr.mail.ne1.yahoo.com (sonic309-20.consmr.mail.ne1.yahoo.com [66.163.184.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84268606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84268606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=c3+VKGC8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177531; bh=XcVQcrwJ3ulj4rkFIaL2lZ057JllgmpYNE4iFdmausk=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=c3+VKGC8p+fO1LZRicJrOdNG/5S7Gk3UR560Rcq67ncv2suplfc5sy7bph49BUxMPoNYMX4Paox
 1PqdG7zc3eD/CkrquvscRmYnsjnAnuf1Wv34RkmfLfykw17McifTZJo+Zh+ePT2n9Qg534bx6qK4Q
 HHSzlUFskaUq7WrmHf4B9oFnhxIak6rzo6uIsaIoNk885VKVnVkL/NeuFFCGUxz0i+kXBue2iKZSW
 KpIRrwSwWfOHphN2zlH1lPZL2GOUjnrWksVXamct5+YGSbX18wDUEvCkT2CFC0etsZzE9SGt4IpMK
 x/FcQ12gOe0ahJ13pEsOzPwa/zyRmbnJSAJg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177531; bh=McIyXDRB7Ec0pr0CrkRtaLmtdDRmeSz7p8KE47d8fym=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=O8Okg+Qvk5U5oMZFgelZKkFVWKo
 e6wz/+yaoT6c71IF1HJM3vdg+1SkG8cVJ3JP2hJ7eFdMYWZllESBlFDVSCAsbbywgREWKo3SkqpQV
 1h/1O7242hjKwJmS3Cg66fkEsVsOSYzMwoR2Nc55FPBFVLmVGBG/+LC9YnfoifaBkMWJh2lh+i5d1
 1GUImhc5arsRjYCcaIJ9eTGvp+ledNBX7JX7LZKXbvhqRPZLuxMmPmDEiIlpjoPLwres1Bynrv+/c
 6Sz/FLOstzEjp5YqQt+MWwKhYoqlCV9OqIQRNGUF3riThZCve86Ttw2hz+AJs0fE1hCL/CLKTnzNv
 sTHPs5Q==
X-YMail-OSG: v_sRyyoVM1lEQL_PPn0Zt.TtB_Arw60b0BVEUeAb.uCQOlDz3BZTxK9GUNzzx.7
 5zYaba7gJde6W1bhstHwbxU7vTAg56zFCPB2zGaKgnANQ5unfyYK.frch301lZOJX9jqSdELpdTx
 zVijHDBcwhBdDMjaduSEAjR8ZhtxOThuJ3Cn3hGLwqDMaT787wGzbkq5itu7Gm6ek3dYs5L5BDn8
 7xlpE9QYFaPeC341o0qKLp2cAZ_ti5mngcZ0Fdyo7TkVn_TJW3r25AtWJUVJG7IlUw8c4WNDbO7p
 QD68UyiQ2SwvoXhRdsZ_KKIPLUw1hQXW6j7SFr9OD9o4bQCW_HZstdkyqD0SLwGrlDDlxO982rS4
 B9TAt2xRAs5sbKt5_ijO60w7BwFmBYPcJ_Y3zZej3UobEB.y3Uvtj0GSt0OT6eTRgurOSRVhgKNq
 wIwwfkCur6.sg9g_3LEoXRza31piiaIfGwrSEGKXFy_vanUoHjeTV5sOnQR1qrSZFiFvR0bKyQYo
 Fdbyq55HQu7I1qbZYaaGVAGmCdx4GcQ8rZc9oQs1tW_Fk3dN.amozFYv4.d1Sm6izB6YEJHEu8fV
 Ys0YVCFtwy5woIe6uDfKymrgF1z_s3uJ5Lg1VDVWPG4R1UnnGAu8K16ssDaD_x9FHvS0riwT_cGD
 m.pDHlGlaV8NN_lb..OTzLCob9tK0olkv2V5GMUvl6cBFPGEHoadWxzPFILxfS2qFKonTC225XwT
 _di7NTqShviVt8c9HXBaZGUpNeR0FtL8cgqMmeLzuGlpR_XIARMqVoIOi3zmI9qA8C4sLqsE_YXy
 SNOeX6E3Lq3jzgLlkizWjX4rO5M.ehLsZKvs252IeMdh7r10FkOfjjYT9bQ_oNJGWU3znOu0.3mU
 XbZZ.IrRLuOokKnLWDn0nr.yfhySdWfyA3DZcLG1QGk.lr_o8jsYyFAK.T8TO6WqYB7VRjTv1_7.
 7EPjcjGkyyb9f_Fe.B1YHVgp4ZI3R_ebGrAIClZ2XXChvRDXbMh0Oy5Z5wuxBfQN8L.DhCCkdiEz
 MUXQVBQDY8pSYQ.fWI.K6RSHzSyC61JjeIz6bCdpHJB6.5riq0dCkU4YDGgovV7h7bjC75VzsObv
 NVQ78uMt0dv7KJw34JgGko85ENOQMnUqOidswUH.cSIu73n40eEpb3YhUJCUWX069w3.a23zlR62
 8x5Mf9XuyK7Jj4sYVAyxHkHe2G4MViJEJbcVfFSxUEwocw2Lfj5tBocQouDuIt07qeleK9PPAE0T
 LfuyJbUqOiysppmdcYBtSRzCBaxL0S_ncU5Wx_sUrXXmHX6x97yNi5UowvZTxaBjEbOoHcWykUl.
 fH1aNhe0WXdcXKauqa6CB6oNMzPSOldJK2sbEk.DTkSHvpPWGQOOKYTLv2GG6HrQFbxaO7DbdCq4
 Id7ZrMyrhXooYFS2tJSsK5XAs_KQpMAODzxkZdh2VZUF29L7vj0_VQI8BHfCs3pyVdBBR0pJw5ha
 P92UyL9iPsYrVFYk4AmdOl35frDRknlxllmgOUKA1zJ_Zc5Lo2XJmh8fIIT3.Fvw6uHimqPVZX4M
 hKOB08Gsxe3vx6PxvcYtMta_IfnxCr__3S.Nv8LHYeNL20SdtjB3fwd4LgZqkbL7RMgqhWivr66A
 GELealZ2Y12OICjAUOwy_J8DckQU3.FhQ.qv6yX47UVCDR5KK.p4pYjJtf3wGqoneCVsqI8K6Nrx
 e42wtzFRbsaCaR7SgFke2.ogHvXKTzXMR8xDITY.SNwdzGj5Ced2TxT.BH_TDKuTowQkyNXuQ8lB
 tvGK3RKtk6jpyGkqLUmAAQP_BpnU2GUePUQRCmnhpnpZRC2BO0dAMigWANLPTku76GmI9VbgQ9.V
 eU1m3LjYLgSzbrHTuKKjeO3TCZufLYgNjFlrHd5SibzQQhpHsOrnMJ2D6zgzYCz_n.PCZ3tzeTpk
 IyBf.Nxt_8oY3dG1iOa.IySUlKS01JWEJB45oJAfOOsI7YZ9mT2.LjTXqlf0ESE27Ug75imK_kQz
 VLglPoC7kThtnX5E8EodeBhHcoJBFFHrypMVEUx8KJ2ld90HhJGFTLVp34GFtUTOZ65mqYZHjkXz
 F4bNgc3KdzOu7GaV0p1Ve7D.WQQ67cxhF7Cgfs0q3AkxRE3HZXri8FT2d4ViBuMxnOsJzzRwvDlM
 CciwTDenLH6y15WVjDSUH_Inw73fmEGbNClOoAW8p2f5SjqyDCLQtbIDGzqhDW4UyHnMZfdS7HIB
 QboQP6MWCeavBzz7kYEtqKiiJZqt1ORT49YIT5sdvZLv7Tibg37RiKJhfVGGm6QHuCM4us6QL8MV
 ll2Nfxw0W9d94SrJ27XQqSu3fGeQDTajRhZS6rSDihw--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 4aea6bbf-f9b3-4d22-a2df-e5058b4cff41
Received: from sonic.gate.mail.ne1.yahoo.com by sonic309.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 15:58:51 +0000
Received: by hermes--production-ir2-7c4859dc89-zw6f7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0e81fbf3fbce7cd2834250d9f6059893;
          Sun, 13 Dec 2026 15:58:47 +0000 (UTC)
Message-ID: <156ab685-7653-4448-8984-9c1e6f788d00@yahoo.com>
Date: Sun, 13 Dec 2026 16:58:44 +0100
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
Subject: [PATCH net-next v24 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
Content-Language: pl
In-Reply-To: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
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

