Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069376;
	b=v+ko3Eiz/Y3N4hNCaG2OxNJU9Jzmrb4GNU1QUFCLLzsuyuoAmUSNPETiqdqs+72cddmc
	 96SRgAWAxSu/NnJ5qB47Vmw6wI8lR2S7rI9Zp/VYhaiQCFgvb1lMIGuFPZzT7+Io0VQmR
	 Kovg+T+NNAhxiV3z5VGMKBmsY4BJm98wRFNzD8ex7DVdsFsJlCgX5xRLbIvawejpo4DMF
	 oRkSSp49H+VInST2vIgYJVV3/nx9/5gF9+Lvn5/mHcVKfzBrB/o5mUEvuaiTSWQMtaKm6
	 X+3hnPd/bLSg6q7i4bSIUzJDjmC2sAfOwzGhERZRLT1BjNX5b0lYVVEXrA65d/ZeBQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069376;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=MVoM2bF8lUOmTgIFgx+kpwdJPzhhjYUO0w9bnk3TAhU=;
	b=T0kVvL1OTlIgIedQvMVc6VkZ7l3GrbvOvAk4rJzuORtADi4OGsN3ixViROLD/LW1pP0k
	 2wjMPpDiXwHreb69Acq2doqSAkFYQnt0NqAEv/vLMFXGTrrSH/bRgv+qNWDeb6V4FgegU
	 oNhONz7Km5xjxwPX4W6hUkSx/6ut7LMdxxA5p/KRXj8Cg+Dc/5nh09j9BZe3DTFQVos7X
	 hNdnyL0X5lxB5LzrQrmesOqxfS1/cx5um0AyNs4ka9CKFBOfDte85PhFja/5ctOj9eRQv
	 yipv5gEY3r2lSlmVQ9X84324YwFp1ZUAOh9zSUPT14VOMy/k+qwi44R+8J1bgPXfwsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="dBov+X6/";
	arc=none smtp.remote-ip=66.163.187.32
Received: from sonic308-9.consmr.mail.ne1.yahoo.com (sonic308-9.consmr.mail.ne1.yahoo.com [66.163.187.32])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C84606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C84606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=dBov+X6/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069375; bh=MVoM2bF8lUOmTgIFgx+kpwdJPzhhjYUO0w9bnk3TAhU=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=dBov+X6/aFcnjhaPLIq7G1UOBgJjarYb3hR40QQuLs+z7H5WzoBEV6r8fQQOKCBU4nc8R2AoZptN3vwrWkZwgJSBWs8Gg3f/F/tMyo/rs+CeqTiw5CrZWM5ZZdiYJu21hSMJfrXPZFs3SIc9oEiJg2nH1h59waib14+v6G8woDyReMefdxsoeikKDaCyn2cTzeJj72YsJN1BRLWF5gTZK5sSsiwwMb6taCNru5tZGvTGsN6Zr0qO46/4KLEaJ71qvfkNY2i5FfK8N3OrFLv9KFD9BKXiOzl90frLtQ4C3rGkyiBEs0Reglpt3QDO7KNWFVvQDEmsTCEtsPPzqlmIhg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069375; bh=fRDzko2O4ehcoBo9F77M+QYoMFZMjAAIYCTmsz68CZg=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=RIfgpTnNB1I1e/6WnUiP1QTEuhkxX/3KopZyzjGm5srgs60vaLP+tQiVGlHjnWT95aUf27voI0XM5svS/1BDvlCQC/A7Jl4YlAF7hUMtzx361YdNHBgRTTnIaNhieeBThottnlERmVPT3MFc+QBdxBITb0P1ibMd55VKCp/jR17svdXg5mfqI7UjybqcOlXSqmW6/JBVZkqRnNp9VkajuLxwk8foCn4icZJ2x5ONS5Wdu+6wwd5iSC+lfoj2KvtSA117zTkIRGMbogzLcD4jrLECLnZSC+zPVwuLaRJyaB6J1eaNexIjvcn/arE7K4dGsYYCDhvFCAitbWAL+0PoBQ==
X-YMail-OSG: bRHG2T8VM1m6iIgJN.2fpi1dilwpZUw.CTy3hVrimqo92Lunx7OwkuCPHqWByb.
 HqoAIPtpc6gjQHWURn.HR6OEsvPk3UseL7u6_w4GeZZXE5xgnFX_UKddiKTzE2yB32CJOoXbVqOQ
 yPioYw311pjNGwhEY.bTx3CaAjrncefxvp1ngJbKVkSgDy9XIB4B4_rNlmwTgWEwy0SSYF5wV3by
 rwUkxjHT7F8krdfWOb4_XjXWHsc0ZKtopyPSiOJF_RUd7cZCtKYSA4TQiMekSgTqEQN5GNi0D3.w
 1Vo2wDvPwTF8W2GGdDRvGrKb0z0a9yp_EI6p9Al4nlIbgLaVA75FLid0n.13LhP0eEXrQNNLs8T6
 jX3MCQF718PueMRMwKG472y2HIGoWg8fDkkP_ng68c6.BdUNUHMIx9OGMuBc3NaPkloviUQivyKx
 yoJxUX3On60EmOjTJodGmXLd2VlM3UNaKKXxrc9MBYF4ObLWx66cSkFAdfAZwTM7YkrczrgEUJBt
 OMPsV70Ol9OZxqg1PJndLHJjufzvbAXBChYuwpXI0xtVsqOWDtTWcfuxBERH3RAbtkIJIFqgwAtB
 zbZ_8k2k6bjcZfzK3K2pNT_omQ8.H_sVaWkaDOnac404zc032UzNMgoe85LsrSilzOwoIny6DwAU
 kGkf35xmHd9NfeMKXpQiJ_7XUQD7au4tB3HrfRz4wHtVIIh5IEugtRX0HPd.3COrKEd9woHAa7Qs
 YY5CwThmYTdDn69qGEdv.MSH4ceXTNJ2eQMq5lMGeWDsVry6X1BIGmrtObqIsaJaS6vnTJV570Qd
 ewGg_8cQyc3whCrchXhHymEylarlcXoEunT9J2WedWsSRXS.8pOy_kSqLegyn60IxHIPO9oLYa2a
 rIObX_njo3MNzdyyVCEnCRdKDMTyY6Reyt7a6ALqMEtP6wMkUjBu4hPpH358eP1TTgZVFAWBn5b5
 ZPsbWK1cnBVZ90f2C5YC7MnNbQCU12ctpgaiaQfFLvkD5l_11mQOS5ViQiK4ZvgZNyjRLnt06.o2
 kiCg9Abg0itu0j2K1kzDHT5hW3g87jmkyWXRg_u6kNyjfXgYWJA1GjligDZMsWhoAT55M85RFUDF
 1ybKvAxfAStqEVKi0rU7qCayFlHvIehWsFY5EAnRva3Rsuu33eX8gkPqohqR8qa1Yg9YCKD4uWMa
 SP2.fXiaL1t0I0FZRGH1PXeeUn4z2zVVLPCBDOPmcGExzvinxv5_X7zE03Ma8rp74fuDtdzp9Sur
 I_G1tdY.Zxz4GwOWaCj3cNWL61ixJpFjtejumu5cO3sv_wLyuNSsG0XaqlG.STXo7i1TXC8PF8Ek
 kLI1lcPONQsY.tt3GL0cyFwzh0Q1uO1cExSb_PRZP5CAogn0dRjpnVhUxpfm99JZE3HeWpOFezxj
 x_ee_hIRFdlVe6SLlRXicKj75z6e.Pl_oj6jAB9wgPHEWKh2RW3wEK8T2rxcp6HRFeewdCglh70W
 1uh9Q8U5rN4T380pTfUgaO09.OZqbVRu.kokfdpv2q3IcImFWLpRb7uQQAnb6OYPyQ_7cdCduS7y
 AXv.b.pv56z0vBrkZziztHuPWWSIaaSVns85Mb4uMjuJJtG14qR4Te1BbkW8naWIoQgvMT4JwnO9
 n7KNQLQTPGjLXXmczKN9kCId.Iukzf6qII7sC47Lf0vd3EFzcOs7gZYRJ6mrIC88J70QsHCa5Ppc
 oR3CYObmOUH4BYN_0.t5y8CU9B9Jok8ko0xGVpVAVMhgZxXiEepmOdAg4FkbR1JX.DprGAH6KCcM
 RQR45eOS75fI7fzlO.rj58kCNMC_PD5NAuF0DMXUu.9Pbpdvxr7tfjqfn6Dy0wf458Bv6GgN2XH9
 7JxaTLm_NNIj322l5OKyPDxEMVGEaLL34B26sZSTRM0EAIroApSXJM_BHkHgK.afCiy2ufEDDHmh
 uHiZnIeLEmQ4vnx3FUHGKoJHhKcZlAKvH6_WjTyTEzJAOymO9_9btax4hJbFarfCJ0iTJk119JQc
 LqhumNNKjkPrxToIv2949E0Yp.grOc0Je4da8PKE5NIApeq0rqwBq7eDYjYkVSmki4u8H.8xw6.Z
 PnuGtZbko2ZgrMl3vGtwdwwj8u.UnaWvQ5ZiBK8lMfUeuPiUtN8lSCGDyYs2U5CmvN_jZXKqEytd
 dXeApHDsod2uWwCqQ3H0wl7m0AW6faLH2pcXJ8_nxtANT1lhRrl7hLn3d2RGLV4fUJT4zhYVhTpr
 p7K0pMAiaU2yM1dpT.exNoD9Lkv0Cml35Q6GnKN22OkiLubua8CYIzXv8eYOCn8t9e3bp1RdLKzp
 pfOO9iEiD_LLAFOklIVK0Kslxs.VCvVCm3ht6ENP2.AWWaww-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 1352e7a1-c01a-417c-991b-8ae3b527b988
Received: from sonic.gate.mail.ne1.yahoo.com by sonic308.consmr.mail.ne1.yahoo.com with HTTP; Mon, 30 Nov 2026 20:09:35 +0000
Received: by hermes--production-ir2-7c4859dc89-nqpvs (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID c046bd705416f63e2328d0b455f1f25e;
          Mon, 30 Nov 2026 20:09:33 +0000 (UTC)
Message-ID: <b000f790-ef55-4bdf-9d8c-71b16f7f22fb@yahoo.com>
Date: Mon, 30 Nov 2026 21:09:29 +0100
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
Subject: [PATCH net-next v17 05/15] net: dsa: realtek: rtl8365mb: set RGMII
 mode for family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
Content-Language: pl
In-Reply-To: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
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

