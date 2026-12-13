Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.205
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177539;
	b=v2w07/dCIyMAnE0l2xUcShT1gq0XMlOlKRdtbwTm7gJdSCyO5omiaFqRsnhkOvwbwox4
	 epcT8FYKf0pXp+7GJVrkJtPETE/lJvEu/QiCBIRmXrwytZGz6TvS6EM/3+jQX7NmoTE00
	 SHRyZOwUWaauCjhjAb0WDDBjVdvVDXN854rgHApo+MoztlJ0D6vSm1XUYQMENQYr1vvYr
	 2Iut85arZD36TTM8ylbZ1CuNh2qsdRT6/LTSU1qN0LVcCf+L1YhX9PkzuD4gv1/GZg/GF
	 bQ1qusT1wt4VeyFwYNsg9ubq5VnhxNptcljSB7wgzw0P+KMGRh/tguS2/WZFYHvK/Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177539;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=v6LCDakCcB87AJc53CVlyMCZyNLcPZ5JY8TUurLxuN4=;
	b=VfGj5o0jXN+RdNwr8P8/3iOVUNHOJHYn9quFolMQK9nXdh2ygeTS4t/sy48JtuTNIMxL
	 TpOy8wWPV8MeTiWbqQI0ykSQNBYPxtSHxF2hyVVRfu+Gh61DdZVUSHYnd3/0g1HMz1EpE
	 Fisa5vMkbv7uEsZBPE4pQYim+661NzDe3oN1uTJo9VbVx3HG67BHa2aY6bWajFtDrsY8q
	 saOBD9Y/Q3aa8u/SpP/3A22MawaL/EBDkUA3mZBwkSApNsFm+cq7XsX2wfAp9qZ5rWCNt
	 NFPTn5HcXeyyvulOoHqos/kmjs5n6It0JDZY8Dx5IKLeJhnLvirTkEh5KIJU8KfVmQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ExV6IbPT;
	arc=none smtp.remote-ip=66.163.188.205
Received: from sonic311-24.consmr.mail.ne1.yahoo.com (sonic311-24.consmr.mail.ne1.yahoo.com [66.163.188.205])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B21606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67B21606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ExV6IbPT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177538; bh=v6LCDakCcB87AJc53CVlyMCZyNLcPZ5JY8TUurLxuN4=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=ExV6IbPTSfzNZkpAzXQFMXsAYOmCBawp2B4Hzg7BoZkMHtqnd2ZsbX++Z1SzMp68jHOC5LjzANO
 w6LPmc8af3+EkcDeLfIGQrFPn5RG/vev39VdejC92fuKkWWR0jmUMG8M8vhNiLyPsTIWqIliDYg/u
 ANOHdebHY+VaoKRc9JWgHW1DRpKhpuPKS5aYfp+CI7lIOVAMGwjwYYKsXKe95a20THSlLcikTpCH+
 eoG5x99Ftc1pr+oB+jc73w/I1lfJHw3vEcmQ/IQe9BvRn979ldgkW6Y2YZmuVHPxEeDc1q5PrU0ud
 RVVVQX+fYMepaKkuNkH1ymVli3tVnPTmxAzg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177538; bh=/y41WNaXeigxOjGS5FczimR+s91HZG3gJBbxUCmlYmB=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=Bhf+wWKmuKksW/+uxa2/7R9zAxg
 CAkMV9OUvJA1rvkUdsJZGp6Q+p3yU8cyp1hX9/+5pccRf60Xr2lXctE+715PXUbzTlZzpyC0HbmNi
 1AhTsVvAz4up8zWryfe9QHxZAQW+Ns8HJ8EIsiyBP9YjrgtZNldyubSCLqsGAWaNhWXqsQBsLm4rI
 +fR04+59r73tHWiDA/LQAzjpNzunl1XxD4UOTCtpywhAeRvG1yzbzYv7prHkD5/6jWFqwAXlbJHRq
 afmcoIuRK6cR8SN9HpgsPf69tsP7EREFd4VYlo2WR/3zNZt0C4hGOli8Ta/sMdnYMdYDd2XdDyIZH
 LKvcHYA==
X-YMail-OSG: Tpn1YngVM1lAKy1Y.l5cWN2kE21VRp6kkOPqd9puZ5M.aY7WC6499cpb_yO44YI
 MNgx00qQYCAfn0ys8y44k4RgYmNWoFFKWLTPOs8oWuQcZFeCYMe.phEeozQd8ziCWvXNU5G1CgkX
 0jiwfhsZd_VUF6q3Op1C8jw1owAa7FInVfnn.OPif6cpq2xmnA2iN8948jymkBSz8VsnJFCiDJm5
 L4FdyjfddroViWLj4T5t8AHHwuHH5md9G9RFXegqt9LF1RaRz5TzXNeN3zGwKe_m_V3ZgVuv99P.
 gAGrGcHV1dhCqtyt3KArg6h04nMKKI1ntYEqIjc3jO6qxRIdy51MvtJi9KwSlCFHx8TfUZB_mZWO
 kTTJLRCf4Io2aVZWKPXth4zEk2W__dFx7eWXhUcpqbfrZHSzVJRBTDCcGW9d0P5cGrqtd.6goSY0
 gj6jLc8JQK7TTjC3WvG0xuqJOTH15NtwRbdeTza8ydc194QC8kaa8THV4.cq3el7BGZmek1HFwaV
 UbXizSh_Gstb.hE8mZfWODlIp4nIzh4QKR6u7yaN126dKXP5KYn2VhFh9JzHW3oxXkfH14VI6cwg
 DMqc._IEUsEKqsoP3pq6sd1a5DHdM3vFGObz_q_uiF9SFsuyXsKnLEzGIRz4pUeVc88OgayFiH_D
 Sw5MR4phtiWBBFj2OCjIVc8XhxMq5BPOaDQs9Q.yYD3IR2f7YcCZ19wVuzG5_CT87.LijCTQBGiH
 ZkPle8Nyy_UzP9JoKkbFNQlgrqUerZABejAJAVk_Z7KZll0hlOQeSL49.FC8rSnrVqNqq1_wHiEZ
 Ot4BhqYp.iO4RNb5a8Y3YJcCOWcMRL102Fx7ksHO5.bDXoKyUgjOKetiI4DPIFpXKW42blMN7ltu
 geU4KPgiakKgs2fqfj8JFd_sFxLQjBozGnVJuimhHEpRBfHEeEEnkxbfgrIqlUjfdNPS8s0Vo5CQ
 jBk2KyXCiMjF3AuCXK1MVkhbLcmJOaH.roN.OqfKGnE4aDHe9DNaVOn5delnfV_q66WFMokDe78y
 u5eL7fTOg3zj9BgNFUXzuljNJQr82n9T9YRuZqMqpQXtmBcXO3zIA1YX5d5Ujd6qaxius02Xkvr2
 7r9f_vrhEKa3P6ZZls68S2xRrKI.VMOTv8bHmUQ.LjxObCHX1fCcvPtgO_q8lrbDXxyrsJJd65Gg
 ve2srpRZzOW2ZurUZATXCg_7pV7lSioJ.5bRvMC4650bj5mD.DHYAWRwnonYB0c15HAiDJYEvPvG
 wgJ84d1Et8QjWYrhvNDYRBTDMGE5sSpDRorodn.s0a.el0gAXidLSc4lWtOG6_iNlZoBgq1QhF6n
 s0EXVsTZAbrpx94G7fyibhqUsYfzLuIy4Ue3SV60Xr9bokey8q4.dNs_3qtYTSxQEAvPhs9UvN58
 NUDPXvrjrUe221hYRRcOFqRbJPYqoRx0D31xOsu0uzAp_XPIRCMHsikxScqfZ_6lADAqJg7UmdN3
 TBHwRqM9IE95iuDp_YGwCanf7NpIcxrft9DquFQMD2ty62IvEvIOgOGBi9hoZ2nGifqcQW8ij5Ha
 .o5.ip0lBC_4mG_9Q9DfI8OlXWUEu6HBsPotz49ui1oqcesZ.6W141pUY4sGFe7MTGfc66WVjQ.0
 nsm4ljBUeM8Sh8xuLzLUQqyeeR3OKpkmF9IximW6NSX2tTfldqkuL1QZiNP9j8SP1i4onGgCoP0B
 8pk23VnKr3u0PJ5CJr5Osvg.HenL3DuMU4b5VUUcd57ImeE3WhOkM.DBNghH8G_O6H5ojYBsgZy3
 ugk272BWIkAln4p2Mx1CBfxTa7uSuwbsxFPWMg8rYD8EHNtpwAm6JVZles4O3aslyOkM2KvAtRBK
 4wO1O64NhwEbmyPOhStmAsK3A3PsBGlJUbfLuDjksmQJgh_EAjpYVuztzCEwcq2dasaaHy1RTqH7
 rpQRMJCIyv3DYCFrTSNJfq1y2ukEUjs7YfV1cemOguusrX7rt4HceSj5nQ276UBwphDCJ1jbwIID
 m.UF.B.8bkENNMIrUnGN584iTJQpkIMa7gs7zjfG_7Gx65vW7i7Ak6hmdkcKLkEETXqe_EhBnler
 .wESdIa8Cbtjw6xxbFwojL93cZ.f3p1aTIl3pvlJ1PIBHnx12pMjqQi1vDArBAIfcjLkecEe5WMT
 kc2FYLv0Ce1UonlVnc.wNFipQH6muW9ciJZ4_f7LBdmZOq5EhT3Q5NgDd29D_oH2Wjvo8VanefE4
 oz8a6uI6IYq34aJNgm3w5ectKHwOHzt0iG7gENEQxfFN0gZ13vjTeYJVuV.623hfx5kaNYxyeGkK
 9M.mYcq9FrsS8FHF29oWt19s1DXv2hs60EZHU6B9y_w--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 5ae7dda1-6602-422c-a676-2ebc2b0e6cda
Received: from sonic.gate.mail.ne1.yahoo.com by sonic311.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 15:58:58 +0000
Received: by hermes--production-ir2-7c4859dc89-zw6f7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0e81fbf3fbce7cd2834250d9f6059893;
          Sun, 13 Dec 2026 15:58:56 +0000 (UTC)
Message-ID: <99576fea-1635-40bd-8599-0cb10cb056ef@yahoo.com>
Date: Sun, 13 Dec 2026 16:58:53 +0100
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
Subject: [PATCH net-next v24 04/15] net: dsa: realtek: rtl8365mb: set speed
 for family D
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

The family D force-mode layout differs from family C in the register
location (per port instead of per external interface), the speed encoding
(3 bits, with 2500M as a distinct value) and the separate force-enable
register. The parameter validation and field packing are intentionally
kept in a separate function instead of a helper shared with the family C
code: further chip families with their own force-mode layouts are
expected, and each family keeps its own implementation behind struct
rtl8365mb_family_info rather than a common function that grows
family-specific branches.

Nothing points to it until the family D info is added together with the
chip table entry in the last patch. Until then it is not static and is
declared in rtl8365mb.h, so that the build does not warn about an unused
function.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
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

