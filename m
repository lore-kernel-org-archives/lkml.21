Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263869;
	b=bZwDXKxj+sY1Wzg0DiLJzABsX7fKhTLzU0p9Z+6K/N9Tb2KA7xemIBn675wK/1GqpSp6
	 0NMuDphq0lhBSGj7xSBoRODSRzdbmZuyQPRX4Y/Ap/Q3DVnnLJ6pBzsYRJWwRfuVeXvaz
	 ke75gvoVSurCxvI0qabLZiImucIhrtOrbBGx0VNuppWe2Xp1ExJaaofS2V4O/uzKzfBnQ
	 bD7W2AAFRzDuJA5BH22h6y2sdUdXOBWT4d1PGQlL197ctBW5FFDPkFrbHhP0d2lnuulta
	 dFqWUQdCd/I/cvlvxcWgLcFuqLsC6k2z0e0DkbLegIkq+0Dp0RwXNzPjvMNBurDQ2GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263869;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
	b=vho5+dmNobhI2CgwSYddHnjTn81ihedbfXxxMQAFqDRKA6KJXBs7qxxMwRhkAf9fx3Yz
	 8J9UzOfedcixggyAqOQyw+POCVN5f3FbDs1nbasc19704Nsf4bNPRoAQKqEN3Kjb4Vyth
	 MuM2U+qDpJ2nlyjt4gv59Ph6lDp3VVgci7cdVKiKGuBN+o1pwAFCJELh0GqSHp+ICOps2
	 1BjS+W2F2rwldhARF6JH2FgGZIOh/AixevFh7mvVLwp1XNK4K7tXTACMgZsaAxeqTmnMa
	 DGYGMWnYvarizr0TpVRjOX0riOl82aOmgrtHz6iwYtuqQUympHsJgtek1czhWRvgs5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ZytWz1OU;
	arc=none smtp.remote-ip=66.163.191.148
Received: from sonic304-22.consmr.mail.ne1.yahoo.com (sonic304-22.consmr.mail.ne1.yahoo.com [66.163.191.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A23606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:11:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52A23606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ZytWz1OU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263867; bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=ZytWz1OUkaEtJ/c/MhksVoZNa0yD+gXn62c48eJWWhhem9Vhb6eQe/J3/32Jkj2YAjKE2cHZQpO2Tij4rKjyEB638X/bAr7um+uxxPzNu1affJkLd5+QPz8tFJ9nt/6jeZpm948Ibr6ypHq2q2Smteq1dyBK9ZxVUjXSa2EqbomsNuvIeTEOYpgrhttg36q9gISopQw/EhokQ9BjtFaEqY/EsboDRsLNBhKPxzGUOmFAig/EIbIsUvmOKitWiDfxC29ux7GaezDNGcbwdGUFCS24BFmRNIItg8LtQvOAoNjjm7HshRrUA+s17ftg9SiCPVVOwvqYTXDljPxE6OFVCA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263867; bh=hzDxt1vX+LFcRITFx0sunehF9MgKayZVr4nfUBg4Hqj=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=QcbWxIOPZLTqNz7FH5kElCHrnipBRAxE83/m3brzzSg9UVAVNwtypTbLT+m5mtbGHyDtN9pmwTBTzXxKcnYV25fH0lMlq7R9t5tfZdLqEzv5KixMQe0oGDQacNUR6BXlkxb71jH8EXQSemr9Uob4D21OtmN6D4DNnsvMTmD5avE6NyUN84cqPfvmlu1BmQuB3Mtx4IvpeyYDAj4yaQP02A1YvP3P7D/ah3WBP1v6hcEbApfwgI9zLF97BqCz/xC1xONPnWgWC0fOLVJcHNS5ej8OzMNKIFUQrpNN5iOqm6ndAwJwc74GmF+anF0PWyPwK5B3a7RKhFAxhIxtsjj7iw==
X-YMail-OSG: t1.MUnYVM1n8tmQkJc79XvcSIbJ5LvVyuMx7uWXPblHzMorSpHqsK2qUUROt1SG
 TeQMh283F_CfcX2pAcaG7bbAhxxKHTPVXL2efA_fi4E3kgInlg00yyll24fDELpq9UPMxm2hVqdW
 UUf6TN9g.Zz5uA9b620wJzgdkKE3aYWQL66z8wDr3kR7B5lP1PLgut9BsOBsMFBGA1n92ENi0b3Z
 oUuFMxO12Fq1ipNlFsk_jjFXOb0WIFEe1._E4E6qE0mMWM2izSlZaC3AuATFijM4aGQBRu_piqFY
 rj0x3RDfV7nSKGUC7xCc.ux0hdgveJtdF3uzM5GLHzGtU3m6.vAaBjFkeKkY_.p35eHN9TPKRrVq
 bnBicGID05yHicLNXVRsGblZ4QKUEC23uOEYW2ezQ9TdxKxlU1Vg7Oha.lPDsscwJPTgVmKUVCwx
 Zahj2GxFjb0OO9.cCie2bBUlMv3CcRJvik1QnlZ20zTtEzPr5E1vmH8mQqNwccNy3zdv2THDKKVL
 lYeFJvNXba3tR3UAvy5vMU5b._oVquzRaSKwGeVw6KPuaDGVXiExHp_be2Rg6OtAZMcEEnm_D1hc
 gGATzumQV0UipHYoFGvH9ZeO7cpuBwwmvwrR9fEnm1jgij4m.GPlHHt4TcF4nzAu.DNgMoD7n7ox
 SkKG.C6LPi.3iCHJJRofAqjGnKvkDVFuB.FFrtlq_Px9yDAczLEHeTif4lf8j1TGO7BiaceYTkoA
 oH2cqYbbcZAaDd3Vv_.IM7iE0gMQ54u1Xfw.Csjrz.j8OhRvyRu5KdCukt8nhQO_8lsrySzMUrz8
 9kZTNPpiVcgfqetTUIHRuHLaxFYoRC7CetaM3Y2nOi2gmcRR.fzatB8W1JoEJw2x7dIm_BhTdieg
 o68_t.UvvVjxVlhxGSOTa.LYCQ2KXzQVmk0jkZdKVu.tZ_lQuVgG1ak1d5mlU_1qKJgPqpR9eh1k
 fEuyALqzSonJzcxqcL0VPoPppDdbEZdtvl7rgvatwzuJVOPzc4fLFFnAIzC8krh490iEU5lXi8rt
 zESo5JvLQq65hvLnY6hqt7fT8Q7NGW_QSncWB70mUngrOJTq4zJ0WVDNpwRUMXXK3D.oPaoO2yGr
 K7sxtPOI2HlEI7.YLsbTZKmrjQsKKOV6X_bnnb9lLEcY135T8HXJn2W.yQVRXVnj98RR7tp6a_pT
 Ihw3F7o7G2s2IROL_AbtslBlpZaU8ounX100PvWFmDX75zkP0YP6udauEqrW.bs8qxnOrxj5l_Dx
 sJ9Bw7z8LCn1bLscOwVvNSTdT5d2qWQcfT.cR1nD24mT4SRmQT9_LbgY4brXwPSmR4zFwwLb6PNE
 CjcW_YikhxaGhYKT95duD6RcxBSLxzFQWPcPjQ5pI_9rOt0SldHQzslkE7ZljWhEl3Yy4EyrIrfX
 yPa4gr2gheqyqCASFI7P7Jx2rry3Nee7HNaWzNzCMwnI5ALg3IS_UYKybDL8IWmhBLhq4N9hKss_
 8q7K2Cg6jX2OTjf72vUsXpBcXxd0g6RHB8OLrOeUT.Lnr9rMjLbycQTdccqID3IyW47Qgnp5ylMT
 QkpH6CZqRq_eAGq.fDD3xjdJkTWJR7aNht.k4ozS81rd8XKNlW1AzjOTh_t2dFAkZOczTI7XTX5N
 ho6VPw7x2Y1BUItLsnF4QSJAsOOElVm7FKcTxmSktzKsw_CDeMG0WsZ3Z3V2KckXx9Rs500MueWN
 eFOl00_JAD3IHU8RQXiQyvZn8K0idLBneBfC7fvEonre_kSYNodCDM9s.8Zg4OCjdX1BoqYPDmiB
 vN7DcYnOOpqxEtr1yHYGn6nBg6rw7KZTLpHmOWtfECD5G.ScQp3evRi7OxeTbVl7FHZ_Ztyex2vi
 4xE2xd5pD9bIdMKn7oPgtTK3x1jckEQa6qKSGabqi4W4SPzhG1ECvYZYJ7mxmWBCkraVSkBewkCi
 lK3mSGlqi2W9M1EDnqmdd665RDZstMOi3Hd7qRkedqMxeoSmuOIlihuhZvNUOC8yhpZEwDpETk1M
 kUMWCPnCRRZkxF71oz_HiNHoOqnEg1wfUCfYD2Hbx.6HUoSgxC1tBtzXkzBBeV2AP1QnoNSb9NAm
 TGWCl4X9L42arqis1dWydgCDMRPJrwp6zqtolzfrlBjJOzpSefDP_5xeSqy0xxZ0V3d5hAPvkHKT
 zQuMuCgTuwUpLI0XBua6AmZ2AI6OK1AmBNTTOL.WwCwaREQaKqWKhYfAi3mgUNTsZtjhK8a.2Fz_
 dJd6rTOxldG_1BCTLmKYqEMWTqXtILWlJY.6XiNeGbKjbALtcd7w66hxph9XMMoCxYrAwMeaybPZ
 xlT7DcxcmFDVKsexQ7xuvvOSjfr0ixkdb_VKH
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 67f77e70-c518-4643-a1c2-ca7e1eec581b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic304.consmr.mail.ne1.yahoo.com with HTTP; Thu, 3 Dec 2026 02:11:07 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8763db0375a975c1c174d03f1599c151;
          Thu, 03 Dec 2026 02:11:03 +0000 (UTC)
Message-ID: <3d40fd04-13fd-49b5-bcd2-7d21ed3a729a@yahoo.com>
Date: Thu, 3 Dec 2026 03:11:00 +0100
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
Subject: [PATCH net-next v19 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
Content-Language: pl
In-Reply-To: <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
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

