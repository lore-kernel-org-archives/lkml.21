Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075106;
	b=iBWoXnO7KTBgHI3kD8cQsPOQTGhF9U9znwyZr8sPlUszry0RcQBn9WC5Qj1WzQ2OhDls
	 O4Z1GdgQ69NRi5PqgT978nzlRQ3e8wrbnnB3KxHB6yo9HLqHn6i+bYp8IvjO0osD0bC1B
	 OJYg0e3mpVcX1747A7hjPRucgVdHv/L29FsULaVr/6aHfaGHUpyVY9yNsL6PT3lbNFeCF
	 OBThzFG52Wfr2Zl5mTLkC2bN1AIC4k/KctR7nNt0ZUgX6ommmCOQsGSyZfVQhcJmCueFB
	 URqqFW5uBC6SdbbABjJIZIkikgITKoFyBClP9jFXRAlamW6BHwskvLgmvjTsjnVTHdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075106;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=SbSqDDnF0A3jUpP8KUk+OThNCR11eIsHC7LsUb1mx60=;
	b=s7D5vCky7dN5iXcQeQ+UclDW8xYDOdFHyxRik/A9KtufY8ag14rkDBg45LcfB74nrMKe
	 NO9aGNr5N9U8g/+hr4/1dmvqWh9jUs3BqbnFhBdGBjRNmZKzqVki31hll8c6b/d0S9s9E
	 TiJMlUmJV3f3tmdksk4hL/Hnqex1FxOXUh48wPUibtT7sjH3E5fyfGZxRxsg+swN5V+WQ
	 OiUID9PeHC3tvMObh+YYJUBFq35bJ9hH0/grT4TRFt4RcUHmOcBdCk5CEPp0btAoshuGv
	 sd++yezoNmTyIpFf3x3rgD+oZpU1HoPhNOCtHxzwFYSWsSxbcrx7PVcZfclsDRSaxDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="PPQAwx6/";
	arc=none smtp.remote-ip=66.163.185.146
Received: from sonic305-20.consmr.mail.ne1.yahoo.com (sonic305-20.consmr.mail.ne1.yahoo.com [66.163.185.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC15606A32C
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC15606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=PPQAwx6/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075105; bh=SbSqDDnF0A3jUpP8KUk+OThNCR11eIsHC7LsUb1mx60=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=PPQAwx6/GOvP/EtHgPljcNW97wgFYyK/wHS5kZBCs23F/dn4LHSbY5a7WRpBjhbgJx6VLYOqNkL
 /7DKlReXcRMA5/vaaZKxSNy7x6W874zU25UBkFw/C7O2nDWJFRk3pdc42XW6k+lC8ELaWLw0fvNoC
 Sm3KiwAyW+fvCFNPzhZOz7GNG3NNVHVIpCKzg57BHIxLsckOzBXDx4xOz/sCMMvXQfeWfupti6y0C
 CgDIMPxdqsD+fPhv19+sRoCrLvO3W/DbyH+MQBHUP2M4/D3bd6XXXCN8ODx4JQde8qhf0oMIiYd6W
 +PFbukVYrl72QE6KAmoBGXdnEnyvtv6A416w==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075105; bh=ZQAZArUAsmpzEwTO/TY+VXqi1OccOhiS/ZQw+wOnXOq=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=AF6iEPg9HqDK9wMX9iYQzfxdWP2
 xUnwyOxgE6nrrIoGniNLRklKh0Oph9sGoiIj4+FlXis1n+5vZbdomW91pMH3A9Sxemu1uO9W4AsXR
 5OJQsCPAo84QGFtVVJADOLJ0INJV61JAHwvQlm48qLaqwCE3s2khLkOsY2XopjYO+x2GDRz+YZjuY
 LcuWZqwIn1jVlu7g2sJ0HFJ3T/E4j15A/rG7gFYk8KGqQ2BHJFOLAGjjEJm2I3sjm9ATfV2fEt8e5
 w10ae4bYh0PeFGz6a4E7gidoNAmDUxHsDmv9YPw379JEnwGiymVa2ozFjQY3BovSilvYQRkLJ+A5s
 wfU7AqA==
X-YMail-OSG: 1F3WiukVM1k66tiua84k95.UkVrHrb_CQY1Zr0yE1FKRGGYgXMniY.A_hZhO2GT
 VF2QT0L43OUYgJE_yUw8eMMX3OcHU6rxoqVfHJWUYEviqv0cU_6Cj91nH5_bxlR4Kx1Hxe96Zoh2
 KcyLaHYLSi.ve.ZjxkEcFud4VWq18D0ENC8OAyCnRnGDOoNwncw4p7P9B_Ew6IGMOlyDVoDjZZdP
 fOQhjF2cTs0CmUc_r__fQxjYWhW.2Pf5YH48Z5ty4.NnASSpJREd9y6GfhOWSMCnLoaeU1WvAJGr
 NFD1vnHKL44o0kbhMHZqXK2NwGTnAQF9UVNvib2KgBUb.uN7yuoPsbrfntdpWOWGqORlEY.WE6vM
 HFHd3NaW3kRthe_uMIEGwpwF6vn8HkUfi0LPiN4.g3d4aknIUTAIJz9CPfi6FEtD_prbWO31tQ0r
 S_tadHDI0OYWFO9dsta5DU.8uXLNiOZNdPH2A1aEzgZ4SfbT0xOGReuv9QRFV2l51mljBmlBjRkK
 MSRNKk.cozye4b3AFTj5w9bEIr1xjr.dl4pympFSbHuJsJwY9KZmlj.FDooTHc63SvxnJcsYPYmK
 k6CzsqIxx.xCaNoWdw6ReoTknm.YRTH7Jnr8BwlzjI0xX2R60Jb9MgIok1ADPGj1P.bwfgXM.WDa
 .h334ku3RtW4wBaHjHC_8Q6KGG7ZwDPbhaEntp55t7GkhlgAQuNYxXhfZfMs_4xZY4w9Xy.DnJ_w
 eWBPdDi.3fH2XohfOTlJvpSMlx177RJ4BrNpw5eTcU2t.efZngCOLdFtiwwpPGFNUNT_snsQFgC2
 yF308m.mBqt2VGBIgt0lbbg6FzDrY7HIpErZPF0pO5apZnWfoKs3vhSK9OIUEEpd6wxW3LqBBhSn
 JPvGQPyKIMEnrSGpUsocEEvOrmitzCnuBEZ3heiTZhm.TH3.NPmQC1gwVNfOBlDrddAl3yD14ejs
 9.Dd_IAb2EdjpHUMIXhmCHRpV0XSpwJHwDcfZ0evEoeQ.QrXUxjjEPfrUjlopZyF7VyW_jBgkRK8
 MGKh0VOtMRZzbNSM.taFEloaATA1bME7.4CcNAHnLapJdYx8AcAEM.lsZgATF52gK4KmHuKAKkhL
 R0Ib5XFcz0GyzyY0jANvVwaNhjQyfLhetGIzFeCndlRSET6TJC_Jh01LXubKitpKm7K3M2R0PeTv
 Li1TzaSnZpnfqUMyaBgVdfOJBweyZOU.2aXNhxOcsz1n1goJwa7EXkIKWiQdPd.ixdzFZiUZKs6H
 ltmnWHJWlbbaKn2SL_8IC4UmAJ4cY.gyZvzGzxjUYT8p5xTqYEX_ZkkF5DWR0CeZNfg05x8qvyMf
 BeRi3z.NpdvB4kfY3ygI2N5i9uijcKZP7x2_VmGcEwDz_IXQuC6NVD.5qNwbmmXXcIFo8Jav_ypO
 FI8ldutobKJNInkXLxpi_ayen9ZiQGcFXjAu_0HXXHd2ODdoxzoxORPami3TOgq.0nclP9uLo9Bi
 I4d64MIODWqzaoX75li9Z17xcJRZlNqFjwxSrILCINwssAOFXajbj4PyV9jcNcqH778J_61Bp3F.
 gtkIOG7MhSspBCp1ucQnw5P_.h8f.B7C7fdfdHS.O_bIqjQF99LnW3V2SVWDj9vp2tb_YdVB4n6g
 m6tmyu6N90cEE6WiM7SEzYtNxuz0GL7nyHhGH_7ZyJpSPGXu4RHOpKhmToP8HQEjfk0toCLCpiB7
 kxga7R41dsqgWiarrmJoK2gbuMpHwZcILohQzKs8DvpO5vC42CAGpvxucgeXaxcStFYh1S583q8s
 pUGHY_15Yd0ydCwR.ISLPZrFf1GXGzRQ_F2h2qkI1ScyizFhpSi70KclIGB7QHI3EwxVbHj0..jf
 .FekYIOKVlTvJQTDWXLW.ZuUgSTWwgwR3NjNzqbG4_yL4S0AmVi2T90KIqPLfEW7QQW2BNRb65LA
 o5JgD9hKUct1gjg5hUN0MkoHWJmGBSaVlUNofIAX8t1XsixNyaNju01xRlV3m5e3Pr.OG19URUiy
 xmIbMoAk31mjqKLUKw3wnDJJ1Ll.9ufzWarcAGrvUgNB04mlzBnnMu7GXfdOw1TCuMUY4kAiKvBW
 U8aTaabvXM6cXnBQCbI7N2zZh4UEVjskY0pIJUReF2kW67LlE.H_Z.gPiElK28EBMIFMwkCtjJ.u
 mjYSAS8jdqRwNWU1.qe9sMv3qFDrNVF7q24vOe5Qp9vN0aPmygd6W9fdfsO0E4jbr_yRidIUd1cd
 CmUqMidUU323sYSPUzMBDBvNIOozyIDi8ChwDgR6uydDHrKICRMEUw5HnFeNLqgR7i2eV5_k6fh4
 NprgsTSNfl2ZPXjPQ9EAt95Qg9yD8jWP3YGJ0TTbuTQ--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 216a3bfd-36dc-42c4-902b-d65025877e1b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:31:45 +0000
Received: by hermes--production-ir2-7c4859dc89-4b5bc (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8048acf8ba33f38c744cc1a0bee4760c;
          Sat, 12 Dec 2026 11:31:41 +0000 (UTC)
Message-ID: <95499b14-1bb2-4c1f-a441-06a0db591b54@yahoo.com>
Date: Sat, 12 Dec 2026 12:31:39 +0100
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
Subject: [PATCH net-next v23 05/15] net: dsa: realtek: rtl8365mb: set RGMII
 mode for family D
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

