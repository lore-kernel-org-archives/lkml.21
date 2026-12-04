Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421876;
	b=38u3w044KIOrPFwWJjCVnnuNBV/ScSM/iSiYKhrNfp8mvfiVz2OtFUGcujQ8pJsZLPhG
	 72iMX5GwZt2PJBWj0CCQSTTN+Tfg9TBb5GJIcPME2T2XUyZbE8CrSdGSjeXdScV4BoGjh
	 BjpWciM6Koo2OYAU4j/IqTv27fVLhPvH8sdyyWDa9fcB1ajoRAhNf5JrzIECFmZadM8py
	 56rMGA06gGL9rnSr4pyXdsq6PJflQ57U7JIHA3oP8gF1+s0Tj7UoBwrfLmMFDeGNCEK5z
	 aiIAOyNgXCffuvQbFGejz5jvyt8+VUrmoIM1Q2ldQVhMXrVEjDlBx6XmkNDpZXtefQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421876;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=NQHvTMgpXUYr+WeYYFmIHX3Vmsek0gV6XiAKQ6PcZ/Q=;
	b=16BSiR2sY+0LGM5t3HsiegPeKWIxuZwVHF21nrar0sWzwRi1K1rbviGngb8x9JMjDiTr
	 vupOCMj3Es+13phHlweQfu43fETGQIyFN8G9mbNgdV6oq9FaKe/zX5gXvd2KMrVovI4lw
	 sl6t4b1sUXNgBhVPJqs5wrOjJW/mxjEJuaubQLomGxrbxHrchIYh0sMbSS9/Ohn1H4zEn
	 W2tihKDEX5lT22MU9OwlCxbnZFx+gMhVUwlbRuolJe3p0wamLLMeYaAJ5qdw/0tsrwF5u
	 SYRLWxs47q/ApVDuj/Et0bAyKDk4zTE4Nwp+Sn5m20TdForZVjkFXlYHwKIEXHRlsIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=RdClrJei;
	arc=none smtp.remote-ip=66.163.188.148
Received: from sonic303-22.consmr.mail.ne1.yahoo.com (sonic303-22.consmr.mail.ne1.yahoo.com [66.163.188.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9746A606A680
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9746A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=RdClrJei
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421874; bh=NQHvTMgpXUYr+WeYYFmIHX3Vmsek0gV6XiAKQ6PcZ/Q=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=RdClrJeiu/iYLT8WaTGd9dRGh5aJjtt2+4p+dhsiUEZRUsi41qkLwQkLEDMVFoeXNNZaa0Ee2O3
 rbJJY5SAkdaVUlVzCl2OKJTK3mHDa54KPSZIJpNNFn3upMEr5wr6m5OCiMUjCHygDWpMkTkeuM8pd
 we7Qbgx9aUY0PrMny95JSb/fFVv1XHmh6Va6gzKVfK+EnDOblU+aSB+kpsf2IAXTTvShgaKhhrvnB
 sya49BJUfqUW28WKYo4bhXH3qLx9eCWNyIaAF480naicHMzvGE5erbJxZIKnDiH+zDI4iy0/RLGgp
 +V3gj30cENl6qNLXLXr18dfaFeqsEzXfgr9Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421874; bh=n/YDFUwVsUNXfJ6CB3QxmTweinCOHl7mrpxErAsYW1A=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=UgrQvwMR/PU763qLwjX2fC+abR4
 2TKRmzMLLIVq7JpFmxMOs3XWDKsJgxOhb7uIUH3EQMeCLEhF3c4hPA3KCj+A3T/4pyE/kjf2tSSMT
 MGOhux1Nc9UWL/DdyJmMwz2TpUx6KFQQiJJnCwOCl3Dyq946PZTnBB6HlIWYE13iRDOIMQeNHKQWC
 eSo0SOGIfAAL+rO1jQqWRHpBQmjgRYR7NIDfg8wSQUUyGXLTsNQ7P4Q0jugJ6RwJ9ZQ7ligBy82kZ
 73Zwp5X8PJu5KZEdxMURhkhRB7HRUdpkHxFWC6+eXDqu0geYge7GOGoQlwTcEeNwUkVRrceUodqUA
 d0pZWBQ==
X-YMail-OSG: ixa_s.IVM1nI.REVJHC6IE4KO7sOVtZ3Jej3D7xGWAkaUMA2J4qXK0ibWvcCBzD
 OFtGy_Ep4I8cnCTMf90bpxzx75.DML6I.Yacfuju6Ir_5RkmdqZQM.DIuhlw8C4PhHjA3sLSlWMN
 2v9eM7Bnz7l_tqIMg14oqgVVisIqG.nHZ3A57MQUufHqCWSKJpEKbfH3DgRH9ZwIc.uz543wZkDN
 nYFPm4DkdJ2dHfoQmXLJQIx51AWG5DUqvIBmqxLuT3SeKYkUxPSy_y7rktyvCJgj2a6mZ1kfh4eW
 ppnFAxnvCDZjjGUecO50DA8tzHinrktT150zHCROY6RW1bGJzT9GNi7KVv.lqsMjw_lO2ajpxKGO
 24Ms7GxCGIJ_p.06NpXLRAVF7XtzirklYK559daRaMagg.W2UtFkmGCpnJvulIEAsbTDeSbK4oOt
 eDrEshP8GwDW52iByIq60iJH1FUFkfIN.RmAi.rp5kGSX1.RWKEGyhWoaIz_6PA8xcu9nfHTpsLh
 Rt.ibB3WDOPZzMTXNfrnIt9E_Pl5aAtmtdZqpRSVba8aruKInlyYt.43lyH6tzlVx90dq4vuGOae
 psVe.JgPftIHGUJPijDdmp.ORtzHDc9M3rjPHzVOwpEp534DZAhTe73O3gKu2tbNoEmehmkUs7q1
 voqQUYAJ6P3zpfeniSlKxjqa9bx3iI22IxzXr7X4aH0yP2t.R6RXa72GzqABCbuacvi_Tqfa.luF
 1aPxzzoyVeOc.aWFuDO0KwSBnXylsAQbVmZwXhvVWF.uFv3BydiedMB1Zv4x_SXqNapYm2Jdxpxe
 2y9lNJ0OmregIIsySugyv20O5qMrUbmC23JP2onzLVheg3skzQ8rdYzudUjEwhn9US.uCxMWfQxQ
 QTmOGgEheEDErVR97yM7jPJYWC1E0UUkt5ZqIIh_VmuvQBJEDx0o4DB_n6aalTN3mmE.kcEdS6iZ
 abEgZ6GUjCO0z5r0mz8A5dW3ijR8mEzHg0Q3ikPOaYjpyD5QVaBt4tpi4MstKkJ0eCGlUWCfnFzi
 l7OVdkq9zhaCvBUuj6PtKKlsX_62ZyqFr3kN3ZKzR.Qzk70OB3bdVIsKuDCrJz1iaOQNJ9Dzz5tx
 FPeexzyMLrTtqDpDBEpOe6QvE_CtsaId1DWD4d2_xHBdLRHp7wKjEIl5gv.aH1.q5_iDwqSDxMJV
 H0LM76HL6a6ItOKWEfv1wUCHQEdPkOUrqqcGHalM7UIdqNv1QrFK4udjVpHbOwii_AOMSgwhLA_B
 KY14FwK0gSB.SYPHe6MhLFS5XLI8SK8m4xZjNXa0.A7SQBAbeJg3yFI8cNYntNTiOz4mrcCBIMUU
 947TgM4N0EShDHeW5XDtkk_UE1q4f.vjQTOZW.LoT1f8.FcmYTxUOuI3j6hq1JT_YcxPFDE63LKb
 Sbq8OusuRkkyMPDV5cY4OJjqHKuRj2l6xzx7dC__TaLUbbB6IfSKZYaZb8G5iIFx5Ib9CyI3b2wD
 aCkGv8D6SuViVbANKDnEo_5QIhEexyAbRYuOv_ksRkZ9tu8A8Yym67ArMDLnc_1gCiRYjcGiFbrh
 0auh8PxSLqZxwTAkivTS.xSnPbIR_C4MvIShQiGYYeMGOrL94rObL6PrtWMb3Ek5jLvxMO_u2Tqz
 HMhWcEIvvOxG.E4MENDZno4y.frSYHbg1emAZHAcYW5r4foZKZV7WiCuquX14Y6_R0E.VR4v6yrt
 ZrNhb5KZwYFL24ghJCSuU4XtHYetVDrKUFJSvVJ_u2FW2d8_PblyTsYNos9pVQQOY83nuJvTPpmZ
 Zpw0LoSGHeJArnMgbXtjVu3Mq4dp87SeNXEvbP1zwHI5NadEqP.83I7MV_KQiBYJzCV_H0XvTUXn
 TdBawGoaxxDsIUQcgJ2fSkBebmfdLU87sbh8HobEmIeGhE4VkNsQNnlbe2Aj6Uc4NR2EIO2ilTs4
 bacl73Gyqe466HUwK.a43aDxcYgg.VimbrFmJLF2gf1yc52QqfpcpNBnYPnAvLyX7TUFwiMgYtHD
 4NkqU6uo3JwPQBNV9lJAvkle1DyV8_fCzJerfWR8snIW_c1vINT57NS1zmI_L5FkpdDtsdRVK7.s
 P.8wlhBIhbVmU0UM25Ky7bL_us2wfemrvP5_8Er53w8Q4cJ95TeRFRsWtkGEFwqXh9zumNeGroRf
 9hfOgir0Q2l7wCOdqMxyvGg8si_yxzDWS1OFDRjTwAxqed8l4gO7Zai_1pwXG0oqJVomXPiMNCGm
 HAeQYQzhyGmLOYiC.hvg_33Kxggk8qzZocnBe8rAAcUObZ0OP3RGMycriWHxuqErDAhPeOMaGy_A
 eykqvFGLvVTJM80LyNE1ZsO.imKA22pG6JusEhMOuPw--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 5a35ab36-a236-493a-a078-95d197d8d346
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.ne1.yahoo.com with HTTP; Fri, 4 Dec 2026 22:04:34 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID de3af766082b3ab7fc4b83278806e301;
          Fri, 04 Dec 2026 22:04:29 +0000 (UTC)
Message-ID: <a405247d-87b3-46bd-b92d-b76f591305d9@yahoo.com>
Date: Fri, 4 Dec 2026 23:04:26 +0100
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
Subject: [PATCH net-next v20 05/15] net: dsa: realtek: rtl8365mb: set RGMII
 mode for family D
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

