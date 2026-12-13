Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179014;
	b=WXTA/mhoBtxpTvf1t8WxV7yJc3KCiZnfQNvLjHssmKyIWczT2ic1z+Zqp3fl56sQsePy
	 RlKuXC8Pg86UJE2ARBPA8cHj9kZaMC8ZzcoxRjiMrgfoVzVJ73RTfGQC4GCgkbicRI25j
	 Lhpaivld5b6xjRiGvXLxnq/aEc1L4C5GYEzZl3EAFEN5HFVGhzLWyHcALh8pBR7f09WC/
	 hgwl6YyBkQAYbWNk+ReYQJXBVuVQ3P7oOmtaaLeExASW/8Hcug07KCfTPZO4k8hz5iWnA
	 2W+yni7krCYyWR2KbH9UepnKOZncY4Uf9Et5Yju3i7TOdimrJAbmauG4eUln12b3A1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179014;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=SbSqDDnF0A3jUpP8KUk+OThNCR11eIsHC7LsUb1mx60=;
	b=adO0X5digx7xWuNTrjFV35Y1R9DIX9bvEqZStcSu/+TGky/CSa+WGm6A/hkCOs3mTsUg
	 Zu5OzQbCK09vPSN9DTOc+E3IFJ8csWaVBioptak93ry9UL9p3+hHHvyteKzi4sIjdx0x0
	 1ZOZoXBgbtDSl5/WtjxosAsIHhyZDPL1fFr/bXo9XtzaPSJ/jglzxWpDO8WwATVtwXFXi
	 Mn4jDyNMJ42oc7jQ+taaTVAnVewuliC2jv8UVugNS/l9KbBgkrC7VzW0YqjFmgkM9nwnw
	 5G6c6+wu9XK/mx7j9SSBCf215noktZIGzlRtspDtqomXigAtiJu7TjajTQ9KXSs/L9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=NzermXBq;
	arc=none smtp.remote-ip=66.163.184.43
Received: from sonic317-32.consmr.mail.ne1.yahoo.com (sonic317-32.consmr.mail.ne1.yahoo.com [66.163.184.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDFB8606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:23:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDFB8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=NzermXBq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179012; bh=SbSqDDnF0A3jUpP8KUk+OThNCR11eIsHC7LsUb1mx60=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=NzermXBq0B/r4g2s3YxgU6VJrpHh8mw3LAs/S0a6WDjJ74pddA94eqIC7NhoKNND3BAmmOITglL
 gDJNHwlQYgvk/yQErxudcnS6Zbw3s0kc4sDXj+VKeo66NYayRt4oox2kFZcvDx5cJtjjlj2Jowpmj
 nH8+IlR5b1BxRubd5CXjiehy6wgd/zWNdhyB63HBinG1vc0uKirjDIBnF1Aw3FcrubUNT/jT5zBZG
 DkHio3IhDRgZXeQbEstEgLObas8pnqbTqAdiUYHN4DnlS8VPvw5amEJX7Efnv+EXWqs/eRir3XvZK
 tMxDNpabjDFu0EqiQxGF/a6L5V20guQuA6CQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179012; bh=F7SPxUQ5rB5vs6o18KychvSbKU6gFgWl71dEt6mTF2S=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=ohOCCIh818nXnfxQ3XxIXskK0PL
 wn1mpCMxne26fQntXlhudNxi9cIwvS/spvdIMg6r2FtfZCdFkf5+jk/qSOhiwhn23L9BB2EJeg6Cu
 dyvVDyAEIReL6LjNX12UuLp6+w8yxOe3GOmpR6KTNJk5iHTwnsFcWTTeeRgaTOIxkbXdzy6dBv6Rb
 3qs/2XVkwkLdOsPpVYSosx5r2ZkkNQdlnFoyVf97mFoFODr/Tw0LS8KKilAhqC0xTAL9cITnUQD4B
 /lrbQP2Q2uI2C8Wdl8vW5s8XpcfqV12J3y7zgnJhfsZKx8Q6yRUgvGHPpMSsniyf04ET25KknXwz+
 3Ftmv2g==
X-YMail-OSG: 4DtIcawVM1k3j0zMMh1gx5mrscSgj13S7AtgpC2hjQu86513Ib63UIH_yoyjdNC
 QTdlIXRgel._jNz0zCdlj_W7eu4Z1.eAD3ia0bUJbBNHjJsBb4y50YyKEjUrjAtF95C7tDt_e4Tf
 _b_nSKB9G22EiC07_VVdsvGSkUwaGfj7L.8AMoOXHkXan0TSZvncorl3OjPaoSaQb.GksGb8xOvq
 ofO3PeIrEfw.omoq9AZmwb7_.ORhOm9AQZASfiukUMqlmV3p.la1_hKtIAQ3vTgNtDF6_moUeIIx
 _cCaH_jT3jMkPOL6PUSmwG6Z_FoQ4JGXgqYhvIrhKhwufY6a6X.lo4hQwAwSE6g4G6hO6dGocIM_
 E2wdxV2u78vm2zLtuF60Z3W6gPuRsxkzF9KlKxufVF_njTVP.lpmicjhfrEmjac7vbLi6_LKH_Mc
 M9KC5cWN.NHWRA4evwz3dfdAPiqK0WG_MBHZtK.xOSK4Pn59p_dobWEFp_HkCIEMWPoJxjKY7rxR
 UbrUItBuciIWMTY.86wi0Ey4KEh64d6WqjRK3y5W6i24rA.Ykuw8aE7cXGxJprhFO6XbojXriOoa
 2uKsojwy31v9ECZAf2Lo_TLuUTueMZpXn5wu4i2e4VQS6BCGhI8uVZyJXE6SknP.OF9WuPwfF8ai
 BTYMIpzVOsKeX_b8H0n0sntq6vg6_b79RggubophN7hrx0pQRWem754hS9RWo7Ay6GykeOkjawij
 372eW43brhJfh4H58i77dllgOFxims1Gy.n4EXAqF2yf4LhO2GxkP6jbIHMfzNAjl_uO6SlGtMZi
 zIZSHVIcsFxWXiVp_1qMh2_PI7avKW4d1ntlyLjOk0oaY6YRp.HCjYP0zkeR262kmu.IH8AOauX2
 .LXoMyjc5YSd9NYq.H7y7NRR_VA.oesScWFg8PRa2AKacYU5RYFtzrZau5aOhPxjIMk2XQtkBPkm
 HI2Vg_G5ITmeRvOI0IiBxUDAeUH2zVuVRsMmqJiwi2_nJPtABJ.L2rWmRKNrDBeQBilVfFP3e_8m
 7Ji24Fi8bGzyrHeUMehQimTSDSvCG8bGeAfntbpi88pJ6ghGkHWWZDTHn.RvbEN2OXLDfSQJxOc.
 380kFyz_8.bA0TKJlAZ.qai8ZZNzJ5nxq9VW7nuP2ze9jNQlXjCs6zNra0k8L6pNqL7rsoXchfDk
 vwKKGzMpQEtfgL.OHN_irGtSMhEjsc8nutIvcBGc7CYw8Jq6HDXBYwU9ajW4EHRom974OfqdD4bJ
 4REw3utjCGps2o45VQHMiPA6K5ataUdzGjK3leSjd5qpLtpqYKny8E7UegBJ89psIIbpnxz5QKYK
 oUHVMeUogDuTz0Zn2fXkiz4GiGcNX9e_BKk4w7hHiEoKtSJz31r1OEJ9ibjzwZcoFBeMccdVnV.J
 NXGXYsP_MXjsqBBlppwiEmxJtsKOWaONqzw6x9NX.Q8YYVKrWkmg0cGVMgg.E_UW4pP5uR2zvvoK
 lPSh5_EcL5SmHNTadEKItff1kZWtgerT91JGHbLvY9u895Ff1qpLxZwjf5QM8lJ7vPG7yTfkHBgs
 Gg4JSNczuaYP..9HXPDe8W632ZJH0QJaX4WTbacIhWKWK4OT_1E2ZLrC3AeiSuDsYbO11iKsjOEg
 vEhNwymPjlm4BuOEUcg8CL0BpOeRXaQJrCR0IDfKNVZDEp5hOZHKCA.VsiSvZ9DKTo_F6PPO8P2B
 9RDDtbrd3anTids4itRsoZ9Cy6dO2tkRcgnFBLlSqLY75CSFnsnZfsmybGv7Nnnt2jBh.Vx5RkGU
 g8jv_jqCIaFvN5ltuTpIYzh9ArUdZgDlAAT2Uk6ntjl1vk0q1FWIbInQDQlcbP_.nNdFlONZ_GEe
 ciDdD9rxvBzCXnkosAbTh.vHjqMChE9yicvyWmn_JGSB11cts8jBpmLoCWu09gWAUJEG2W6jZ9Tj
 sN9CiLer_03VAx_yRBaPX6I_KUl6b3MsnEpDCsFmkH40mHv5ItTCnlieJYsPieh1MHcHXf_vr2AL
 rXp7Y.wQ7hln52I_dxICKXcze15rU_HK9bU3lAe0eBxaA.uB1FXoMZXB5YuvbdXAVWKkXiy9_1RM
 XCq7jfNoBQT_dvX8PZE3X6kXNcxV67Mvg7hoOixHCJg6T7WL2ETjZqym93N3VsRe9T0CSsqAUyvN
 i0IpzQjis3YA5o1s8ykFA.7bqcrZxlKBXnJjoKxHtBFKo2mZli_ZCyvL4uFeKg1m4gop1XY1iRve
 By9kmdovFba8Qfz2GZHFKgQqMRGhMzIFy0MFM3fYff7wYeZ3kvOr3R2HnyWN1sQWWW3UTEmRVoQY
 kdXytG12oz4cMKzevRW.ukUHGcfhKK9StuH7y9aGlJmDAn_Tcqr6A
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 9f4f1bed-7897-4c0f-92ba-f4cfb8ee538e
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:23:32 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 7266be8ca227ba113abdfd34ea72fa0c;
          Sun, 13 Dec 2026 16:23:29 +0000 (UTC)
Message-ID: <6b884acc-a16a-4789-8fa8-6a37b99899a1@yahoo.com>
Date: Sun, 13 Dec 2026 17:23:25 +0100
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
Subject: [PATCH net-next v25 05/15] net: dsa: realtek: rtl8365mb: set RGMII
 mode for family D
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

On family D, RGMII on extension interface 1 needs additional pin drive
and slew controls, the EXT1 RGMII TX clock delay field in EXT_TXC_DLY
(0x13f9, bits [5:3]) must be cleared, the pin mux in the top-level
configuration register must be set up, and SerDes 1, which shares the
pins, must be disabled.

Program the EXT1 pin controls explicitly when selecting RGMII instead of
relying on reset, EEPROM, or bootloader defaults. Set the RG1 DN and DP
fields to 7 and 5 respectively, as prescribed by the RTL8367D port API,
while preserving unrelated register fields. The sequence also sets
SEL33_EXT1; the vendor headers name this bit but do not document its
electrical meaning.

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
---
 drivers/net/dsa/realtek/rtl8365mb_main.c | 107 ++++++++++++++++++++++-
 1 file changed, 105 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 5c2e470..f3f3af8 100644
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
@@ -466,6 +472,34 @@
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
+/* EXT1 pad controls, including SEL33_EXT1, forced by the vendor
+ * RGMII configuration sequence. The vendor headers do not document
+ * the electrical meaning of SEL33_EXT1.
+ */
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
@@ -1279,6 +1313,55 @@ static int rtl8365mb_ext_config_rgmii(struct realtek_priv *priv, int port,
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
@@ -1844,6 +1927,8 @@ static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
 		rtl8365mb_get_port_extint(ds->priv, port);
 	struct realtek_priv *priv = ds->priv;
 	struct rtl8365mb *mb = priv->chip_data;
+	u32 data;
+	int ret;
 
 	config->mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
 				   MAC_10 | MAC_100 | MAC_1000FD;
@@ -1873,8 +1958,26 @@ static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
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

