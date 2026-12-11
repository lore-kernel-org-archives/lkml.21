Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950469;
	b=RoGzzaIiSawAaiLId6lptEgp0POVnqGQdiiSRQqVMXm/3EmzjeE27muabWGEJNBclkM+
	 igf20FwtnCUHGvqC0MJcw2pUBRh+qd6SuTS+HS8IQT2vXLpLa6yNEqn3cdhzrKpgM07Kz
	 ZR9eO3fhM6+xsU1//7ATu7OvLgn62EJ/qwoDAVcd1XamgIT0+T4dMgjQQQnorEU1O5QWC
	 ojIPMjUnjNaaCpSw1hj1AqU/8msaCByu1bV8rdQKJDZn/YFc9apXPn1e+rhseIdGYY/kp
	 GsxgdHkBUBzEgTMiM/t9qnwM07pqSQOkS0/qxEXnoyvPEUW/lBXEc8PjpCbasD+t+Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950469;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=SbSqDDnF0A3jUpP8KUk+OThNCR11eIsHC7LsUb1mx60=;
	b=YQIutLIz+CKG0nMn6jB9scf93dYSlWDzD7HXNnNtlIUO5hVXIGkyKUeHKAfbPiqR3Z6o
	 9t94VUKtRW3PISCQUSqM7UZr/NMqDSfwnFLt55afuyYRZIE1x0ylCMD5zAJZMq0xh7hRP
	 WJBFNKLiUsW3WpOzSPTAqmnbwukM/phWVsEvAIZiLZtqZ2m7/8PNoSP8JzkiWKhYGqgw2
	 bCcv0pBr6Edig5h4yFS+LU1UXhFRU1WQwBQrxhsNBUoBghyoW376zklsTP9Q49vcyO+iH
	 UVpaHp/TlZ2GIcNtyXWh6RwU06tu8rFrGNp0/vr9g7h4E5kgIQA6wpMV8VrImOV6P4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=MTXWv6EV;
	arc=none smtp.remote-ip=66.163.186.148
Received: from sonic302-22.consmr.mail.ne1.yahoo.com (sonic302-22.consmr.mail.ne1.yahoo.com [66.163.186.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0895606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0895606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=MTXWv6EV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950467; bh=SbSqDDnF0A3jUpP8KUk+OThNCR11eIsHC7LsUb1mx60=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=MTXWv6EVZOs6a7FSb/ptHnpTDR+w7W3SgchYbiBauZj99F7tIQrynJFmTtE1N+NWIzmYwA3sc4z
 McY5pihhGhT+F/YVyyY8eNMVIxjOJF41UXY4mYx4WV3/1WcxammXPoms3clCtSMxlM7ZrHJOI6mdz
 r0P5pVChPopCwopf9BFb93OMtbFSzl4+6AnsimdUVgUEzwoyR0mL4tU4GAw4K2497HCH1iM1Q2UFF
 GVPxUaPPMC6+aLu18uvmdoYmtFUn6V5nXO4HPWV9lSQ0LYf3yue5IIafgRfE2SfJZaGjnmP+TRGbL
 1AKGr65nJkExi40/F1oNC/O3jcaJSzd7n8GA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950467; bh=+RtT/wfyXi7y11k+ZXx3pHtCviezbI/T7n2C3xyptxx=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=po+0MKgKaugd8bJ4f3v31PROEZ6
 NcwQ0wDLkSi3aOhnMfrCNM0GSH/RZuJLBi+Zs9cbJbBKEJCCPiiz/12TuVCAHw5US1++te0vvPaGM
 VY3j91qpNR+DffgsDWlyyIIEBdAac2VULqws5yUDmH3ba0n/AvVoIfjw/iM38HUBQV22f6c6pRlvK
 MsO2Uzg6zYMPuqCc3VzUZfDpKe67tBFJFwjb3OYuVhY4fTtRXLeCE9P97SNrGe/27AEBwmqMX/XRo
 my7u9F8xlLfJnl/QmSiJVTs7K7d5z/JyZQ8LcpY+YrPCoWNDlm0Gpkp83h9l3WuFLfyght2ghFmL4
 f/8Hexg==
X-YMail-OSG: qqtiZlUVM1maPWa71kwLNJnTtf1RtS41EqIj.Fz6qzU9QTHyvFsxrFreP6uTsTH
 oH2.ySvkmb8s6Oat.6ztnaiMTxZpFKxPjRexIrdFCf4WYvM2SjBAL0RbEE7r0tevaXlHXoeXy5kk
 ndPF9QIUay50jBiLjd.YIlfJ0vmeV_h9fwGlE1ROfpUYI7nH3EdkVWAdwF8w1A4.AjAZPes80jUH
 aOSQhM4F9MtJHaz4rwn5XU4JCpsl6Ep8o01g9BD7u1gX9e39LksacJZThr2XpJcps71E0UpKskvv
 TbzSga1JbSovo..A9a.r4fu7ILQjxnDCrPGSYy1egLwySJ.iMtGeVp.7hSyWc2_0rf1oq6VrDgfV
 Non1d.IFEPZNS4j0aViFFyB_4whL0du3qXCUB4sVWnNSFsU1GJLxqoeYpFZfdGBQLJ_fXDZMlO16
 M9pFjB6l9pNZjTp9Cm0c106p1W15Nn4ejzeNRbztQppOCUl2Itt1bAFIECfIqe63io60rxqPJTGx
 TLuVpT._x7qcTPHxGiOqXHJ0bRLFoN7bRwT7znbvFSrRHrluss0bz7ciVIMVGI_Vnz0xCBa.v3gJ
 nsFIGubwcEWSgz3f29NrmE1G1movjRBovSk0ikXszu9FquOv961f7OOqnWR7U3_smfQfVaseDx0W
 05kYa9Eg_1qIUWnQQmxTTwe30daq_DFpqJhvF1.oDldnEGBNp6RbzjXvW3qXnbSgDLxWlaC5lpv8
 i2D7h0vwkJSFhcd6.OfGknmNvc1bT6miLTyRJGuuowcli1TiVfcYoyppd8MEVoh3jBRQP1lroklY
 0L2ka6tOR4mupyCcamfLigniu4n84im_Ozj.hn4a.oda_coS4ifU.GlkB5V7miPurPdFK.Um0AIM
 UsaawbKKQzGPvauH65l6VDezTTvWEuWx9q4JrJOlLDnjYp6AKIBAezYtALhNfcRsWu7tzXjnMbb.
 4sOhuya9.YpcP7BOyA8Zv.YKSY_6uPHVX.u5Le.PneXwqrdnFdSzhD0vhwr9gpOOMUinNVF8Zdan
 H2GXG3qSfDCHZLwD85cHCdmeIvMsx4xIyKBDtWaMKjSSg8DXaZLXy8rqgdSZS9u5WgeGJHdaGOiN
 32uyhufP4gNArUpIkJTfGGk6fA2F4nZWIhzmYiMF4pbI1BDSPo_CdQJ_M5OZHVVdqe7SOFlai2yL
 _t1KVGo3ylXPipWaKtNRso5Rf.I6xx4YceN8UHL5C7w.5sEa8JTPKkjdwsWkA98KsRZofOUZ3DVl
 cFbHFye1_.tyV8t_5ZRabvNS_44YFczgrPA5bRC0pENLxIkDSV9f2_cyks11_.Mm.dhD9uQWHsss
 rJKkAQlUj7GQkIkDwMmL1DE.3cmGfZpjly4A7XcmY4VShbVlzTq4FdrQUu0imzn9ciQTO7aEbfej
 5Z01UZwT2APGCbni9npZJ4Rv2VTqK7Ts.ilPJbScSDoAlzu0cdOfZLJJmiTa7ZW47t9IzIjA_CV1
 9smwFhopLsIv_4cfOmizoJeK7PCfom5KWWn.jMajpWOU4cghGi_vggcU5ZcLsm.rRKBU80_DiJmZ
 BIIxHnaltuD26p5m9Q6vVOPnw6ha.Oc3V7Yb2jBQba4q8AYHQKCqrS5dvUdpZI5cqyWj8pyd2aRW
 PBgN1pXE2EUi1qj1vKDL2dMp9bTMw2dB8xNR3bpN9kIiVm0X3p2agupQqejZq8q0WpVzU9wgoJXB
 u90GUHrNfEEvMijhMvlEM0hGwMbRNYyRY4_gEX_Bqz.4sSAJ9GJ5BhDO5Co.4blp.Jc7rroWFKve
 TcvBrnBlFNEQfiG37B6v5ieL2imngCsgJjmVM4Fzv5m7FnSEqUYoTk7.tHj09UEDu9JQbe_CsScS
 QLQjXT_wKpmu7ryJbhbljwvyI_mRtwVl1CATi8erdSFJ6pqbNCndkhtZVx8mx5vN3xEult5vq_eh
 B6owEa4jqF2wrJKgmYF7ZFn5xEb0JF09H3F470jR1gsbgylOTYbXWk.dPpOg5l6cfcbFcS5vCVW5
 q7TFRGofokgu__Q5sXFfQ3U02k4zmQthd1I.RoutFAPw4H_KbwHbyBtwyxGX9821KJDRqv9vTPPY
 c3wV052_bw1wJvzM84y3yFbqgEs4qaNgFD8Bqi2SVFSqEzjAvZxUkEolD8XdQdzMfn2Na0uWrCBF
 QXYHHXkTPP8M_O1mVlh40MNZQvaUlZLFH59dc6bBCSzqT19e2mj3B6gJrN3NxQEKGtTuBuYcvRaC
 1HvCihNOxs27e.oh9hkNZepwFquj55W.dW.96V.IOqqg28h4ufn1PTOIzTbTKwaZqOG1oKUMTcFp
 IUMwvInZGmDwMqZ4PKeSFY.R9024lmPNYgWpr_Vk-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 1f3ccf57-9f89-47c9-8c64-309124657b1a
Received: from sonic.gate.mail.ne1.yahoo.com by sonic302.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:54:27 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 391c3a7a91f9a24e35ff49a1f6f28fa2;
          Fri, 11 Dec 2026 00:54:22 +0000 (UTC)
Message-ID: <032983ab-e9aa-4c43-9032-75449e19bea2@yahoo.com>
Date: Fri, 11 Dec 2026 01:54:20 +0100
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
Subject: [PATCH net-next v22 05/15] net: dsa: realtek: rtl8365mb: set RGMII
 mode for family D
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

