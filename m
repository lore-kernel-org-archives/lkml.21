Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263886;
	b=a7Bt/19iR6xmq/rS0llKVDTPbwqeJs8T6cfciU4a0SY5kZ3vX9h4OG6hp7u5Jk6921Rg
	 oC9EmHo8tPAD7IgoEcILsYn42OzVWkepbp9YVpNEL27LlKu8dDmJPDI93TwgeCdWHLniM
	 7Jq3pw/oR71POYg2wRK/BEJheVs/N7XzcjIQ7nKnGLwRpluwthFfdjBFOejRaydBPlYtB
	 aDepZeMcuiWzb4Inq7NDi1f30+fGTchYhWN3f3whDPAQSwa6OtMdSsV9hxER/IIKhJqGk
	 OG8nWzPLpkkI4CaOPi39DC708qgel+uLuXslD0LQIB3stxsUTlbfP+oJ/TFuxTyfdMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263886;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=NQHvTMgpXUYr+WeYYFmIHX3Vmsek0gV6XiAKQ6PcZ/Q=;
	b=adcsHhZtuxoBv/xiyROFMIE+6Y0gIoMbrywPsQhx3D65P5ewDwe/RxbJe4FSBhSm49Kv
	 W4q7tS4yA0v0+JV4WhKPHpGyVlX7qKmUE2IIksgXdkqrMLaC/QZ3pST1MzijwcGJjr6XP
	 lgGDsholeKmFfhu6wg6zY3fhoABjGyyoBpoo+40ANTH3I92P0Gp4xufZzhbXSakZcd1yg
	 U6avE8OUtYVyR3EGBSkPBSse37zqu241JHWtXFXU+lX3bV4IVdyb86yk/6Rph2ZM2HHRK
	 fNiCe3rZUQpizTfnWIATVxvfq1mtJTaeJtmqCzwMi4PlgQfQvqJ6I0pkX45ltOwnGKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=koZN1XrK;
	arc=none smtp.remote-ip=66.163.185.33
Received: from sonic313-10.consmr.mail.ne1.yahoo.com (sonic313-10.consmr.mail.ne1.yahoo.com [66.163.185.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7654606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7654606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=koZN1XrK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263885; bh=NQHvTMgpXUYr+WeYYFmIHX3Vmsek0gV6XiAKQ6PcZ/Q=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=koZN1XrKPRWxKehVpWklWWmu1fGwwilYNN6tEKl/0/UQ7M2VVbY7tWbnkHThhng+sDKL+YjzY4ZKXXZOYc+fciwh0FQeATIUzvxnLb+WHLy3h080yDyy0z00La+dicSzrHzh6KzyyXHdIr0oxHFq0N6b6yy3F8zIVmSZKbgAEz54v7861/pYPVjtTywLFbxe0DJHjfIpsoJKpHVNLTFnLoAPEcOnFJGIM4cV2H3hRa22GObRAVirvkUp0Lp0SvGabzbLZNjNFz8DOf4OJ+7pOizg8n/IuluyC9RKlSZbjOg6CcmxPp09Ra2vEa0DGseGZQsTAa2a5hxk+vfX44htnQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263885; bh=w7vmdHWrN/GcGhQNjtjDPqjgV7QglMzEZ8E3DBUBdH+=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=nAnTNNtERxkxU64V+d1gzmN+LwnBDDlWiONj6fByPzMGbz+a+lOvgM3he8EfNM/y8Gxbc66hmhkwswEZabg6yWzxrgym5sWDN7SsJvPeDW5/uvgdyCPiTpwtps//gbYlgWUmzV69mcf02qIcdWA/TZz+XhBlThjnEKL9oudsA+lQ8CVFXmArOx6vxY0kmpKWg3ozUb74opwnoPWaDhYJxKOY+J7S8XoOPEUHGPk3tKL+0FBe6c4QOkydRkNF3659j+l4IldseVwk8hSVcu2G5NQHne9TpECS0Bu9+6tS3aTK07oV1hCvQyqmV+4LZ524QV06NwGPhiO9Mo1xY5/fQg==
X-YMail-OSG: hDPy_B8VM1m8BdiPZ8aFk4HD3p2T3VvLXnTwvyFmjLF78NgqJezXEuE6pCxVKoE
 rGBfTEaKgllkuA4JLU741fULgT9V.QezxkAT5d1YyPHVUKac1C5p.tS.Bvjzzf7L_PL0Q7sh1yxc
 VSvOvWwN32NEV8reFWRY1sbxCrgDJTEa29d3YGyVL2pUsxfgAtZbR5B6s6owwGNkaS2XLoKuYIIs
 gdu2PxFFeMaSLtrAO4nntTegyqcCHDxtzbUptnoPJudubVvbgKrKnJoqwvneCsTIfAwPr8A2vTVP
 s1vZsC5LkDo_7ylvQpqWpDiJYCh6sMGdEMmypy.deJTXihIbeW3DcaQN6sYOvf2npgvcjKqrTt6q
 ad_uhwlhX.1uF.YspjS9LFl6VGBnY4DZ7if6n.6DptUk097UxbQdxayFTuf1zO03MyUPQkJqgcuH
 ba6HmToyUGxCXArnl1Xij_nrxkiBiVECLqws4mYWmI8Fz410oc42e_qPbQJYnIW.e1rPCifKEFwQ
 VHYywCB4XT3nxlc3DtGZOgZzFZLFKdQULBnJkUCHn2Yh6vaQzIBk6QqB8Yw_4.aqFdCGYDA16_hZ
 bb5LI4OgIHc.VrXyFLQy5KjGD6H_wJ2JWYhXTl5JM0RNtCVKe_Db6tZitNkXVgypoVaQFcipUpJK
 tPQKfenWY0ouOG4XEM.J8HE3IZO92DpStpDq_9Y93FF8toZahr6zenT0Vx8efpd9WLoNbFevuPll
 iMVLW0ZRPJW_yTgzvGkND9TSAZrO5L3Wehy6zYGLp53q.BhB2VExu9z8D5HqDVTFOqpJ6EjbjB.G
 fZ5vXaNFsMOy23bVVY5H161uKGJJVCHK1Gh6mOosSJCF0jnEzSu_eXfuOk7muGhT5CmSbAaIt4iO
 Tz.IkyXtztrg0e1_icBQkT7LOjBQPCp4.XlkC5wm9z.A7gdOswqDCN0H.8O8UK6KKenZuHXDGF8m
 EmoYNsyjdJrS_kLD6ULdfFOx58QTs7XCu1cf_HIgjf4Duw8m6A3Wj8.I0RV2FIBFm2SPmRJ2Lf6i
 N0euEkR.NelWlfeBIonOviRrgRsZ2yvd9rfhEIpCnAkkPL1mdUXYSZqlzqHP9FZBenVwF5cyTHNC
 KtGHstz8oPuO8Y.i1vr9voYDAz5bFZr_Rc.d8Ssg_9lAWRv_QTnjRBvl51uxOlPwjxXdlr.34ukh
 7Xsp0ObhGzM_VGVzaDlVpOIjj2l9KTLgxqO2nwCyd75GYVBzWVsJ1rvYyIHUkKDqisSxT902qFbY
 zEBY4JRx2zGF_WGbSHDaLW7qqx22g2SU8ewplSm8eqSAZkPCRmF4ZbIKUgLwwLE9EnKPYm2h1h4M
 0VEip_3c3Ozo9H9wAh3OxpQ4KGE4atO2pcefaNAB9J86bevkjf9Y.Zsvh_0zo6m2T656b55iORB1
 r5.4uB_6LFz5_13kEG_mAMc20ilmsUyG_d6fFqPAg8fX4YXD7yLO.t7NWx2Nk2KS2zqBovlPMe1v
 IaDK_8wLBpUTeCcZCIiq26cc6ntHbgHF3hUZYpqXRLQ2j290y_TvAm_4ksYeigPzoxMMNvDQdX8W
 9s1q8CuRWGRjH03oWPfbuzpgNXV9cTocYb3DvcI0UltcbddmSigOP2hjTq3CtSMRnLLu.r6xhOfT
 xfOJfGz6bQ0ncDO_HFVysTA0ftK33AEwgpiukXb6GJBkW51mUN1Ytk6jyFmzY9oZUdonq1Yt2ViE
 IG8JRBXWPNjJc84sLf_5lr5nKNjpF81ebvK18gpZq3QbAdGks2wA6f9CKJA11O84KfjMcPsTuJIG
 kIkfJ7ThNO8OlId4aqz0OvkVS0kgMFdxa4246rIGCvW1ApE2mjoVDck50.3c4rC_zVrxshlRVvmW
 ZjMRTiIc27BiWkM.VKsN2E4VPdjoHhu6yv8c8S_4ZJfzRsJMUICrfju2848PB_xWo0eFquA3pRr_
 m8b.jkzvC.aGGLBUzT.Fg66F6P58iw4guJAkUr8GR0DP7ECenakiatfiHE7GwjHg.XAk22k86x.Z
 3lAVO5M.YtN_FNE3d.cCcmWMzFHbGR_7nDJqQICw1ymSrTTcWqcQpibWvso4cqNL0TbQFugYtmMa
 nu9LxjH0NOIgloCGQz546EUcAdn6kl3y1hUYhIepH7Hni8STIJ4qaXEq5o698Sg0h2D3Bf3YAM4v
 vyP8diT8yO5yB5N7qywNXVQSDt4Ehzw_S0XInjzPFdOM6xl0JbMJZwBTbCyRBDMPQxmMEWCHXH1P
 6ce92Ec6bBc5OxfngWP..Ah2220QSyzwyB5RJMjq9kPv2vXRmmFtTgXeNa2vGo1JGtJ9QGLbVLCu
 yJ5AT7iA91h0TF2l3dGy1_4bh5BlgUy1aHS78
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 9b4846b4-d596-4d85-bb27-412294ede5b3
Received: from sonic.gate.mail.ne1.yahoo.com by sonic313.consmr.mail.ne1.yahoo.com with HTTP; Thu, 3 Dec 2026 02:11:25 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8763db0375a975c1c174d03f1599c151;
          Thu, 03 Dec 2026 02:11:19 +0000 (UTC)
Message-ID: <97224fee-95dc-4e47-a57f-a75dd6c99b69@yahoo.com>
Date: Thu, 3 Dec 2026 03:11:16 +0100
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
Subject: [PATCH net-next v19 05/15] net: dsa: realtek: rtl8365mb: set RGMII
 mode for family D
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

On family D, RGMII on extension interface 1 needs additional pin drive
and slew controls, the EXT1 RGMII TX clock delay field in EXT_TXC_DLY
(0x13f9, bits [5:3]) must be cleared, the pin mux in the top-level
configuration register must be set up, and SerDes 1, which shares the
pins, must be disabled.

Program the EXT1 pin controls explicitly when selecting RGMII instead of
relying on reset, EEPROM, or bootloader defaults. Set the RG1 DN and DP
fields to 7 and 5 respectively, as prescribed by the RTL8367D port API,
while preserving unrelated register fields.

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
disable SerDes 1, which shares them. SerDes 1 is disabled first, then
the shared pins are muxed to MAC7, and RGMII is selected last, so the
shared pins are never owned by MAC7 and SerDes 1 at the same time.

The family D branch is not reachable until the chip table entry is
added in the last patch.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c | 104 ++++++++++++++++++++++-
 1 file changed, 102 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 5c2e470..ccf20d4 100644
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
@@ -1279,6 +1310,55 @@ static int rtl8365mb_ext_config_rgmii(struct realtek_priv *priv, int port,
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
+		/* Disable SerDes 1 before handing the shared pins to MAC7. */
+		ret = regmap_update_bits(priv->map,
+					 RTL8365MB_D_REG_SDS1_MISC0,
+					 RTL8365MB_D_SDS_MISC_MODE_FIELD_MASK,
+					 RTL8365MB_D_PORT_SDS_MODE_DISABLE);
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
+	}
+
 	ret = regmap_update_bits(
 		priv->map, RTL8365MB_DIGITAL_INTERFACE_SELECT_REG(extint->id),
 		RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK(extint->id),
@@ -1844,6 +1924,8 @@ static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
 		rtl8365mb_get_port_extint(ds->priv, port);
 	struct realtek_priv *priv = ds->priv;
 	struct rtl8365mb *mb = priv->chip_data;
+	u32 data;
+	int ret;
 
 	config->mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
 				   MAC_10 | MAC_100 | MAC_1000FD;
@@ -1873,8 +1955,26 @@ static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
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

