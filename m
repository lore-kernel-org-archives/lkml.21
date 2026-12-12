Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075089;
	b=VCdM73cxaUR1d/Zr/brxRkmDwJv/P2mk3f6wemCApOL0a8Wx9f3colF+g5jYynxrxjpi
	 ab3rvhntQ1Tp66d4yvOlhEZw/v/hxGOwm9SlH5JJ0tkY2k7xujXchZtCO3HeqyH6QxIC6
	 2xdcJcvJ4QuIVaHqaZJHAHcUi78k19ADA5PPgli4o3l4YtwNH1TBUF07Ern1nPM7e6Krl
	 w+QvGFgZgKxlMp0LcaOkTSsHh5v29BItZkJmLsgCnaJlksZfGB7bIEYKjCpsqCIK+jHbX
	 +Xt5FH9FBPFrqBl0jEqbpfO7zKZplO9mPakkS/MFKs/HDECht5GUXf6mUfcsgaWhbLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075089;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
	b=xjTyTmpzKijfOPtiq1YFDLGzEsh74BugIZtnUbR5MzKxS1D5bdcAYalg2SZoCUjiRkMP
	 b/WP9f7xTh9RWBvoExo5nrTGPWAkum/Te1X9D9N7GAxaSWpKowKjpMFMqvbcaQF2vWB6X
	 eH8fQbyQO4BOPmWlVczCZgKiAAbydke/3KYkQhHnvbfFKewISwzL+K6Sw2ITadCi1zaXE
	 NYtJLB1001JJzumwNWzeBbZvkqUSfcYEJJa4WgHC0SBSzpjeeC6rT9mwvTcUlSPrJ0+W8
	 FD8tHhtJXUpjl2qdvznhPsiGB2r4kH/WnmVy3R6PhxW7sxt38e9qlL4PEP3wMEouiFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=qQlrk7mF;
	arc=none smtp.remote-ip=66.163.185.31
Received: from sonic313-56.consmr.mail.ne1.yahoo.com (sonic313-56.consmr.mail.ne1.yahoo.com [66.163.185.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 215E1606A338
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:31:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 215E1606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=qQlrk7mF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075088; bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=qQlrk7mFN8xKEZRflzP5hfJead0v3duj2zjHf+l+fe8ROmj++LlzGV7VvZClEx78WtZBKaF/gWb
 evat0UjIyYrZ4C4H5K0E8BWVCtn5fnQyvTvJesNLYU8jbuBs9ZF5PUVTHVXZAbn6+pgRCeXR3Svwv
 yti2Qq9ODS4SPUDUqsEeKhE8QFiHdCgMmypiPuGihDSUkziYEhvxTHsit7C56ufK/Q/3o0+triYAv
 PoyJcgBOI1u39ltS0KXFy3v9PBaRVYdfN/j6beNxRKgffEFWmc0pO7PpbDgqyzHc3v93YZH3+Z3jp
 SiRFPkjDS9i+CdMEld85dV1NeLFWNsyrrgJw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075088; bh=OqsNCfXy+0UrKfY4DI/5G7iV/tLWYmubh7gQ+M5a/gS=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=L467Z4O1LCeiJ+u9l7/8bBWQJlv
 E3WBDLkxaXAtGuBebb99NABBjijL0nBBsvaa+YhW0CAbl86tzGH3Po2rtHDtbqmpHPz25Kubol1Nk
 BN4mg1EpOgx+2JOiOtDigk+KApID7IGNFw4unzza6RMmCUkYchCBrdk1A3WjZdGp2st4pS2u8wmKE
 0Wwa9tvKU6SRExtfTAPF2cTod13SmWuJcg8LqXax4bxifPe//ZAfQM59U3EH/G1WPR/pyBEFocfXq
 fp9x5Jl/mraxBWJxQ7XS4IFCXZlnlUicyt1VsMSuWeUQSJfTxTF/Dmau1NRdqSW7m1H7EoAEU8zXT
 fI3hUew==
X-YMail-OSG: rOSOJ3wVM1kJ5PXgEB40Uqpkb2.eFwbdnfMPeK2f34mE8W5Vif9Jb3gZmoxl8WS
 AmvWlUPN26Q.In5G6uz0SqMQNa5HUzfLQLmtoDbIrLDtegLrvRLM1NU3fvnLWUp2E2WkqZTAIcXd
 VlVtblwmkUVLJXOm8UoIohYpNv1tznrrLx5tmhJ9ReZTL259FMZyavdd0Pxpv0WtHswKHBAXbzJ9
 hwtXNzPqEeCkhTKyE18beo.W1L38p1Q9fkAGiBnlawW7T51Au69jwwRLNnIMg8xWwHuMDAZjdJFM
 Vra5zSro7uYpC1jyg6NgrJ4hDHohDC7HIcsBrOsvX3B14FSHPrK_qJFsrMqqx_40tE23ZQBxxmuX
 Xo_8zn_Gqv1nCHN8nZIr1zQC._BWNzt6BPoM7qiRMohC.iOD7m2asylZmI2lBS_tWOwNvaSF3elb
 mUpwrpMKfMk27YYca6RE5150IN2OhUKlQ1wiolV2.uYk2AJcErh8MRM.MNN9FxfHC0VnC.UErGXm
 ChCJ9.1ERzVluSLjwroP5E8s6kHiTtXfDAtmQa4xql5cV87N8OBY53SR8In.tPWCPbS5e7rWOKKL
 oWL.iy_ODzw435omkdBjeZof7zXvA.Q.RvDV6kqTIPdN1HLl57ZA2KG1ZWsOb.x_nPXVAjlx98yX
 pIaazvqRWB6nzRloLLkBSuM.apEkp5vxNzHJFAYS4b_nZMpXTfPxuikUSMY4tGENajuIC1NYDpTR
 gaJ6F1P5qkj3iBOqQ0836ArOmyq4KGvdrMvz5bDH_VRtPWc9f7hzCKNQnGpZuyv4j1_tUTkKS4Tp
 yCXY5he723ZqF2D5lYqQp.IcoAh6kfyA3LTsoUplDTVma92ytgL_OV4u8e.O9xYm9I9uhQHFf2FQ
 InBU.wonvKXdIxS72f6tCLTdIzEv0A2dGgCreDmw12s6_mRysQzZ5eL3ZgIz84ohIWQh2DK.W_Pf
 yHpU.NBb4EsDjKvQIP2T3LAcFnIIc2gwSbXEkHQQndwkVFHXdjuW4_5w8zhzubtaFmTPT.SHyiWA
 htG0kBH5oF0WZaMDp.IeAsFEciYZ93V_ecFJQZfqNGMHQ7kxuzUsInO5EYZrVWpZigRecxaAEvah
 Wb3XPWkYz8K8JfZz.T4KHKPnxezxGK.QdySO_gMqAwh31Q0Z6auoSi5yo6UrcsTrBE.5t85POY3t
 tZfVRXVnmNEhGjKSdn_yb36eZeyT3sC1ZpT1MkBanNI6XLaegND42tcBLtyBRZQEt6_LuPqdykdL
 ndGFXqC5ZAM3MHxp4rue81jDpygUY2umlEORt3QXiXztOFFoWhhLkgcjerN1O8FucrRFDsn0PMXn
 IY5YCnTNzt2jzGNqsTIspUU3OGK.I8_P6CV_gubYIYc0eC4P8tnpQL2kp4vsBhINzLIZ3VUBvRqa
 dcSQyJliNeIBQxwNMwPXjSE3p3KyZlzM1MnbPDlOBD8EOlChJj_aHRfad6jeEC_b.tbFdps6gvIO
 No4B91MAL.PVEqpjpeJ00gFeRk1Q_booV7S.VpSdoXNa_WJ3VJhKOCIKXrdgOuzXY2LPB9rezdSF
 8vLmIdBGLwiRwn38FD3PBDel6AaVBqU1Yoor_mgBlMTQzx0Ucscy2X7V2X5xSuCoT_06ra7Ika0p
 vyJXqx_cmlIj4CDxftMbd_sqjRqQ6x0JYw7u1UBK5lJrj8c0awQ3gGGQEr6CcOyHOAf1EKg.BogL
 JAV3YsvBfMoiI6sc_qCId9O2eD_UDJ6lpagx585n_bdq7zkgJX9v1G38RmVx7NlE81eLAFW5pXr6
 lj60iX6TfE.TcvHpI4d42otwLuzV0VV2jLlKrAS1Od0UC95k7BxKvnx7gk4EymQA25i6YLZqc5Oc
 aystW5TJ482tkhnMbRt8Z08jAnE5TgxOJn9yJyAbg9.ZHoSN_LOKceNrOTH8DDojnlDrDDn2BMPJ
 JMmoBhpdpsvImrf6SfYS2vMvWUWxfBd1nEppLoN6o0KgHQSklRTL92P3tf1uFBk89gfl37vVJldH
 hfoouhUbdSTCMRZj45iaZrFf1QOzZB8K68BJuqqjmre8dRDCjQvBQdhHs5piaQIIoC5HQqhRkXIQ
 JzhxwxcctJOUXRH4ehK60wdw6Xp.fToSvMwvMDy5jvE627FdOaOUrdTxRHAtVYj82C0ZAvPswIbt
 RcoCszgdijHwq78DVSeW2iFoH83ASAZ1vhh.0Xsw3NHjDA.uojJtCuA.dyTBoJuUO_dmmfevAoCx
 YFt6UQaN65APOWLeJ5sWtZgtvGoHI791Reelm09Cw4k1mSrQZpy_3qtj9M7Xgno9CJKJV2YSCXLl
 oGX9WYaGBu66WCKK0m_MTse2QP1iXqw9tbylPEjyGHQ--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: e6223550-8022-4493-a5a2-18a15fec0b2e
Received: from sonic.gate.mail.ne1.yahoo.com by sonic313.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:31:28 +0000
Received: by hermes--production-ir2-7c4859dc89-4b5bc (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8048acf8ba33f38c744cc1a0bee4760c;
          Sat, 12 Dec 2026 11:31:26 +0000 (UTC)
Message-ID: <15385146-8c22-4a18-86db-c30356759b19@yahoo.com>
Date: Sat, 12 Dec 2026 12:31:24 +0100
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
Subject: [PATCH net-next v23 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com>
Content-Language: pl
In-Reply-To: <c445d2af-893b-4249-ae28-765837afb33f@yahoo.com>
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

