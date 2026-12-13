Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.187.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177549;
	b=3cFHDa1xkamjx3XgLGd/3eyNQWGzF6+Ebrnfa4NaThStNcEeZ/WjrF03nFJU278bMFTY
	 lMVtXBN/+d2K40wDbM3Sbd5acdeW1q0yjljDv1h0Km7RJHRtnjY4sibeL1FrlQejy/svp
	 xLOUQN00m062V1EA6vtAD+q0a2qjLwbeRtZiwakbl1WujsyvI4X/NnHvhzAm/qJUnLqvx
	 XNOAHwxDzSAPZNfCS6NimkD+4/ilExn39ZWi+H5//QMsIjgPggsCufg9ChqzBH6lj4BbN
	 t8y86O8GNsxDMxiTjsn4JBoLakiMDh5zgxzmIEeIfovDX7sqNoJ6M7oKjwujxAMEniA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177549;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=SbSqDDnF0A3jUpP8KUk+OThNCR11eIsHC7LsUb1mx60=;
	b=4CedtAe8PK5PxOED8AAnHX8Jq5q1cjw7zyDWtTu3sud72NCng2of0OQSYvHTMlkA+sFQ
	 VVzn3apv6w8LG2LJp7OVjIevdYuJc9/iLYmvgFjcNwUeq48kIGOaGPPNMfXproA9sGc3R
	 SPGUzLXkLu6f7YGlJNJfjOODAXXGXSSoYtPGPu8dKX4KkhvZYjfE9oMG5k1iDQniqTSnu
	 ZrxYmdCsoLD33MZjyI/SR8VG81PeYRERIsZCzEm9RpCx0K6t3sH1NNMoNog61frcm/Dl+
	 ktDvlme3lrhqQrqqC7nAEqqVKC6hHZJtqGfqitHZ95VXF9IU/7DAXAKJG72x0ulQ8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=k9Wqzeev;
	arc=none smtp.remote-ip=66.163.187.146
Received: from sonic316-20.consmr.mail.ne1.yahoo.com (sonic316-20.consmr.mail.ne1.yahoo.com [66.163.187.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CA5606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=k9Wqzeev
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177547; bh=SbSqDDnF0A3jUpP8KUk+OThNCR11eIsHC7LsUb1mx60=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=k9Wqzeevkd8lLNXp0RCnhNZVcQwUAABLvITNujnArNLAMSsGv1zpOy1PAw32GFXxRcjW7GmSJy3
 r/po8+UQvMRtD4uocMJdOMIScWGP/vqvYnyahHL+nrucoiu99OSf1rxyZKADynND4mEcmHLP/osby
 oLR5kF6ksa64vOoFBxLfb/IafP8CpvwEl0euOIlErIVI1o2F+TlCZ3PdQhR+N60lw0ODiHWuD9jcf
 XOS/Ry0a1xvyJL5IRBCrD6TpElLAZjyaEJWbaio4yLesf3uDQm1b90ZomUMAzqJAEvRe4RTHDfqlx
 TrGtQR6T2413txLs9Qd+ShhjDqw9bcvfwKKg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177547; bh=YpqfyujuRpg0GvHQgbm4j/WZ3SPnQEq3leHR9aQC17M=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=sYzVANqX67QK4pUO+RpRTonRagH
 wwCugc3/4ywDw6AAJBnv5XFhggJgvJ788Q2vAlECuzgbXCSVFubN7xDtQZFDVZDSPg5Az/AMKHjHL
 ZSY25tuAzuEsz7t8ormIzRKSnnvDk+Vb6NgMHfc5UCyviT2gGgbT2168d4vtCPTKk0DeWHFnPbFy8
 RJjDeBx01WT1zg9jmkg3zyb2gJ48pQWGkiYFuMeQ+Ym4AvfsoUWRg84UApqJWzBLLuSpVeNY/nkAB
 5U3p2rXI5lJ0q7dn2Xwve14qDWuRgNdAz7fyMMbIbaQdtpgVoN0wGW6wwGWrZDtvORpYpwQlNieB0
 IXWIEOA==
X-YMail-OSG: aObXDz4VM1kD5SyNSXH9xvnsUrZRadkgsziQGLbIpDVejG8gIOBPDr0MbhKq3pC
 QYQ0dj0G7MZQvMK5aypZu4jgPTr7LHSgoFnriEybj0465dTxcWUSjdLcj8PnQkIzW5Tokp3PGbDN
 O3gGtXVXIFQ5UkgcSOyGbWms3zF0u7G3WUMws1vg1sYFaYgx5dHCUeV4ZUiSX12_0hn9Yo6.H2Je
 .e8RHqxW6273kz0KsXnxRw4pNV4p6Bvo69jqaO9z.On2paLCNZd59GbHpwwUvhlE5qU7KoGyjg9w
 WAdGvMlyeCKv6Hdp5hbkK7NZkIlxUwG2WzfYK0c2XuHgpgjvbtOEl6iWEtoyAkDzovMTWq7J2ybI
 5Sbbq8XY57SXS2ue92WznIg3SPs.MwpF9PgukEuA5eOGVWevZZT2A.CGZaVYaCjEpGp4Qa7ysr1Y
 uLzUz10GfIXQA8QUAKSkArka3IoIr4PTQhMqXUIiQNwQ0EUzm1E4SysiOALvD3saucKLGSNEw1SI
 Fxg7gN2DcZjIZsjNYACInrgGBwV7FCLltvLg5dnjpucuMNirh49sCD4Cf9HuB9tMANAGQ0HvCGar
 FL0sj7mmBa5hCQGpNkMSQ2ZiWD0bxWmBrX9jx_OEHOsAGaylBlra1y7C56VNnZjQDZvZmMKzmguC
 n4XeO4zIiX.HuT93FV77pHR8JpZpDERt2D._.JrCbdJUJ2RJs8MQVNzWCV5EOHWz47bnMfQDp3Qp
 vk7WDeyMEQ5mGCmcsqn8gG5ol0FJKwB4kdoSFMkQ5yOEmd.pmK1wyFIBbRzAK6oVx7rczWlq5q3f
 H.8xeSZemzLEQXGaN7pAQoTbePdzo4Wjjcg6VehCfgaE5JdYhT9DGTm0v31fnopjFS00QnoxTQDN
 OM5lC.oz861B97e7E3wyow40kO3ERN9rBixIIvCjVXbL.iNJUQh_ioNxmwX3Tf1yTHHQkUGyNNbT
 svqift96Wz7nthkmNpYDbkRsBqYTBc._k1rNsAqCnLkTj_vneKf4wOB6j5hh0PYAMbstwzBg7QNz
 NP4H8tOTVX12C4jUcMCwuzwBY_yiGH9lcj_mPSI9fi3SfEcu5rP99SL4YLyAzDMBCEqXkgIPWUFN
 F8Io3HBZRq3PvN2BYWyS3sgvlmIU_n6LAE1lCs0HppWyEWWWhW3aSgTvvC3q4p6L6XwcyQkNCsAX
 juU6uIBoH3O09NkGwuORvlsxDitGBVd7syxyhi7HKY7E2MYRN1.51QHpoNE1SEGiHw4pgFQgat.A
 d4q3bDNm8zR5kOGPTPg5FyEufnL.JJ4r_w8ROs628e6_Qfl8ucCludoDVXC76x20v3FYEJjvuLi_
 LSfpEX8PxVM1KyungN5JceDTzyNdH2MIsfyRo7nRUvR653QGX69Drw9Tenec_VH56Yo4i.0YOtkH
 CWwNPzSKix1Du2wWOFsitDNpyArtop7X6EIve5WnhglE0ruUbzsNdyWMv5N1PH5MtpdA.gcoiXfg
 fDLJuY6NPmFwX1wbpzsyKK5eXmd8pYpgjanZO0NjwCV0Zj07q1TSTYTOeIhX6_o9GP59w7ihg43c
 K58Hqjwk_O51KPA8V1xhUgUB4pmNDTe.HwqXOTVnCHCvvAAnFaqUIvS_eW6j3W0OjGQy4OIDZGsZ
 kKfxXy9Dm1aABeqNAEnHW5zDMK3fkXbXDfwA5dtGEws8C5ymhq12qfBD_emXH6zRCGurnHD4MM6M
 JdA5TUR2Bmkb42EImkaU5EzGH5ofdJHGFPZ7Enz8WuW6SJOgJVxKsKnk87Y8p7Y8LIStPo.aH4_h
 ornLrPgGv6PXOzcd1kEWc0vAtTJVWpZGiSYqli8LXOYfZCkDAvamWfvUwi0OHE23MclAR.9Q36QX
 5H1Q_LRwfe_Nb0Pe.7u3lVZNDCi9CN6olKj7CReLf9oYiICMC89A8LeXfThts52gP_zumo3k8aZl
 VXeo2QBTUUMPCTErKCpVtZnBGwwyzX92mtKXYYrOq4Fxx7z_Llen_2ZHc642cs7NzD.zrTJoWtDm
 3ltvQlyMb0MoVynZHPgvd3P71ZPSePdEgGpk0w2hTMt3iWX.RmqvA_3IgNvvik0x1pS2YAeY9QN0
 LlDb_vJaE2IBxDy3yOVQ4c8JLBqdrRAbvWKg6MLGNhpX6ri1qAfP3_AfjX0251O0phJQPNSDvyL8
 x19AF9MqbMATvORc71_eBg4WYeSEaDmad5QREbxVOSuBC_DlZZlYLLAf6phnWYOKOx1SxEPw50_2
 KnXI9unIMAm6zb8DOTKoCB8G4jOxWlljJ1Y7ma3PZLe7iYrdQmRJvAQAzpQnvhu6_1iX0nTg0qPD
 IM23EWOfMgTrS2kt7R_H27vnjASof_szPm_AGF5E-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 261c34a2-fa87-422b-af1b-00374e864355
Received: from sonic.gate.mail.ne1.yahoo.com by sonic316.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 15:59:07 +0000
Received: by hermes--production-ir2-7c4859dc89-zw6f7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0e81fbf3fbce7cd2834250d9f6059893;
          Sun, 13 Dec 2026 15:59:02 +0000 (UTC)
Message-ID: <912892b7-3633-4aec-a943-be22dc463827@yahoo.com>
Date: Sun, 13 Dec 2026 16:58:59 +0100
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
Subject: [PATCH net-next v24 05/15] net: dsa: realtek: rtl8365mb: set RGMII
 mode for family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
Content-Language: pl
In-Reply-To: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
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

