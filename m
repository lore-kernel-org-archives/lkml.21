Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950452;
	b=ASMUG63dPEXfpx4pm/65s9Mvu5HP4fXUE2+a0aFYLKn/y032Do3lsDZN4bn+HXMkow3a
	 Oqp34wubDhowKYEDBQBj+nBUnvGvBnE35GW+VDwZdtKfyGWFF5Rx59uHq3UM+GauvWFBN
	 RcEc+s/E0Dk3XTI6IdlkesUutlh8zp1nx8O5qbNcDLLxT0fS8ycf+4+IQgNGeSL9i4o2d
	 k88GX0wQ4URrtixwuJ5lmCvWUeHl5XUxYmbP69dyqUU6H0UgTZXfKK2s3OrgV5+L1AEvC
	 Q9U+JiBmuuYmQj5XznVlQw8BvdCBfjC4uyIwcvXiiH1Jr2ZbROK68n49akx3e1nSWfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950452;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
	b=oE7maQLceSRgk9nhr8DJJz3HX8NQA3qYYHq8Pk0ZPFS/gxG+vI9yXYTrY9FexyMaJcDe
	 g6SGI5VtY9v6mOlD5z4jTYA2AzyEaLFZv8J7we/DWZb0rle++VavtS33XIsKUlb5I7KuH
	 HciB6zpk4A8mE4hwP+aC990WsN5o96k2IrdeNqAWIhdF1v1xqvUK9p3zkdbbCX1HlfDJp
	 9SxB4rQFTG8wNusouUiPGz5FUOAqEKAFh1CfItqLOAtN2EVGQ99aaBajQpRwPkDKhr99F
	 TYSWAiYvtYUbB3NjPvdCRUTvgToFWEAn/NkBlCkT1Ldadw0OxwNNUJx9vvzquJID8vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=jBBbdhK5;
	arc=none smtp.remote-ip=66.163.187.147
Received: from sonic316-21.consmr.mail.ne1.yahoo.com (sonic316-21.consmr.mail.ne1.yahoo.com [66.163.187.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9E18606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:54:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9E18606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=jBBbdhK5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950450; bh=oKLlzoWb2GyfJuzb4mDJj+3ptHgqWrpkEo3RBCiamKE=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=jBBbdhK577hyuBN13u3KOz3bKtUcPfG1LYgPOlcj5NM64AMU6jQ49pyyCerHhYEUat3LB72v1l5
 hbDYdp+N5hERMWx7eNZ74xzCdJamVOp6mNVzFIz6/MsWVvc3CE7qkLC2PETqDgbYCXy6jecdi+NS9
 p4pmG6hRgs6k3xKvWxE9r+85XO5yU0EqTBtL+ZpkoZF12g4UTwmq8ajmfv2lygmXQjoApCEmwXUW+
 eA8x5o5NpRUPbeihUZn4E0WZYkfz/oVX89wYdATovFuVJEJvaMhUn5Tp17Y4E3rPQK9DRLi9CNfR2
 S2cDxGH4ELb7VpcBoaTm3DoHFfNMT00Sj7mg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950450; bh=S5iGbJWEi7PK/Plbyt3/dtHzJS7NUKbT53rkzdeNabk=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=g5tG52sRiRJ0nK9LB711X/kTvNb
 EfaAhie4KRbgtK+kwpRh+Jxo1A6NYwrtD2f8ieCu4uvLUbeiJ+10+SmUhHXiNrkOxmeCDHZ5jKG9i
 gMwMRjxddkNL0gLDQAXEzrJGZNsznh9zJnP8enMq4WpkX8IRjnAkBrlp0Yzim82Fmo67jEkMjq3HZ
 TTvoq9tKNLWYS7C9HqZ+13GZLKNBjZL2uRjzZCaJ5gN/xhEYDHJmwYe3kkfVjaC+U/Om3R3oqJPj7
 YE7N/5tmQMy5/EnrzApdkB5YTnvtac2s+ZhgkLEtU3u3BAZOVWa3jSTKl1IIGXsExuzitpNXDKWCb
 dE4XxZA==
X-YMail-OSG: BBfgRt4VM1kNfkMMeGE4PL8zSSRG1Gm90GLkhpmjJ3cmG4DOHA6yDGHpS05VJVP
 OUE.sbrJPkbbBXiNQDhvJq8z_puv1yXvWsSRAT3bhJclizbN_wtELj0g1fsfTAFaiUsf7Wq.gRAU
 JbiFEu__DlPQyVRsacQ00TRpqr7JKN3ZmvCWk.Br5GA619q6Of1CxsuY7IzEVFNTFyKxA2PsYDta
 uoxCywvuEHURHikPCvW3uutgZRwVeZnZn2m307nsh1FVKSgDq6Ixv9y_Zt4rdUijSS3wJg29CpgS
 lCsgFfAE8hOdcPDnGfFp1g9uvkjmEadAVYZQK7G92af3S1UEyURh5hFo9GIEVULsLzpkgM36TrwA
 .ccLS7sy3HVr14k1zXKMml6vHW_bqBdPVqA_ThJb5Ne0vx3E8LGvtO1_Mrry4qhQw8lnmWG0klCR
 ngnhfvvspHdAyc1O_iSeOcBqpANe8Z.JuEiUXidU7KGsQKGUqkHUOFROSjTB3h4z3YSR_QFJD.Dz
 .3dcwxVZdXUCXwpSQTq2MVB1xyVLpjE.noabkFYwCmi7PqS110SzqruB8SW.OlT6gOox24pEejln
 E6qoLe20b6.cq3yX.6.XHdzyKggFSSHdbguKrpiEdEwqR1iyMEYD5ptzNVG3R3O6Li8jqNwkLw6e
 LIlqXV61jm7LBSNgH4OHgcSsIgEG1aYytkNdNRbYp19Pg.Bc2ezjRdQU8Ub9wOrx81Ejb4M9pCyT
 QTbZYr2miAHlsRglHiMzpvk6NJsGoSEd8P3nMINEtL60LB3xjXEpWkwZ37wntB8_BK3a_kaQfaFI
 LSMBcy8vhaeo7LTbu_k4XEuzgQpLorxmpy8KZ4kIeiQyCEiH5Q06HN0YExYsI1_O.roxhLWafsll
 _f4x80UZhnYFLNj6XCAvDLJ08vzYMEWzDaNr948K.3IidNwQtHzhdOfh5MvwQipadk37HdNTsAqn
 F_uEyZUSds_StqZXTvLHSIs7ITRuw5ep4fEgVtFcPW_veVdBUIC4XHGItTx5_shrEd8j3CUpudRa
 2f2mKdCtloAGdTJbNnjXq97PS.f9aYIULt8m5NMwmWeYaNL1X2_mSbLWN3mtMl07nqXJIU7v.Xex
 cCuw345be.4hvgsWK5mW.d29pApin173IZcP6iVd7wKtMICGRaZtzWCjfjkyVVHUdIwewQ69JZHg
 aQeiaqMG4TAKLmJ4tRjmhNTbdi83FinqREa6hdymXdT6uF5YdsWDSek4J3RPu5RinSszTOkLfnWV
 s07RmKL7Z_xZxt2iG2YOVZoHMpR40Z1xfb_foH43RbfUnSHuDSo3xfyT8wbA9gr0zF5NkwyLpzi7
 kMRh00oK6Y8mjtFjdwkk9RtJ0ckZruQrzC5nxvOr1_IjkZQU.rNoc6OFMvvWSYrCiB8q.76mb2Tb
 fG8rrCOkVNbDK0F.X9ATIbhOeLYHSdOpwwucXaSrH3HScA97woJ5kNqRg52f0EX2vhqzNdVkBjwp
 rbRGpSQHRSsYGmT9ujo1fe0YSJnRkm6OE59df4uLwiGts4HJq5PAA39eJsSSIQml9hLiZsUboyx3
 Qr3NF6nzYZ4ijsIpVzOfkeuGFxoVzZeQTHfW0KTfjub.INquH7c9KVlHOuPX4s63U_to2ewAReQJ
 i8VPZyNUQkiFNuY.EFNCkO5HFhpRGq211xvUGWU5eEmTRi8c8FvfNzg4c1CyrpvtOF9h_IznBPFZ
 6mV8i85O.O4jF81ZnkPiPR6K4K8FhwEkvBW1gb6eGgII2fP2f2aU6tNjPfXpeYbTSgVFBAUew53Y
 xhDgo9XB.4y22yY7yobQzv00t5m2Ds0Rrh_bIUsocFbkC9Qop6A1KvWK77uW8XxSXz8.Ebp0KaE0
 lK8h0J_L27rhr6.DJHkUtjrpS_ysKyJC76WSmPCkaLx7Qxun5dPKR1Gv3mJcEv2F5bEBxi4z2U1A
 sQvPhli2YyUteA0mL.AEBpraU27zfUwkVxhCIYHOsLtVp88TbQ3AtlnuYfePi9fnxMX0UiLLrb_M
 KLUAlxRLdMrk0eL4_l2nSbIWkhXFesNRYhX2biMJXU.N.aT46xxpdZi947s8hQkAx4lIWhTqYhsL
 yeAzSoeCNEjsl1.uNwQlhPylddj8rXJiAk422z_ZVo1y.ISW11f3xKMLDJd21oULs_Bqq0d5hqMN
 DaQ4Tar1uZrUPSHj_qbHHENegTUkAMtj4cVsCuadCerUpgH.CuRvfQsD_WZZtnWw0Yz.ODIev3E7
 bUFDtol91lJPj5IIL.IkM.mJl2WlUSBQfq91QUVG.2QeeYcNYV_aj1VwfvynsF3D6vPjp7FSJacd
 pA0CBdPTn9P_FEOcf96KdQfHY9eFnH7OLMSi6uZ4-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 23f369bc-c519-4dce-bf3b-c02a83d14a8a
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:54:10 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 391c3a7a91f9a24e35ff49a1f6f28fa2;
          Fri, 11 Dec 2026 00:54:07 +0000 (UTC)
Message-ID: <213d8fbf-95c6-4077-b65b-f6ae37f4b448@yahoo.com>
Date: Fri, 11 Dec 2026 01:54:06 +0100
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
Subject: [PATCH net-next v22 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
Content-Language: pl
In-Reply-To: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27199 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

