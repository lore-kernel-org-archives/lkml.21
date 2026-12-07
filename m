Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676050;
	b=0Kjvjvjc6VMw1IJWmGE3VySS4d2AHEFatBMIP+xi1bWzr1SQ1wmcrfCt/6v2p4CFm0QN
	 cDP/z4yB9dDJRiQIHA/784Idn3nP+gFpQhDafB2sD2H0ReOL97OZHPWkN5Hcv4A/VfHev
	 d2GSBQGwAx0fSu+e4kI2rR9YxCv1z1uEyyaddsXoKCeUK7+1N+jQWOOzSPAvbMoIzryLZ
	 TZWqR4uiLfrvjvRIlL7avSKkqCxRwAr1X07s/2z2RDWTU5lwgxpkY3P0TjRxKT54LIYiL
	 jqYinEnCOX8GicjQzfWL6Lq8RWZIFnbbt3GnkigCa0PU9nAIz2bXXWd4m5hoTAqN07w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676050;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
	b=MziqLNSgjL8Q0AUhzkTZtX71iCiNctG2iTuc2Yz7uOaqq4wQerPKHMXlZ566XLUe3Isk
	 E8Pe2tXYX9sbXBN+K2smrqWPfSp7j5J8t4RGmyVX3ACBZ1kFvt+AxqNBOEo1vVnM/VbOP
	 KF8P4vHfowgOb9nqEylMKxf3N4DeBh0BJAS27WVxEhfJdUiCWD8wgaQvnAi465YGAfUN3
	 gfNvEeo1xJqNTYlZevLDFTxlA6XmNiAgXOt9gyX+P14NS8iNBguwPxoYiMWiglM55+x+x
	 /FE1JAS5ubOGo3IkuxMJx1KcfmDrO1WRkc4xUUUXTCUxSKnRNts+ZsJM72OYOEZM5zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=I22DRJLL;
	arc=none smtp.remote-ip=66.163.184.147
Received: from sonic309-21.consmr.mail.ne1.yahoo.com (sonic309-21.consmr.mail.ne1.yahoo.com [66.163.184.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D966E606A69B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D966E606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=I22DRJLL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676045; bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=I22DRJLL4NNcCfVCuDLjIUUO9o2uiKNZswkNsiI5BW4IQOcKwzQqnvfK1yz4T//2ursIlGcyt9q
 /CJYPCxVGf2AmFQe8yXLdtXe2UWAUcgYCO/zM3UfouHZP4BBUTbHMSGgtlVNoH4EOrTzmSTw1yYtK
 xxxToCOnhV/QmgOXRvRneNkz/rPQLdTNU+vqTGoZxwT9p52AC1PD5v2o34pEJTTa+wn5j9fD15QeT
 my3dRiLP/ml8Cwu4XFfBYAFqa2hmFUfz3T5GmujsqL6CFpJFimR+qcBwYMaUYnUdFkVKwWzTZZcOj
 6uIUFPEasMjigQqgotrEtqOj/QWXWNthRhrg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676045; bh=vHBZCl6f+CB8bpc4w4mF2EaNU5BDGM4a2ItDXlLeks9=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=E+onFhkPTYy5Q1OF3pPbCbqe45Q
 m7hNIQjL2szO9qeBvCYjifQqYuq6hs9Bva9Ym7F0ByhQhY4JMirCIWIudJxg5FhZMs9guORTKCGp7
 30QQz/VSCMIqQUUPAAUKha4x0z3oulJjoBqG3bINVAtnOJCHuhPHlesVbvp1llQ+ue3QGpC/OWn1U
 hvty0T+SH/40ZJwQbhDPgvg0ODVQzNkjraIu5Ea3QbaMDLjvzFBHhRwTarCaM0vFARshPcwNvlO9t
 5fm1Xzq+rIL16qy/+okP9a1TiT3rkDFc0d5lgNZScU/yIzXtNRVwQPYeFHcpz0N+sFOLDlU+QHJ4a
 Rd1em1g==
X-YMail-OSG: IvMc.F0VM1kkgSp81eqFrpjgnCSjAl5O7RSxMKM7l8Zsa3VD1Dvkl6iK0f3Eg8r
 NXBcpbPX2XbqrdC5bRzU5UX94PCQHBhgjeBfdJF5Fcjlp_7XgGQNvAxuuTBYGfLU3IPt3i4rUECX
 suapjjOdoBOR3TZfb7snad21kAtIJP1UVztoIKZQOgRukJnlMPWGHwDZRboCIrkgVXC6gB6obp1B
 iiBBm1MW5JGXEdcJq6Du6XUfMA9KYRsOs2N2NBZ_cnaY5EUAaX7IQJMZW0d0XqINjf5i3AwU3Irl
 0kenmjkA2K5uUEp5E6LG09Bpc9PXBzIUiPLeEZ5bjWHeSAwCAp8cRv_O7E63ITuXTHXlicrSqNEz
 Mh7rNApF9bP00D1hfzB97e9PwhVtyiCspObS4YYrOc4atasArBMbK9NKNwos3PkPEfbpbX0.BIjo
 voPlD_9c6Cnc2RVk2Ms2_MxfsPJbFuLYeJWZmtfB7FepV4w2y3cQ9OascoKK1QFuNBotiUMmwBIR
 PFEDT15QyvD17a2yRLD3Dwqq472_qkhTK5.4NcBU0ruynInxmNyWZE0NTqJGrzqYSh8pzMK1LDiP
 AdsN20k0UAB6i.z4o6y.MSBmxfSdOk6b4mcNOT8HMmTTrdrsKhjma9tOq7.Sx.FL8Gbnb0NITsw.
 xHrILb1Ft8Hr_rm3TDvdEZv770UDbQ.Wa12dp6yT2qmSLNJwzGKy5XrJkniX3YMn9vqfGTarjuAD
 tExIvl.AR89sN7Ax8d1UmFZrBiJuTV9S5Ht39JitG2TbpesnhGzxW_HFuJXtsRDgb9tJzaccaQ1o
 FnJxli.FFd_59iz9vJr9144LwdVFLtxx82WsYHf9GrPDG85Zz0XHq9GEqs._t6dIE7kvKqZpVJd6
 p2rO_gV7_g7cAghif8dvlurW3.B94wmUfpKPxOFI2vag.8BXR6jAyOzCGZD59Fa8za6sIfH0J._B
 U.71Zby_9nZism3hqBmeQDE8oZ5E9NrnjYfRjW8u0pKQr_zUJRBKV9gvnUxauobfvpVNSRuwifmT
 f3uuQewwaMYbovKXF2I9tBfzqjkrCl6K47nQSUqe0U0VV6VjuMMHMzBSMZbYjEtT806dgLpjfq8r
 pfM4BPoLw2t29NQnIAZ8fOaspwjwD45TQIXfRkCS8XByELjLfo13RTtfyXhcE4SVbjxe1FH7JijE
 hW16DgSUMF782e_vFHbZLsiR5Nz2hYTzuf2XH6KlxRzzbChAxS20mgETC8CBeGgys4ZCJZo.QwyN
 kikW4lR.0.1mzjWttJQDy9KpoG6nl_9z1iBgwGdkDueFrxI7iOBRNWkCisax0niGY1kKD_u9qZRQ
 N6r10OzO.23oyGQOb7izXXcOTogIb21Vo7x6tDfQlSAoG8ay0_XoKa5Y8dI.kI__TA8cZRXfG5qU
 _rpy9cTIK3w4F1d0qMwb.SZXGLXNLAbsJ2e8nXbvGsKTSjgH0OnBHS6kE6OZ_G0AC_5yF4kISCV6
 3UGjPqLu99bA.zLAYD58f5h4u27H1ooPq94ltNYuyQrJkr8PPDZqihKM1IZI3DPQMwU_e5I8sHP9
 wd9nv6jwu8Zy3u3.rJ4LP3ur2_AvFCFLpREDa8t9oNw3pBTd4_rgSvx7nWBQIZrWmBPxH0.ghiUo
 bilb.xB_ffQDx63EI6syILIb7Vo0TJX7mWyPPSeRlQd5zAFCpQO8wiRMx_Z5qzwL6BZMVX8TD2_N
 TWbxbpgp0JUBb6CcbsefyFdA7mx5FuTxl_IahmcekFLdqVpbK.aV3hy1_bW4nZjW.fyfuQDpJvsT
 lUz7Q1hTcAMRB1xgA9051SqmWHE_NZz2TskE5LEgAu7y9SJ.2qMURKtApakbrDtHBgMy.yl8pcfR
 OlPEL1H82tUWoUVa4VkTkh5gTy5a3b3.OT3Jpj3YCn1dg1jA5nDJsqbCX0NLCDzmomKAMMozlC.C
 vO5pcDlj7iLnDGXSrhaCD6gX8HKfvx3MTt_pZ6RaKNefjK_NdIeYz2zKisxV9SvUQYOC3Mr8M4Fc
 QGBuAXPRGyVkz1Ti33BcifA6ZdWsXKFD80R8iLLPjotza69U1LABnGLykGdMJBNfXRXCajF7Nf6G
 eZxzgImhmRsbJmxQYwWaFASHi45yOjyBU6rc4VgfX5L75TfEViuHkWD43.SIjL__yRyVvFwmSrH8
 7rhROYGErpbtvMF098yDNtkELg0OvDg2mDXbcGI9.lMT00iVcpMrpt5e7zlrbYnJ8NP038QoubsF
 P7DQe3oslHkrvtlSbA5KZFp2ov0YXGKsmbttZ693KqeBaH6jhE.rwgqOMpjylE5TVi.KGhX2eF1w
 _z3Z_rke0RtT9qiwmilgIof9WCI.BwsrPFHioU4wBYw--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: e6582be5-abc0-491b-ae40-d4cb0e2e4dab
Received: from sonic.gate.mail.ne1.yahoo.com by sonic309.consmr.mail.ne1.yahoo.com with HTTP; Mon, 7 Dec 2026 20:40:45 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 981d814b82be0866704966a5cd1dda52;
          Mon, 07 Dec 2026 20:40:39 +0000 (UTC)
Message-ID: <d0ff418d-ad62-4b54-8557-ba8aff3091bb@yahoo.com>
Date: Mon, 7 Dec 2026 21:40:35 +0100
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
Subject: [PATCH net-next v21 04/15] net: dsa: realtek: rtl8365mb: set speed
 for family D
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

On family C hardware, forcing a 2.5 Gbps link speed requires relying
strictly on the HSGMII SerDes configuration block, while forcing a dummy
1 Gbps value inside the standard digital interface register. Family D
introduces a dedicated hardware link speed value (5) for 2500M. The speed
bitfield width has been expanded to 3 bits, splitting the most significant
bit into a new separate register field (FORCE_SPEED2), which maps directly
to a distinct per-port digital interface force layout.

On family D the forced-mode configuration (link, duplex, pause, speed)
is written to a per-port register at 0x12c0 + port instead of the
per-extint register. The bit positions of TXPAUSE, RXPAUSE, LINK, DUPLEX
and the low two speed bits are the same as on family C; the upper speed
bits go to bits 13:12 (FORCE_SPEED2), so FORCE_EN (bit 12 on family C)
is not set. A second per-port register at 0x12c8 + port enables the
forced mode: the vendor RTL8367D API writes 0xFFFF there when the MAC
is forced and 0 otherwise. This driver always forces the MAC, as on
family C, so it writes 0xFFFF on every call, including link down.

Add the family D implementation as rtl8365mb_d_ext_config_forcemode().
The shared code reaches it through the ext_config_forcemode pointer in
struct rtl8365mb_family_info, so it needs no is_d() check.

Nothing points to it until the family D info is added together with the
chip table entry in the last patch. Until then it is not static and is
declared in rtl8365mb.h, so that the build does not warn about an unused
function.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8365mb.h      |   4 +
 drivers/net/dsa/realtek/rtl8365mb_main.c | 108 +++++++++++++++++++++++
 2 files changed, 112 insertions(+)

diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index 390ff0a..a9bf4f2 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -23,6 +23,10 @@ struct rtl8365mb_family_info {
 const struct rtl8365mb_family_info *
 rtl8365mb_get_family_info(struct realtek_priv *priv);
 
+int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+				     bool link, int speed, int duplex,
+				     bool tx_pause, bool rx_pause);
+
 static inline bool rtl8365mb_is_d(struct realtek_priv *priv)
 {
 	return rtl8365mb_get_family_info(priv)->family == RTL8365MB_FAMILY_D;
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index d124702..5c2e470 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -346,6 +346,8 @@
 #define RTL8365MB_PORT_SPEED_10M	0
 #define RTL8365MB_PORT_SPEED_100M	1
 #define RTL8365MB_PORT_SPEED_1000M	2
+#define RTL8365MB_D_PORT_SPEED_2500M	5
+#define RTL8365MB_D_PORT_SPEED_MSB_MASK	BIT(2)
 
 /* External interface force configuration registers 0~2 */
 #define RTL8365MB_C_DIGITAL_INTERFACE_FORCE_REG0		0x1310 /* EXT0 */
@@ -364,6 +366,26 @@
 #define   RTL8365MB_DIGITAL_INTERFACE_FORCE_DUPLEX_MASK		BIT(2)
 #define   RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK		GENMASK(1, 0)
 
+/* bits[13:12]; bit 13 reserved, no defined speed value uses it yet */
+#define   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_SPEED2_MASK	GENMASK(13, 12)
+
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_BASE		0x12c0
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG(_port) \
+		(RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_BASE + (_port))
+
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_BASE		0x12c8
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_EN(_port) \
+		(RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_BASE + (_port))
+
+/* Per-port force-mode enable. The vendor RTL8367D API
+ * (dal_rtl8367d_port_macForceLink_set()) treats it as an on/off switch for
+ * the whole forced configuration: all bits set when the MAC is forced, zero
+ * when it is not. The meaning of the individual bits is not documented.
+ * This driver always forces the MAC, as on family C, so all bits are set
+ * on every call, including link down.
+ */
+#define RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_ALL_MASK	GENMASK(15, 0)
+
 /* CPU port mask register - controls which ports are treated as CPU ports */
 #define RTL8365MB_CPU_PORT_MASK_REG	0x1219
 #define   RTL8365MB_CPU_PORT_MASK_MASK	RTL8365MB_PORT_MASK
@@ -1729,6 +1751,92 @@ static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
 	return 0;
 }
 
+int rtl8365mb_d_ext_config_forcemode(struct realtek_priv *priv, int port,
+				     bool link, int speed, int duplex,
+				     bool tx_pause, bool rx_pause)
+{
+	u32 r_tx_pause;
+	u32 r_rx_pause;
+	u32 r_duplex;
+	u32 r_speed;
+	u32 r_link;
+	int val;
+	int ret;
+
+	if (!rtl8365mb_get_port_extint(priv, port))
+		return -ENODEV;
+
+	if (link) {
+		/* Force the link up with the desired configuration */
+		r_link = 1;
+		r_rx_pause = rx_pause ? 1 : 0;
+		r_tx_pause = tx_pause ? 1 : 0;
+
+		if (speed == SPEED_2500) {
+			r_speed = RTL8365MB_D_PORT_SPEED_2500M;
+		} else if (speed == SPEED_1000) {
+			r_speed = RTL8365MB_PORT_SPEED_1000M;
+		} else if (speed == SPEED_100) {
+			r_speed = RTL8365MB_PORT_SPEED_100M;
+		} else if (speed == SPEED_10) {
+			r_speed = RTL8365MB_PORT_SPEED_10M;
+		} else {
+			dev_err(priv->dev, "unsupported port speed %s\n",
+				phy_speed_to_str(speed));
+			return -EINVAL;
+		}
+
+		if (duplex == DUPLEX_FULL) {
+			r_duplex = 1;
+		} else if (duplex == DUPLEX_HALF) {
+			r_duplex = 0;
+		} else {
+			dev_err(priv->dev, "unsupported duplex %s\n",
+				phy_duplex_to_str(duplex));
+			return -EINVAL;
+		}
+	} else {
+		/* Force the link down and reset any programmed configuration */
+		r_link = 0;
+		r_tx_pause = 0;
+		r_rx_pause = 0;
+		r_speed = 0;
+		r_duplex = 0;
+	}
+
+	val = FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_TXPAUSE_MASK,
+			 r_tx_pause) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_RXPAUSE_MASK,
+			 r_rx_pause) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_LINK_MASK, r_link) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_DUPLEX_MASK,
+			 r_duplex) |
+	      FIELD_PREP(RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK,
+			 r_speed &
+			 RTL8365MB_DIGITAL_INTERFACE_FORCE_SPEED_MASK);
+
+	/* Speed is 3 bits on family D: bits[1:0] go into FORCE_SPEED,
+	 * bit[2] goes into FORCE_SPEED2 (register bit 12); only 2500M
+	 * sets it. Register bit 13 is reserved.
+	 */
+	val |= FIELD_PREP(RTL8365MB_D_DIGITAL_INTERFACE_FORCE_SPEED2_MASK,
+			  FIELD_GET(RTL8365MB_D_PORT_SPEED_MSB_MASK,
+				    r_speed));
+	ret = regmap_write(priv->map,
+			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG(port),
+			   val);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(priv->map,
+			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_REG_EN(port),
+			   RTL8365MB_D_DIGITAL_INTERFACE_FORCE_EN_ALL_MASK);
+	if (ret)
+		return ret;
+
+	return 0;
+}
+
 static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
 				       struct phylink_config *config)
 {
--
2.53.0

