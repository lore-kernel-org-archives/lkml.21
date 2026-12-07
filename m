Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676223;
	b=OHfWfPTt5pCUM6rCqOn5r3MpIooS6fpuf5L/hMNoopkaF6QJnxxe74TnyqeJtu3VUxuy
	 HC3FfMCA0Jv4wLGz5V+14IsiD0Bw/VWQcBgaJNfzxW8XzM48tbec2H7ZuJdz0bdz82mVd
	 ouCZFVSSH0E0J26QT3aEtiBoxT/FzaOIrh/GKk8XaSDamCNFxeuLdTS1GjHsQWP3RpTW3
	 PiCvL18lNinhNfMMkhkRXRah63DNV0/ZFUJA6fR/aJN/dV0HzT68eNBy59+rhRd4s8th+
	 diAOxtknjyOq7O8BszXPPx+qfl5OKsGjJHFKZL+LZXYwUFdYZ1wasibGzpmP8RGnR9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676223;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=NQHvTMgpXUYr+WeYYFmIHX3Vmsek0gV6XiAKQ6PcZ/Q=;
	b=tRcM0yz771iuwl+yX1RF9SbWkYPYC5YI6jEgVeRDR33FEyfD4sVGPlAjlz73ho+6dua6
	 5BGdztKtADPDixNnGUxv8OUyeCSikXygBuZBEeIkFtsnozgHAVvCXNPR7SJBjzJtg36ha
	 zU1g7g8t/rYxJEnIata2h66u9hZ9U2Vds1IENhtjl/omd1Vr6Ywm9NZqWMYvdlBmzjDai
	 OvVsBy67Y4kbEB8jTRUUAuhX11usMvDSGP7ncXeI5NoSqCumMvKlgRbMu+Ego94V4rXzj
	 N2/q6xmL/3P0GDgYRifJuqrAmpiyMwFSjR2tNkWAzwOGQK8FgLJeQXFn9IQ5OpEfEIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=cvWV335H;
	arc=none smtp.remote-ip=66.163.185.148
Received: from sonic305-22.consmr.mail.ne1.yahoo.com (sonic305-22.consmr.mail.ne1.yahoo.com [66.163.185.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8A3606A688
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8A3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=cvWV335H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676220; bh=NQHvTMgpXUYr+WeYYFmIHX3Vmsek0gV6XiAKQ6PcZ/Q=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=cvWV335HrmVJMubF7AdJvBchE/jSfzCSuYr55w3zM38rbhug5elQQaS0XXI8KxXnbrf22PEquN+
 SUfzqnKTe/3jXKnwYw5bianNxe/wA12RpthiQ2jlU1U/tHFXWn74pm4GuNqRw1I3nOBu5tMwSay8C
 8AOYEMsNDU6SwHZeJ+Uc6V49u//2qE+5C2B/qPYlZD31ucyjTKimKNl6Lkr2QnJCwMhbobMInPR1b
 8XG8NIqov5mMxfOJg8skwnfKo5u5fVuv+YMLhO+jBhtSs4sGoUFxn/ir5VYFKi0ZKRqYvt7PByujg
 BozW3S/Qsvsvj2GyvpQoI3bH7hz1jDCoG4JQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676220; bh=oW7Ui/LlAfkR70Lhg2NT9puQgVBxKRrCK+ZzV255XxE=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=UIeeUN59oJwh06VusinTplVgBr5
 RgdtyrNDodlw035Q07giYm9GR7Mkh7pYDBvS4Xpy69IlvjQEsl16g3IfrBMY+GjHdlGOJJeZ8hv5I
 96h1eMsbO59p9JMTa04BSpaXASvewx3uAYw5XftM91SCXhN9wMpZOEhMmgq6eTC58RAYoKEzQBCa6
 y2TcmoxajvfQK7UjtZA/PMVDNUrKcsSDTjjKZ1QAWQFx3yinsAmKoJoc5TXdIMqBqI3q+aRJO8Gs4
 Q10C2xzawurnU3Efl42Zu2Xv76N63iV84ySNDtGXx/gjgrxe27up6n6LrdGVOe2U9zXdjUbqWMkm+
 tAJ+Ttg==
X-YMail-OSG: PqgnHwYVM1kwbS6OgqIWVeRdxkLqUHJaUSm0tuS4A2XeQC5nKxcPtEOg7yvtpu7
 AApFrBUzzN1H3XrEOlJ7NBlFbo6Anuwr88OmrdAi9UllCxIrSjOmKBR628ZR75Y6rY4LbcrquIxp
 GUL7dmgdZLMRcXPomTLIVL0PWDWOuPBPM4s06oHovviCoeA63sf8Az.r9XfkYigXiPKaktiTxVpf
 QhbCUcZnHVUoM81oFLm5irqOHsOel9IZBAe8aBr.3qr3jLZRhnX9lNqVDcw9wS2x45yveWu8xp.N
 GW0j7cOBqcZnGcJjitINtvEXj5h8ZxwitdkKCxwzyESF..Ng_I.KHF5VYKOP0LXA55UMKqwikWJy
 nGg10CgmNVvj9FrQzIpbRfD.Yti3MxMbmrlY9zqT7DJacwhOQKgLCGJZtx_kf_Ey_nlHCxmbBv7.
 wwiIoINxJZsYXsl8lz8VJKLXOPrL4O3adETqYwcBP.ZvK0B1VCVDp9Mwmi.6PPVyqWHEwBv0vHW8
 STSQi.ICh6fKFtk86flZV16vAH8J6YWo40vRXjBgG0AN0wLeBFpu45dL9h5DfQUDx1LfZtNEonLl
 i3FleZvqTnbMO9gOyGEGpgEDKI4Q4FExoaRy.V8mYdFc.CqHU.HUcMnxiyaUvyw2bA6b5TypeVwM
 9OSjQBUmFFuOGaT1JiG2sx3bHEiMAQwlPps891Jv.iCEZpWqqdp3Ky_6QHVdEcu8dLntaEF3R8wm
 4F_Am_QeUuV0lwdcjm7VNFE8Ekr3jlR4QpirCIyJdr6pfJdoVmex_1_bCZvDnH31nGRscbLvu729
 kilp8Kxqr_Mm1GqXukeXDk.r_d6VNrJC.0EiaZk8RrLXIWZ2YBKaCcQRmC3vHlBKY1gwKLgX5Cwz
 lp5cCkeiSN60h8OqLGA5dP7KiWfF9p.NC4QDpiozZ1SSC7MUD3DyCmzdVI926eDCIs._elwIN9PU
 tWxWP12Sv58pV1eVaIXbvsl2nHbcA3o5FIbzAWkzKr_5azZq69_yQJ0xYiDS.k37kFhejukH0nke
 xmwFEvoEAn4tw1OTBcSZR66gQOwQ_rZp__5Nv2Su3dFnh01vZu1TtKhyC6vf9EBiZbfOkQUY17YA
 BRuQOzEceCsQ8V1kCHkXZxFnM9cpuN41BPnFEElZT.tHdUbXIavg4m1duhGqUqLg._Rr0vu7lQry
 sv2k8A2SMam2bOJhm4_v8PoiH8oCv3Sw8XWatRVOBB_BRwyZH79UFUmEA3IA.I7ghkib90VdXDT_
 hLfprJ2FNmPWzVZKaeruCobujby.FBGRzRTG.Jx_G6ASD7cagdP0bUfQyveMrJLk1bUIgwVaWBcc
 sobNvJvf7alYApe42p_SIcS8u0Eox7cAC1BI3QEYYprT36tVjWmxikxPGAn5.NqSAQvXoAGwBOWA
 PtnLtT_HkoztEUslosu5wJwu1ZOS.5GBB46fM8i8zjRXN_nJaVv5WJWuoMUJyO.pdoECHkWwBa.q
 cV1gpIcZP3SZ4ZFpwA1YpeIRow6OxNrgoOAHqEu3A5.5eTtpmxLaItw0iyQQMVu.8lktnS2z5ztJ
 y7uoEClaiRep8MtMnIKvImwKssL9fmxv0GM9c2gcd5sH3NKaOpF50l6ZL9p4s7MTTHQOucmBSfQX
 HwsAo8fFDzFilqKoMsrTAAnvetpIUIJJshvOHNKGKj2rrdk5ve78pRs8qHKQ3YMvv2LYkWC2wfcz
 fEQ1QV0CVhzVIF_YKgi7eH5SEDQzcKhs8jkpf93zFBn_l2Fup506X1VjeDaJnx0dZ4IM1BW0EM7W
 _K6eOaj1IOavDGDv2A5YRQh3j_L12QPwbhN3Vyx8TVKVIqE7MA2vj.tz7MWUbAFN3FS2kmEs5Lzu
 imECiWL1ZbzC4KXZIIL0JXukXp8oN8jeM1ZJWDBi6Mg_QlXF.5FA.imVvO98T4kUYKjxf4d4YQjm
 twQ7WabaMAJnVwIrkiHrTNi0WlyMuPQqHVUjf8iPeBOpl4ZmJk0c7lUnr5FG363kruNtrccvTcqO
 bQv_TOxok2i4iRwCVK.JNaTMHZrr2CKsSFKGuhh4PxDntDTaqLTiwplRnjOHkKwJWHZtAZaSCxwm
 sMQ7SMELYLpStcy2Gi02N9CptlKVpHlJVJXbowAWZ4UVi6c8FJ.0bI4atcIIf.nZjY8iTPQvFtuH
 tuYTODN1H_CsrlCN4_MUxqdTtfVn8doddezkA7g2s5u2JrLKFHYdooQYU81hd22.PdTg4HP5wlLw
 x9UWCHgF4JqvIigNSppGmgBnqMWe5iUWV2YBVkw37QfBhDPeAQ0BnTDqsMBdb74dUHwhCYlfqCpZ
 G_udge_hOhZIcwAGyERA365SAoVp7.GuAgYoG5BCHdA--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: df62417c-a6d9-4b1c-bc9b-e1cfde614b9a
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.ne1.yahoo.com with HTTP; Mon, 7 Dec 2026 20:43:40 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID bd42447250855d9c7c2471cd5e879042;
          Mon, 07 Dec 2026 20:43:34 +0000 (UTC)
Message-ID: <7139c249-3974-4ea7-bb7b-bd6e9e15c356@yahoo.com>
Date: Mon, 7 Dec 2026 21:43:29 +0100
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
Subject: [PATCH net-next v21 05/15] net: dsa: realtek: rtl8365mb: set RGMII
 mode for family D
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

