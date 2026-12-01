Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169092;
	b=OeFDMsGt1O8r8Vy8wQMkOiALTU3eX3Tw3BsMddbZ5JlZct1CKiC9cSbxVw/sRjKDy7uU
	 +7uBHd/ZrpBqKvinpfrBqrM643J6I/W6aowlsg7wh8nsg2u55mXuQp3FHAZ26Fk8kGRCA
	 wTjtEb6Z8O95ER/DpLVohlxjjSZSIJHI1yxisp3MfiF5akvz/6jRJG3yakCDTHxYeYh1L
	 JNuOsQaKC+2Ex53v9wHHaIE+tlH/cMmMiBixXGhSJlCmwZ1MFcL8rd22xBqno4Gn9q3Ro
	 w5PwCELGvXDJ3pIDh1VuMdI5kYved8gQQGmmqAcysxjFhy2fUM7ZIrL/8a3O3SWsGYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169092;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=MVoM2bF8lUOmTgIFgx+kpwdJPzhhjYUO0w9bnk3TAhU=;
	b=R7Eg+YQ3n6ecFmrQxCZ6TH+LHIWeGP0O/qqeQvMgNOhvOUO5pAE5roHTTV+w8Brv7rxy
	 UEMfGfQB8BBK8/Tj4KwMFbPvwSN58fgeqmRF9M9sM170q/zzBWnaxPPaQDJJd7WYJmTrq
	 8aYz3qCNRuDKQRak/QExetvUJHvh8rr2gX2Qo6xiZpdxzEzUVvJVrXL3JD8EyoOpLPgK+
	 uhZuW+EHKqVcHoPz2m8vt6akZSLJQuXTOI6KDHk8pCtE7fE+K3TU32SkEnyk8QZO30ZlE
	 hpsvNFeg+iK5m6++/iCuhkeY3o2isp0Y78LGcpBcWaZdNH+VRlVDV30cD5Jw+Bdfd/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=JiGwJ7K1;
	arc=none smtp.remote-ip=66.163.188.148
Received: from sonic303-22.consmr.mail.ne1.yahoo.com (sonic303-22.consmr.mail.ne1.yahoo.com [66.163.188.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C58606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 23:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=JiGwJ7K1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169091; bh=MVoM2bF8lUOmTgIFgx+kpwdJPzhhjYUO0w9bnk3TAhU=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=JiGwJ7K1+HmfpYOA37kxV3iN302PNTsujTsOFP9WCRYRSkqZjj+88G6fM3y3mH/Vda0KpubREr3bVU9EQElHOsDIFlEjPRWbcDWn6knWer5RVHDViH8ORPe2yALmJBNKXSGrBl0giTXIJdsQxxKvedjxGLQAKkTCBKE/X5c4xHuzl54xBBn0yEmHzO1p3d0buLxC5QBMWyv3xoIGPIOJs+N/Buo2X122gVeGPz+lVw7cg//ebNvhgSleX5BuRvTzLtNaMdQKRQPwIKyt752Y/KQM2BgOcV6IjmzSFNRR8W7x0PetVRDNhN+TJdxDF5VgAgLRaz+t2agZsO+AoD05Pw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796169091; bh=o9kihRumU4FeB4engqG9mFW8U7Fv3W/WdWeRIz9iXKl=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=NKqPIC6A/UFBsH1wwdUZ+hG21NdUD7W3+6wHxdhL41cGG+lN2rrmHjwO16TQX6r60ps7XmmldK8nwd5PtUJjWBQdgGbgTHRDvtTDhaC4d+1MkDRW8Y2WAG/5a80JLeIbK2J7396o/bIDSs2eHFqjTi7Sxq2CXbcauMvQBc+ma9ihrkUKwlKZ3BL3IM+Wk1BtSzgmnXS8vZ9Pj0MAxRgAO43lPOUQyh6YU9dxmxATNeVUUgVW7JlCwv/huHMQvIYpZCtjOFZIknc6M91fYIJN5JH6JaPuxrA5ZnbjkgxXHh6J/rfQasEwd6FRi6OMbc/pYgR0w19IMs8D9OrVKex/FA==
X-YMail-OSG: 5aLdOzkVM1ngqEh0qyyM75dOPzX1gnBRnnQ98FeWbhWWTiHIaeAr42WMxMT1DEU
 ir8Rc3rBl_PKWL7k4xo70bV9akinQTfylxfvQfwJlDeXNGkwl2MfVoGUAI1zNI8Xr2iyEIt_ey6c
 ZAIvLnefqLFVf_R1ZB36aj9pNfAJ2XXP_YWGggLBo4ZpXpmqTbiPYfrUYTV0nIrBV4SkdDrMWvaa
 n9efPIDBBrUZIN0yf9RNrHnlbN8dB0rG3V_ydxmWi6agey9OMgkWUu7.O78Y0a6CXCnzRTwV9s39
 r7ijB8majjvl7rp9el9GEZtyOXsojTdx.L9frQrE7PLZn9mhTDEfW.uuaNKqDQzuN2N_0vbQqnHn
 9mwXD9M_SDGAE8fqGN.AXsv4iUDZNnO4j_m3_U9Jm8USAWojSJtd6TFSYlvLusskN0TB77NbB8KC
 94_bqdO0mjo27_anfpAXAdHTrGmq6_6FF2unekb9nUIlxnxnF1ICumSGBJBHs1nT0.Greqw8BdQL
 Z3xlwK3NsUEPIBXysUKRK1lKlvnu7wHAGyQEQQ85UOxyil51VtI68uF2zYZGkJZWPzYDMYZ5aad4
 27.PkObnsovnaLvNszH2j2BdcPg5CmOyb9zQtO4yWGU9xVZjYc_tWOckXbEX3je86sNj8YB8Q95f
 z3WPugRTTh2NMlYm08GVtYmGLleN1PXSLC19vUrrRol9aRNpgsFhZ7Js24obY2kFnOI4Ysq6VPXz
 Chh3uA5VAiJ.gwQPtJahBthCCzJ7KkTw7DpKpZfNIlDDrDcafyWv.8fMQ7Y0zJC3yXDlJgDHwNyt
 bUW8xFhoIevoU.X3cCQ0mj7snmubci0wz0YdwfCFtaSj.M4zT8w9TFK7Fqk5RF9MiyteGKZz_Op1
 srFy7_uizgub.OeL4O2K9IYiTofiy1T5jWBBc4_ODayp4gf1oiv5kvv8wl0Dt0h_ChrHfJBGGD.l
 ee_QzVsm4aiOwEgnoKjFFr3OE7579qc8H9yzLbhfIEidibj.avf4Rdh5Y9TXcQ6Zc7AvfGOvKmSC
 iUXg7_Tc_YJmCB2zvdRqnb1JED2JImdsaLHvBl3yEWlHRaOjXjjeyD5yqNRoYmkdZgel9hZ_24ID
 iKGzmU60bLTazXpHFAotuRL8pfbw7V3PDllGWJFVZuHnuJOSl0UI82WZ4bZjC3GoNjLKIji7.isX
 ZB6Phfakh.Aw5pBi8ZpRtkK4h4n_ZKCCRh6udAR6mtjpDftp7hdDXEDgjebyaz7IRq3qvxM8.m4c
 LDg7i9v_LLZ8CJ6MlhmUOcFZCsTZS.nWqmYHeUs.8cxs_TL527V.LNZfuInoyaybPilfb3yCI0Og
 lzl5LpE9RLY8CV6hBmNNcKYo_CwRdv95eu_jmsdBFQ.7xxe0J1mvMEhws2QhJI4uq7JYSawGylm3
 yFmsJ9n_81OzhuRnIJxfHyW3S3QZc5JaP2s07.5t6eJYeNch.YI2n0V6YhaK212zIUmfwyFjsa2G
 OW7ZutEKtHaiGOGHsuPV8IbV0zuI31F4VyYQwYIclIRr0xcZFW83fKNqcoNNU6GejgfFl.XTSf.9
 ayqZalseaLxMUC6cCbGZ3MyQKC.0LWbLLjlUKYTP1rChvr5CUVkTjKsgMTX2aLUhxTC8iFS_WDvi
 6ZIzkIRSDkHttkVQDGud2l8NgIlPjFuAQPIWtfWLhW3We04794ASMEQWy3Oh4WSt1ErGrBI4OQ8Y
 EC51517lsravGPsgIgbiPEk.k5X2CSC7Jm4fdktoxCT1fY0tE0oHh1WC.WSd1nRWbC6qOUfFxmZE
 atInaQT1B0xCy1aoaE4sieSH9i43mNxtS1mfK8Pouz_Qj_XCkeBA.gVkXriGTSGxt5fHM0dsOHfT
 9l4RhN_NGphwh0wevr2vsS.XawrMx4.AeKhweKtuJ3S3ILOVhSqhztwre1m9Paf8.XgULs0DSzdx
 2Vqv3DZUVLi9HItYQDyTT838lMl4EGaSQqnXRQLSz2N6WXeddcxaWORn0Ufv1pgyGo0Z_BLPHwO3
 fKt.V23yys4ikiHoYCN_VKOp.Rt94FIz7uzmj.a4BrJXOk2rJr3zaMqGX4QJ8gAhypiu_xqlNZJk
 fAFBMPMcvFamkN3Fx7uG4sEI1dx9s94V9TOzNI53PChv5kJBIVvZDHD2jpaDFO9ciwkensFEISAA
 vbcRJhFQHLusmN4kNC4hJBVxsoS6Yi9JRw.wVSL6OyrLoB_5VRlmoxXQ.vX65QIChqDW9aTHaHCL
 q8SkTOP1v6LtbI0HPbkFdD_UVksJ3MlDMi_Ukfh7ZMcYXxDVpiAz1EHT448olErNoeOIiFVVCZzP
 uFXaxWH3rN2cX6dmLzK5sNC78yiGkODqf8v04U1g-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 4cd23089-ec04-466a-8c5a-ba3d35045334
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.ne1.yahoo.com with HTTP; Tue, 1 Dec 2026 23:51:31 +0000
Received: by hermes--production-ir2-7c4859dc89-8w8b5 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ba7191a6b730f2b38f5e0f0cf5c10cc6;
          Tue, 01 Dec 2026 23:51:25 +0000 (UTC)
Message-ID: <266ef365-4cbf-47c4-b92c-16d2935a44d2@yahoo.com>
Date: Wed, 2 Dec 2026 00:51:23 +0100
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
Subject: [PATCH net-next v18 05/15] net: dsa: realtek: rtl8365mb: set RGMII
 mode for family D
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
disable SerDes 1, which shares them. The TX delay field, the pin mux and
the SerDes 1 disable are all programmed before RGMII is selected, so the
shared pins are never driven by RGMII and SerDes 1 at the same time.

The family D branch is not reachable until the chip table entry is
added in the last patch.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c | 103 ++++++++++++++++++++++-
 1 file changed, 101 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 5c2e470..e239894 100644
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
@@ -1279,6 +1310,54 @@ static int rtl8365mb_ext_config_rgmii(struct realtek_priv *priv, int port,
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
+
+		ret = regmap_update_bits(priv->map,
+					 RTL8365MB_D_REG_SDS1_MISC0,
+					 RTL8365MB_D_SDS_MISC_MODE_FIELD_MASK,
+					 RTL8365MB_D_PORT_SDS_MODE_DISABLE);
+		if (ret)
+			return ret;
+	}
+
 	ret = regmap_update_bits(
 		priv->map, RTL8365MB_DIGITAL_INTERFACE_SELECT_REG(extint->id),
 		RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK(extint->id),
@@ -1844,6 +1923,8 @@ static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
 		rtl8365mb_get_port_extint(ds->priv, port);
 	struct realtek_priv *priv = ds->priv;
 	struct rtl8365mb *mb = priv->chip_data;
+	u32 data;
+	int ret;
 
 	config->mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
 				   MAC_10 | MAC_100 | MAC_1000FD;
@@ -1873,8 +1954,26 @@ static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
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

