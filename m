Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075101;
	b=5Q0NSfwFyNRBDivu4f4BEKj3gIAc40+TwTTekMIK4PAUFfcn7/KhsWFQla51B7RQlpqo
	 KWmNVxqb6t5n5NzBDsrQJ8HrJmwdj+AjLS5FMK2axAgMsQke4mrxwmyS7kXJXbt/FEy2s
	 iYZgA2XE+ilTCHn0BoUHzy0vJclggAjIxWAbPNXLpFwvhCR318yHKICD0VoqE6LUbsbv9
	 um7VYlhwjL8nZD9HVLGUyibHJQ/4ka5QHx1WaNJrDDURtp3RGjAz6XiHI/Ibx06mhauvU
	 3oqV8XnWwn7dhK7wqYNfhNC+Pczc72m48lfhhuXSykad+n9rcZhcAqLY/4ZF5oQ24cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075101;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
	b=UWz62H8Lrx5ZhwtJdbLvPOWTTI76TmTAKzdAMSphV6K9XHFPadd1Ue7+SWMdfGZ4Eqc0
	 coCTBXmENpyZM/TZfx6V6NjVTLi6oOCL8bqg6cFKYPTzwM5hfpTLy2aEVvV8i8CM1TvRP
	 rgfN7F+WuMhRiKu1kg0V9qWG5Z/z3ynIMO+GYilJ115lN/2hlidOjrvTRNcwh9q8CQbIf
	 GXbedr1F1CbVS5gSe+EEIw3a0xyq124q12R3xbLK09aOmLT8ruOsYxnfAYI+m98ASPw7/
	 +YDTIWxeOLYGgnXsSY8b0LzjR/praxE1vsBeYCZ3V3ksdVWkdr9ZElEUzIodjWi/SVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=tYQxWi7N;
	arc=none smtp.remote-ip=66.163.191.204
Received: from sonic312-23.consmr.mail.ne1.yahoo.com (sonic312-23.consmr.mail.ne1.yahoo.com [66.163.191.204])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78D07606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78D07606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=tYQxWi7N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075099; bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=tYQxWi7NXt3V/YgoFtaFrNj7O40rxGYusgg6U+U2lxbSaCWL39LZsrNvipTjLGhv2UyM28tvuZ1
 F96FFLX4kMDO8x3AYZRaqcox88F2F4gBloBOhXjwbx31CQiP1HihZhzDP8GNwyM9XdFlyjcSGr8FF
 +NaZiFi0Cb66e7lelqM0Bln9K8hVSxf8h193qhfP6BPG97fQ9KrWOB0x7LT2ZMTVM0wgAOcofYuqq
 Kps+gjBYl21pAffM3GpSQE6En4oajSB52NWEyPlOGYMl+26UgbzByAJCfA0gtAGspaU0UO4Z9uQab
 kaitnjENKyDtYb9WLVh1cEotDQs8e8GJfzlA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075099; bh=mWHsQpE0GbO9Z0/ZdAYVvNCh/4gO/NLIbPUCQlLAJhm=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=XX8YLdWrnn279BLz74zmHRbgtMB
 TolBlDigJpZeUT19GaWAv/4GU4TIUiLT5xq4EnuxfH/A9KbDde+KcYddVcUqlJHa6H0Q1cRPVjKLZ
 RtaJw+JAbDqHTjn185d46dy3MofJJFCs868qesVoduU69W5BD058IhJLOQ61QuOADvA0P1dD+tUCU
 2w9pTJhjD4sWNiifMklYt9D5roXtxZte+Afnsn9FITg3WMusnYrD7n7SgxYJQJH0SSpxlnN/RlnqP
 CpfItcimcgjTHjdoUhMpRm5GXxKnnbFOOzpkYdeWvVS7eFc/Awxidr4IorxGGK9Ax14LA+GNr/H1X
 3hbfnjA==
X-YMail-OSG: yxvUQ48VM1kzJ4iUqiQBVckJj14x_ZoPUBcJRH_WDug623Rbco8QbCnVax9lElv
 AgxRIZxZByM5cHLtN3S2Rb5fxCmosi0YPtQYZIZOO3X7eIkZrYD0Kcoi42wE8QXRu8jD.3NbOb.S
 x80O1pYfVP0CMYErRT6LnW8dfkIPQfM.FzoVJa5C55keCVXNBjkG2Iri6gugLQM7tomUBsVkejMK
 81OeRnY9ZJITiKQgNKZqu7Oz6aqr.LnI3Y9gXwY9ttPX8Wb74RV_RLLV2OgY9VsubBcZSkA_JqKw
 c2AqFX9_FvbvGw5D3DMpUXbp2mlqFCWywxkl00RxOwpqOgOQGYAvEL3KaJgGJd7gk1lZfy2IK44X
 LQnZwQTgROTkmiPjMC.LeDS8xsc_HZDR.IVZyP3sfNUpzQQjgilDu8z_8pD8TSvyi5.Sgjurnc6s
 1RkaXETEXu.LSEFzgn5BDVYyGnA9LiolCD22tbgfHUZ5HI.mtKl527TkgPLdAByhh3Q2OtiPvPVJ
 AmBieREmba47g7uD7GjbsFuByBDEbUmMHCiEaq9NIDvt3TpXLlC3eJeq7Bv9.AiiHfMhUc1DYoR2
 a_t3zXWFj8rJizRd1C_MBnbxq44VxIOsFy7_Gim3Wzjx0bBjowN6Z71hXSnxKGisUC3lYBSvNHWg
 6tlwZn3sYgBeWOudONDvyvkSnfcK8F8EYqhJ4TqJKgj6BaZEVf2oP3jpMWXU_aB9V4kAMHjhNzno
 uPaFdyqeTGGLgysCY3gIC2WTDJM7N1HiiNPburzKLPU_8ebX6avf_EYQiVQox4muct5023FnqjRH
 pLh7.cqP8CTYlxSF8fWrsTf78tsh0VfsYa.BCMxLinYbnukZ5DYOdjZZy.qm6rPy_OWHzt3Lj.YL
 S8Xb1_DK05ZE.kkJpmMPyQ1VQ__WuQbLtokvy4.hwyx1FG7uCuQQN6cF60ZsrE8jOfOzeMbdN2H5
 IOXd1p9R1.JLlXRN6qCi56VSnNuPzFvPZNYiKyhjV28.PTEedjD.fL_b7MpRKn20mJzx5gN.BT6N
 2JD3nzvHIL7AybUWj1iD3rVPISk_i0DfuVKcvPuKv28qZ5Q_15xgR.qQx.TMahH3R3vf4Z.ZsoEF
 kUk1dqVs63ioOMniR3B1K2sxBWrMikMMXBMl65NcyTev9Aa6TS_snloTHqfMxr0MD_E.9_X.dnsx
 QT0ePgelNKLo.aViclKgWWvsRfUELUBllFORBzi6TfK7mxONmD_.sKIjqugI1wVUhMRlst8S5tgP
 Q0sdLkaGnye7MahKktr7DwUU_.jKWLg7akAfpH4QYqLnRAhIQAamNZ_6zO_rBaxh1lkEBzJXD6tJ
 tUhDL95zrCDycisRC69FyASZFcEyvX6YOblfsptYT00beJiTEOtpeeZVo2630kFaA_d1I1iZMD.U
 22dxPqHoFX501mK_vAuiULinjjhLZqH5qI.couGweUfXOlHtLrVUlSswdFczOYTejK2VfXR8jSsj
 npK7lRu_6YZU17i5qToHbTvFrLjqNswbN83Qah_Cgd2qExfPQtBE40hUgBwwaC9BooIhRl_yE1lx
 4UsaymZAeWAWUXQi8Gf99BDFmlVNe6rA9uD90BOhzJ3Pmbe5m.Il2H0QXiABDrwHkGzTOZa7Ao4e
 sMF_Z7i6yaXV.biHpThbht0vXejSPXM8iEsonTZRgpGiYAB7cZGIg5O6I5hNwRcmVuqckRPodoKK
 czFyEXvTfm7eV__hSawUI62Em2XEMUitYB8qFxzCj6T1Tl2dWUMQdGl6aPhJda_msZ6aOeIB_NL_
 .6b0pmmU0xmYRss5mHWFioD_VfM3OEEOiYO8xqyfxhNdZQxXqRiD_o4Qt4rscauib5QDWhxeoSpP
 Oq3qw6FArCO7aFiM4RoCiteXh1RTzqdcnFmM9J.YEjgQ0UBaEhg5wFbH6.1UDoEkPhEd.QBWaM8v
 vElsKNhCGxH_Faqa6WGmIegSLDp9CqgHzkB7_FXSHfnFieVAoBTrElwEEZ19C2EvaiaSbb.dlaA2
 l7kQ_umNCoDa_0C8mlRrdKbdNhbj2xJuPeZwWcKlCxFevBTx2Kf5V9t0A1syiVesUeROR.N4BlJu
 hzr5imjByy6BKEYkR4A0jwaS3iheX6j61lWohzGX_RvCW0JZf4dktfm6L9LOv9kaKii0udlxKe1L
 02gdgSa.UH4et3KIOIom6WsHVMPgs3fcpT4Wt9OfxkoX9Qk.9uUHSY9DPjCcl8eZrRXYvfsdY5rx
 .D61sJolbhIXUBK7NRGYUwpXuNx.IiZ.7FgSFNtYi0QE_7BDsOCBNw4WSa0.MSUHbFGPjcTK447T
 .HTiHK1sNKfVmkIkDtvABd215N1nUi2b6QHNQ7xk7dA--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 826a4eae-3509-45c7-a02c-b3e6ff563db4
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:31:39 +0000
Received: by hermes--production-ir2-7c4859dc89-4b5bc (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8048acf8ba33f38c744cc1a0bee4760c;
          Sat, 12 Dec 2026 11:31:31 +0000 (UTC)
Message-ID: <e73c39d2-c998-45b7-9f3b-787d9aba0a19@yahoo.com>
Date: Sat, 12 Dec 2026 12:31:29 +0100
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
Subject: [PATCH net-next v23 04/15] net: dsa: realtek: rtl8365mb: set speed
 for family D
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

