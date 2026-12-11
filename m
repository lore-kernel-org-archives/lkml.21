Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.190.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950756;
	b=2k+9h0XB6ar45WCH2fY4nAGPjGUuudFuir2lfIdAsUEP0GdWrcjTiLkIQ7+Ecea19YDk
	 ei2G5PrldHhZkdX2+VgUWzdVX/dYygw4cVUu6CNQO7Qgqvpsga7PMt1IqnYSmkEkyhCpM
	 g1ThFCJ9VB08UCyRzWgjhaDbFqhJAs/JdRA8wnpY0U0pJVggwtSo7If/2VsmJwUmZHOTn
	 0WZbsL5xn/XWLA21n7xy4QkM+uHKpHnHK554djoLj5Cljz3+CVaBMZGEINbHZ3Q9yJvlY
	 4TvcgqJ45iZgaJ5k3JjIfDKB/PV6s6p9Ce9KXXaAEOOOZsjZT0op8X0OIfUzyLms1aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950756;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=gdjdKQMR8IwTeHXaTSzb46jHnp9y1E4O/dKvLd+MNEI=;
	b=HHlo6qk8tmJ5yjfMDsQe1I2F/NrKzaDt6OEe69q7f/z62DxEQZCbRmBCi6K8moJdbij/
	 0qNMLU4LUL9F75kkQny0Y3unmQeTu2ZqCZTTbHUnPH24zP7dNH9Hu9tWd+u8F+/E2KajU
	 yh2QVx/Iay9zbwMuz0nsHqYlnlyg27dalQF8dhiWqLLxa6gINi1tQKoWIQ06q72PyBUyA
	 TZJ4o19Un3JH4qw10jjF31BST3jxA5zjdvY0QPqa8ttomnzqbbxFqZcAy/PT5j3TywaCM
	 cwTBZ6CRYNHv10dB5Z2UE80CjxFmUPbqXFi0Tzn3Jx1J5BMW7Q61BT3pB6DlMdAxUVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="J/Mvk+Y6";
	arc=none smtp.remote-ip=66.163.190.33
Received: from sonic307-10.consmr.mail.ne1.yahoo.com (sonic307-10.consmr.mail.ne1.yahoo.com [66.163.190.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B9CB606A69B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B9CB606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=J/Mvk+Y6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950754; bh=gdjdKQMR8IwTeHXaTSzb46jHnp9y1E4O/dKvLd+MNEI=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=J/Mvk+Y6lVenFEH1f4eM/y2SllpS7hvhH55bfepLTAL8aEwtU6e9tkd9+AU5mlaktK8pd92yFpy
 ewBHS6BY7sgOS2ji2LSyjk+cXG5VSfyWpa+UZqQmOfRnIllXzUBNG6U8XQv7ATarNkDA5X2u9EXMC
 rO5gead/P/7kpHt2jnvFhFTV0MMA1OYrYJupVxLo3x9+YoSUoTx0MC0WZmC04LSPn3d8bGeywgXa4
 r2cfASZpRYpr5KxdHIjkh0qD9v3aA/jrbppwJdHllSd8CTEI5+pV6+nj3nDtFj08laWEpQvAUp7Nd
 52ccFbc7uKVtb3T812b7NCWEsKCkKip4H+9Q==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950754; bh=g7thETFXKtwe2ODVQvTOwo6MzxbY4S69aREs6MwhApJ=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=AZ9rDmmIB3qGCspjAS4k3Dxxam4
 yMYKSHNCU7QYi5wxwD/h9YJf0jKMH8VhRhmoP6aO+pPZNBuZkxBMSjL+zvTdC5G91WpCcc+QZS3vp
 yAPpG1zNlU8aIBcqJUbTPnTK2UZP2ILRZSTLSz8PHHVsHG/ypFTr1Y4OZ5Y/jgPSEW8p3zLniCbcU
 +iNiHrg4X0cnx/CD7bRVCHq+KDS5rXsI9ARul7YcZuXRJjsOsTQ53hkdl8XJIQKCdGYaBPv7ckafG
 YTNzdu4XLT9KoOIF8cz1e9Y0z7COa804fyJEHaBv860LTX1PdISQceaXTe70n5RYDz3UOOkzw0I2v
 LL8YU9w==
X-YMail-OSG: NiL4HtIVM1nv6OJ623SHHL5SD3ylz8Jdf7Y9G.mN5zSM6qKWXAVxWnm2gEvpVCj
 x_BJwAA1aij2Mx0eKFpGpuUL_jcysUjY6KnFiNrW9oY_wsdR3FxgtWkds9DC0a6TO7ALNNqWlC5o
 93zpQ1CvZrdpI9_B20SjUxkSxTepSShA3gNLmzCtfjc0kuMvTHRYHqTKNWKO3l92orK4ezsbkWSO
 gd9l0K3ge0Bo3zKdkKyz460OfaRZjIOLnL9c0WuJKkF.pR0sLXuY_on1IZ.AJD_XUYlTad8DuTra
 94V4db0NdIVHOuMbCJuBRMLuGYD4bqvkHjoFp66CpX2C9ODcakag3V.p5zk7hacpjhOn4tITQmUi
 5EIfARk1DVhUWj8F_vDm1Vy93.1vdonMmdOF5c4pxlRixmjNhLIoVMYot_SRLpQhphZtoquRM53d
 Q8Ub.RQD3Ix6Hp6rMg1kgwP.SKdOGB0.r1VBWZ2WB.m7VDRP_oZB_1lF3MYzN3GZ0Rh0oXfSPPI6
 8eZlOd5MarMew9nl70WXrLb9xpakMnCy7Sp1oJB_gje9NC1m0z58vi0zfEp_0pgKLW4A0PeVfv06
 p95sOCsDg3HnDc02xyu9mG871dS6jVKA5HZrVMc0rkDnekhQYePUneqceFwqWWLitQEqQ960aMiB
 XhwA0QxqGfp7r9yvziaqG8oTXNbjZU4v.gCSDhWnHBku3MDhe5HmH__K9MD9p8KaL82.Cs_spF4q
 2JzpkVtYu.ffpijx.Yadi6GxszDmkBitOSU3F3cuR2qTQbnZma3f5y7wVJW41MPDSJK4jdrlYT7D
 Oy6RNgAZ7zqs8rgUhOgRqIDmmiZ6nwUTsAP2d_6ZmIyBA6WOVWYnZWzxMiDsvWBy2qSZgrNmctbN
 HhlnPOeMUeIaMORLO58kiI9bMD2PYYOXc2.n3ysF1uO_g4ErpdnRKk0o.tW2Pb2vua_fo4F8CLlS
 uGhhDzxTYlCHpT53tYSoC498QcONzvrvxZZr8hqsNvg2XVF0ovu1WezmohdvdbpxE93qe6hDGVa7
 eQsDWqUIlyZ17LfhTroOoqeK0W5cQryZuVYndcLxWNUztgNFAiHXAMJYj2vJpen.XDaQ9jAyCBPQ
 CrjS2HsP2tXVQwINhdz0sRS3rD8A1qOz2Oy1p7Jcbk5R71XGzj1jzSDvn7xWHlaurkiax3zdMwEl
 OXhXXo4vbOb6nIP01sjlL_uUCzRmIUocNaTpsiff7e41x9rsZz429UIwK17ruQVsIgVakdMuntEo
 I2EwWNFlBsdVUEvk1.XlfFOdz.JpBCFNVqwE21681ormQQaq0NH29L9d7l3F0OSAVpz8D30QYnw9
 DOqOaIicV8RIlw6.tCk_5JYvYEwk40NZaRBV77fZ8aoj3W_Gx0U24laaxogdC_rJ7B97fhncqTVa
 WPKKAkHuLrUtFUKPEiDkO9CucjGg6euDQfxXMV8Lf3eSqYYpkgZ42_HZo1dTAUeW1zdAWyR_aVwJ
 GPiYF2FEUUcVwJyL7N.6VafhbGSOtwD15zcgqCKbafRSgogdFoTR4mqSKQN6j8g953jUGCdVj6R6
 G5rZAiC75gjKZwRt9hCnzI66x.lP9ykyb2JrSUvk7aTyZw1hFwY.qwj.EzA5Mbs9qggjO3hY.625
 dKrunXeuLOM_C5L3yHoiV17eyS9HccKQcuJ2SRkkHj_xzwL1EHaPCQAig8YkPX9OiA6vZVssVK9a
 g.C.fwlhZ...pqvGY.Z5S131MMLgZsUpGynpTKOFuYBd76ooGUNKX178b0wIHbePt3RxxamBo.7c
 6xZEtePqMaJR3VwUsMk2i2d7W2vZbOK4_KGk5oNOiR7KJaWxdQ36h3m1sZAMG_z1ta7xP3OgMyia
 jIELJN_IbqzNAJ14bw0REwxjurwnzDil62Jx6BcS81t9Z3mlfbXLWFpGF7EDkRM7AVVBnDKX36XQ
 XVGCYfZkyc0G6.T0hHRo4BZtYjPLT.nND.Fi6kOPNZ0l_a7J5KgcroqRm.o3zn_h.GeAlNrODhwq
 KdtOO8ZNMR9azOE0jcGc9jB.M7kRlncfBY_1UxkOqwSx7fiHoR87ylH2.iDWkMx.LbtqUH5pP3sN
 .x8i3c2Fr7jNjWN0AoD41IsXmYjOYM.N_CjXbCLF9Uf72_wy8e_jKUTP.xrixCI4OyQWBDxUPw3D
 NnfQGexfxXOWB0wUkmHvqbtacHzK0CJlv_QwrH2pphIdwFb78vwD0JddUNnevCMhrtXGEKegBhXe
 G87zGeXiAq.mZjZKwdEB0nktHUXN_06EtF39_0BUbOHneUe.4x1Ker8UrRNAehxZEeu7ByTmagfU
 9FnvLHpjWSWim7e3zl4niVoSRWVk7fbqoCUXYswXmfmBMFbh4
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 4e7d2ca9-eace-49b2-b713-defbf5dcd029
Received: from sonic.gate.mail.ne1.yahoo.com by sonic307.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:59:14 +0000
Received: by hermes--production-ir2-7c4859dc89-5jcb7 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0ddee165e0ce243c2e36ab361bef111e;
          Fri, 11 Dec 2026 00:59:09 +0000 (UTC)
Message-ID: <21bf7934-9ce2-435e-b2e8-d357d03dbd90@yahoo.com>
Date: Fri, 11 Dec 2026 01:59:07 +0100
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
Subject: [PATCH net-next v22 10/15] net: dsa: realtek: rtl8365mb: add family D
 SDS13 PCS support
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

Extend the existing RTL8367S SGMII/HSGMII PCS implementation in this
driver for family D switches, whose CPU SerDes is reached through the
indexed SDS13 window and whose SDS_MISC fields differ from family C.

The register sequence and tuning tables are derived from the GPL-licensed
Realtek RTL8367D port API distributed in the TP-Link ER7212PC v2 GPL
release 2.2.3 (dal_rtl8367d_port.c: SGCfg[] and HSGCfg[]). Keep the
existing family C path unchanged and select the new behavior from the
driver's chip-family metadata, making the implementation reusable by other
family D boards.

The SerDes line rate bypass register (RTL8365MB_BYPASS_LINE_RATE_REG,
0x03f7) is laid out the same way in the RTL8367D port API as for
family C: one bit per port, with bit 0 being port 5 (the
RTL8367D_BYPASS_PORTn_CONSTRAINT_* definitions cover ports 5 to 7). The
existing mask for port 6 therefore applies to family D as well.

This patch only prepares the family D paths; they become reachable
when the RTL8367S-VB chip entry is added in the last patch.

On family D rtl8365mb_sds_probe_option() does not read the family C
option register. It sets sds_supported only when the chip metadata
describes an SGMII or HSGMII external interface, so family D chips
without a SerDes do not get the port 6 rate-limit setup. The only family
D chip in this series, the RTL8367S-VB, has a SerDes interface on port 6.
Reuse the same extints[] metadata scan for both families, then return
directly for family D before accessing the family C option register.
Its port 6 rate-limiter register addresses and field masks have been
verified against the vendor RTL8367D API and match family C.

On family D the SerDes mode is selected by the SDS_MISC mode field alone;
DIGITAL_INTERFACE_SELECT is not written for the SerDes port, as extint id
1 is the RGMII port 7 on the RTL8367S-VB. The EXT0 field of that register
is therefore left at its power-on or strap/EEPROM default, as the chip is
reset before the PCS is configured. This follows the vendor RTL8367D API
(_dal_rtl8367d_setAsicPortExtMode() in dal_rtl8367d_port.c, TP-Link
ER7212PC v2 GPL release 2.2.3), which programs only the SDS_MISC mode for
the SerDes and writes DIGITAL_INTERFACE_SELECT only for the RGMII port;
family D has no jam table entry for it either. The link came up on all
tested boards.

Nothing on family D programs a SerDes rate for 10 and 100 Mbit/s:
pcs_link_up() does nothing and the MAC force register only sets the MAC
side. It is not known whether the SerDes follows that register, and only
1G SGMII and 2500base-x were tested, so do not advertise 10 and 100 Mbit/s
on the SerDes port of family D.

On family D only the MAC force register carries the pause bits; on
family C the SerDes TXFC bit is what gates pause frames. Flow control
on the family D SerDes port has not been tested.

Serialize each complete SDS_INDACS transaction with map_lock and use the
non-locking regmap while it is held. The data, address and command
registers form one shared indirect-access window and must not be
interleaved with another read or write.

Co-developed-by: Fabiano Tassotti <fabianotassotti@gmail.com>
Signed-off-by: Fabiano Tassotti <fabianotassotti@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/rtl8365mb_main.c | 348 +++++++++++++++++------
 1 file changed, 266 insertions(+), 82 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index c300eaa..00ebad4 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -264,7 +264,10 @@
  * interface, indexed by the external port number with port 5 (the first
  * external port) as the base. Other RTL8367 families index this register
  * differently (e.g. the RTL8367R uses (id + 1) % 2), so this mapping only
- * holds for the RTL8367C-style parts this driver supports.
+ * holds for the RTL8367C-style parts and for family D, where it is the same
+ * (one bit per port, bit 0 being port 5), as in the vendor RTL8367D API.
+ * Port 5 is not an external port on the RTL8367S-VB, whose external ports
+ * are 6 and 7.
  */
 #define RTL8365MB_BYPASS_LINE_RATE_REG		0x03F7
 #define RTL8365MB_BYPASS_LINE_RATE_MASK(_port)	BIT((_port) - 5)
@@ -286,6 +289,7 @@
 #define   RTL8365MB_SDS_INDACS_CMD_BUSY_MASK	BIT(8)
 #define   RTL8365MB_SDS_INDACS_CMD_RUN_MASK	BIT(7)
 #define   RTL8365MB_SDS_INDACS_CMD_WR_MASK	BIT(6)
+#define   RTL8365MB_SDS_INDACS_CMD_INDEX_MASK	GENMASK(5, 0)
 #define RTL8365MB_SDS_INDACS_ADR_REG		0x6601
 #define RTL8365MB_SDS_INDACS_DATA_REG		0x6602
 
@@ -315,8 +319,10 @@
 #define RTL8365MB_SDS_REG_LINK_STATUS		0x003d
 #define   RTL8365MB_SDS_LINK_STATUS_LINK_MASK	BIT(4)
 
-/* The embedded SerDes can only be muxed to external interface 1 (MAC8),
- * which is port 6.
+/* On family C the embedded SerDes can only be muxed to external interface
+ * 1 (MAC8), which is port 6. Family D has it on external interface 0
+ * (MAC6), see RTL8365MB_D_SDS_EXT0_INDEX. RTL8365MB_SDS_EXT_INTERFACE_ID
+ * below is the family C id; the SerDes port is 6 on both families.
  */
 #define RTL8365MB_SDS_EXT_INTERFACE_ID		1
 #define RTL8365MB_SDS_EXT_INTERFACE_PORT	6
@@ -334,7 +340,25 @@
 #define   RTL8365MB_SDS_OPTION_ARM_KEY		0x0249
 #define RTL8365MB_SDS_OPTION_REG		0x13C1
 
+/* Family D uses the SDS13 indirect window for its MAC6 SerDes.
+ * RTL8365MB_SDS_MISC_REG is at the same register address as on family C
+ * in the vendor RTL8367D API, with the bit layout below.
+ */
+#define RTL8365MB_D_SDS_EXT0_INDEX			13
+#define RTL8365MB_D_FIBER_CFG2_REG			0x13E8
+#define   RTL8365MB_D_FIBER_CFG2_RX_DISABLE_MASK	GENMASK(7, 6)
+#define   RTL8365MB_D_FIBER_CFG2_RX_DISABLE_SDS0	BIT(6)
+#define RTL8365MB_D_SDS_MISC_PA33PC_EN			BIT(11)
+#define RTL8365MB_D_SDS_MISC_PA12PC_EN			BIT(10)
+#define RTL8365MB_D_SDS_MISC_MAC6_SEL_SDS0		BIT(9)
 #define RTL8365MB_D_SDS_MISC_MODE_FIELD_MASK		GENMASK(4, 0)
+#define RTL8365MB_D_SDS_MISC_MODE_SGMII			0x02
+#define RTL8365MB_D_SDS_MISC_MODE_HSGMII		0x12
+#define RTL8365MB_D_SDS_MISC_CFG_MASK			\
+	(RTL8365MB_D_SDS_MISC_PA33PC_EN |		\
+	 RTL8365MB_D_SDS_MISC_PA12PC_EN |		\
+	 RTL8365MB_D_SDS_MISC_MAC6_SEL_SDS0 |		\
+	 RTL8365MB_D_SDS_MISC_MODE_FIELD_MASK)
 /* Shared "disable" encoding for both SDS_MISC's and SDS1_MISC0's
  * 5-bit mode fields.
  */
@@ -731,6 +755,21 @@ static const struct rtl8365mb_jam_tbl_entry rtl8365mb_sds_jam_hsgmii[] = {
 	{ 0x0424, 0xD810 }, { 0x0001, 0x0F80 }, { 0x002E, 0x83F2 },
 };
 
+/* Family D tuning tables from the Realtek vendor port API. */
+static const struct rtl8365mb_jam_tbl_entry rtl8365mb_d_sds_jam_sgmii[] = {
+	{ 0x0427, 0x4E0C }, { 0x0428, 0xAA00 }, { 0x0425, 0x5189 },
+	{ 0x0424, 0x8414 }, { 0x0423, 0x1020 }, { 0x0410, 0x0002 },
+	{ 0x0484, 0x011B }, { 0x0421, 0x8E13 }, { 0x0422, 0x1140 },
+	{ 0x0004, 0x074F },
+};
+
+static const struct rtl8365mb_jam_tbl_entry rtl8365mb_d_sds_jam_hsgmii[] = {
+	{ 0x0427, 0x4E0C }, { 0x0428, 0xAA00 }, { 0x0425, 0x5189 },
+	{ 0x0424, 0x8414 }, { 0x0423, 0x1020 }, { 0x0410, 0x0002 },
+	{ 0x0504, 0x051B }, { 0x0421, 0x8E13 }, { 0x0422, 0x1140 },
+	{ 0x0004, 0x074F },
+};
+
 enum rtl8365mb_phy_interface_mode {
 	RTL8365MB_PHY_INTERFACE_MODE_INVAL = 0,
 	RTL8365MB_PHY_INTERFACE_MODE_INTERNAL = BIT(0),
@@ -943,8 +982,10 @@ struct rtl8365mb_port {
  * @mib_lock: prevent concurrent reads of MIB counters
  * @ports: per-port data
  * @pcs: PCS for the SerDes external interface
- * @sds_supported: SerDes tuning parameters match the chip option, so the
- *                 SerDes interface modes can be advertised
+ * @sds_supported: SerDes interface modes can be advertised: the tuning
+ *                 parameters match the chip option (family C), or the chip
+ *                 is family D, which does not use the option but must
+ *                 describe an SGMII or HSGMII external interface
  *
  * Private data for this driver.
  */
@@ -1380,68 +1421,97 @@ static int rtl8365mb_ext_config_rgmii(struct realtek_priv *priv, int port,
 	return 0;
 }
 
-static int rtl8365mb_sds_write(struct realtek_priv *priv, u16 addr, u16 data)
+static int rtl8365mb_sds_write(struct realtek_priv *priv, u8 index,
+			       u16 addr, u16 data)
 {
 	int ret;
 
-	ret = regmap_write(priv->map, RTL8365MB_SDS_INDACS_DATA_REG, data);
+	/* SDS_INDACS is a shared indirect-access window. Keep DATA, address and
+	 * command together so another access cannot retarget this transaction.
+	 */
+	mutex_lock(&priv->map_lock);
+
+	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_DATA_REG,
+			   data);
 	if (ret)
-		return ret;
+		goto out;
 
-	ret = regmap_write(priv->map, RTL8365MB_SDS_INDACS_ADR_REG, addr);
+	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_ADR_REG,
+			   addr);
 	if (ret)
-		return ret;
+		goto out;
 
 	/* The SerDes indirect access engine completes the command within the
 	 * register write transaction, so there is no need to wait or poll for
 	 * completion before the next access, matching the vendor driver.
 	 */
-	return regmap_write(priv->map, RTL8365MB_SDS_INDACS_CMD_REG,
-			    RTL8365MB_SDS_INDACS_CMD_RUN_MASK |
-			    RTL8365MB_SDS_INDACS_CMD_WR_MASK);
+	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_CMD_REG,
+			   RTL8365MB_SDS_INDACS_CMD_RUN_MASK |
+			   RTL8365MB_SDS_INDACS_CMD_WR_MASK |
+			   FIELD_PREP(RTL8365MB_SDS_INDACS_CMD_INDEX_MASK, index));
+
+out:
+	mutex_unlock(&priv->map_lock);
+
+	return ret;
 }
 
-static int rtl8365mb_sds_read(struct realtek_priv *priv, u16 addr, u16 *data)
+static int rtl8365mb_sds_read(struct realtek_priv *priv, u8 index,
+			      u16 addr, u16 *data)
 {
 	u32 val;
 	int ret;
 
-	ret = regmap_write(priv->map, RTL8365MB_SDS_INDACS_ADR_REG, addr);
+	/* Serialize the complete indirect transaction, as in sds_write(). */
+	mutex_lock(&priv->map_lock);
+
+	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_ADR_REG,
+			   addr);
 	if (ret)
-		return ret;
+		goto out;
 
-	ret = regmap_write(priv->map, RTL8365MB_SDS_INDACS_CMD_REG,
-			   RTL8365MB_SDS_INDACS_CMD_RUN_MASK);
+	ret = regmap_write(priv->map_nolock, RTL8365MB_SDS_INDACS_CMD_REG,
+			   RTL8365MB_SDS_INDACS_CMD_RUN_MASK |
+			   FIELD_PREP(RTL8365MB_SDS_INDACS_CMD_INDEX_MASK,
+				      index));
 	if (ret)
-		return ret;
+		goto out;
 
 	/* Wait for the indirect read to complete: the engine clears the BUSY
 	 * bit once the data register holds the result.
 	 */
-	ret = regmap_read_poll_timeout(priv->map, RTL8365MB_SDS_INDACS_CMD_REG,
+	ret = regmap_read_poll_timeout(priv->map_nolock,
+				       RTL8365MB_SDS_INDACS_CMD_REG,
 				       val,
 				       !(val & RTL8365MB_SDS_INDACS_CMD_BUSY_MASK),
 				       10, 1000);
 	if (ret)
-		return ret;
+		goto out;
 
-	ret = regmap_read(priv->map, RTL8365MB_SDS_INDACS_DATA_REG, &val);
+	ret = regmap_read(priv->map_nolock, RTL8365MB_SDS_INDACS_DATA_REG,
+			  &val);
 	if (ret)
-		return ret;
+		goto out;
 
 	*data = val;
 
-	return 0;
+out:
+	mutex_unlock(&priv->map_lock);
+
+	return ret;
 }
 
-/* The vendor driver selects between two sets of SerDes tuning parameters based
- * on the chip option register. Only the variant for a non-zero option has been
- * tested on real hardware - the RTL8367S parts seen so far all report 1. The
- * variant for option 0 uses different tuning values that cannot be verified,
- * so probe the option once at setup and only advertise the SerDes interface
- * modes when the tuning parameters are known to match, so that an unsupported
- * variant fails at phylink validation time rather than when configuring the
- * link.
+/* Determine whether the SerDes interface modes can be safely advertised.
+ * Family D chips use a fixed SDS13 programming model and unconditionally
+ * support SerDes modes whenever an external SerDes interface is present in
+ * the chip metadata. For family C chips, the vendor driver selects between
+ * two sets of SerDes tuning parameters based on the chip option register.
+ * Only the variant for a non-zero option has been tested on real hardware:
+ * the RTL8367S parts seen so far all report 1. The variant for option 0 uses
+ * different tuning values that cannot be verified, so probe the option once
+ * at setup and only advertise the SerDes interface modes when the tuning
+ * parameters are known to match, so that an unsupported variant fails at
+ * phylink validation time rather than when configuring the link.
  */
 static int rtl8365mb_sds_probe_option(struct realtek_priv *priv)
 {
@@ -1462,6 +1532,10 @@ static int rtl8365mb_sds_probe_option(struct realtek_priv *priv)
 	}
 	if (i == RTL8365MB_MAX_NUM_EXTINTS)
 		return 0;
+	if (rtl8365mb_is_d(priv)) {
+		mb->sds_supported = true;
+		return 0;
+	}
 
 	ret = regmap_write(priv->map, RTL8365MB_SDS_OPTION_ARM_REG,
 			   RTL8365MB_SDS_OPTION_ARM_KEY);
@@ -1496,7 +1570,8 @@ static int rtl8365mb_sds_probe_option(struct realtek_priv *priv)
  * the cap has been observed on hardware. Raise them likewise, to 0x7FFFF
  * (~4.19 Gbps, above the HSGMII line rate). The related HSGMII scheduler
  * line rate register (LINE_RATE_HSG_H, 0x03FA) is already set to its
- * maximum by the family C init jam table.
+ * maximum by the family C init jam table; family D has no init jam table
+ * and leaves 0x03FA at its reset default, matching the vendor RTL8367D API.
  */
 static int rtl8365mb_sds_raise_rate_limits(struct realtek_priv *priv)
 {
@@ -1532,31 +1607,54 @@ static int rtl8365mb_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 	const struct rtl8365mb_jam_tbl_entry *sds_jam;
 	const int id = RTL8365MB_SDS_EXT_INTERFACE_ID;
 	struct rtl8365mb *mb = pcs_to_rtl8365mb(pcs);
-	struct realtek_priv *priv;
+	struct realtek_priv *priv = mb->priv;
 	size_t sds_jam_size;
-	u32 mode;
+	u32 misc_mask;
+	u32 misc_val;
+	u32 sds_mode;
+	u8 sds_index;
+	bool is_d;
 	u16 val;
 	int ret;
 	int i;
 
-	priv = mb->priv;
+	is_d = rtl8365mb_is_d(priv);
 
+	/* Select the appropriate tuning table and SDS mode */
 	if (interface == PHY_INTERFACE_MODE_2500BASEX) {
-		sds_jam = rtl8365mb_sds_jam_hsgmii;
-		sds_jam_size = ARRAY_SIZE(rtl8365mb_sds_jam_hsgmii);
-		mode = RTL8365MB_EXT_PORT_MODE_HSGMII;
+		if (is_d) {
+			sds_jam = rtl8365mb_d_sds_jam_hsgmii;
+			sds_jam_size = ARRAY_SIZE(rtl8365mb_d_sds_jam_hsgmii);
+			sds_mode = RTL8365MB_D_SDS_MISC_MODE_HSGMII;
+		} else {
+			sds_jam = rtl8365mb_sds_jam_hsgmii;
+			sds_jam_size = ARRAY_SIZE(rtl8365mb_sds_jam_hsgmii);
+			sds_mode = RTL8365MB_EXT_PORT_MODE_HSGMII;
+		}
 	} else {
-		sds_jam = rtl8365mb_sds_jam_sgmii;
-		sds_jam_size = ARRAY_SIZE(rtl8365mb_sds_jam_sgmii);
-		mode = RTL8365MB_EXT_PORT_MODE_SGMII;
+		if (is_d) {
+			sds_jam = rtl8365mb_d_sds_jam_sgmii;
+			sds_jam_size = ARRAY_SIZE(rtl8365mb_d_sds_jam_sgmii);
+			sds_mode = RTL8365MB_D_SDS_MISC_MODE_SGMII;
+		} else {
+			sds_jam = rtl8365mb_sds_jam_sgmii;
+			sds_jam_size = ARRAY_SIZE(rtl8365mb_sds_jam_sgmii);
+			sds_mode = RTL8365MB_EXT_PORT_MODE_SGMII;
+		}
 	}
 
+	sds_index = is_d ? RTL8365MB_D_SDS_EXT0_INDEX : 0;
+
 	/* Hold the embedded DW8051 microcontroller in reset and keep it
 	 * disabled. The vendor driver loads firmware into it to manage the
 	 * SerDes link, but the firmware only duplicates work that phylink
 	 * already does: it polls the port status and forces the external
 	 * interface configuration in the very registers this driver manages.
 	 * Letting it run would race with phylink.
+	 *
+	 * The CHIP_RESET (bit 4) and MISC_CFG0 (bit 5) bit definitions
+	 * for the DW8051 reset and enable controls are identical on both
+	 * family C and family D switches in the vendor SDK.
 	 */
 	ret = regmap_update_bits(priv->map, RTL8365MB_CHIP_RESET_REG,
 				 RTL8365MB_CHIP_RESET_DW8051_MASK,
@@ -1579,34 +1677,67 @@ static int rtl8365mb_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 
 	/* Tune the SerDes with vendor-prescribed parameters */
 	for (i = 0; i < sds_jam_size; i++) {
-		ret = rtl8365mb_sds_write(priv, sds_jam[i].reg,
-					  sds_jam[i].val);
+		ret = rtl8365mb_sds_write(priv, sds_index,
+					  sds_jam[i].reg, sds_jam[i].val);
 		if (ret)
 			return ret;
 	}
 
-	/* Mux the SerDes to MAC8 in the requested mode */
+	/* Family-specific post-tuning configuration */
+	if (is_d) {
+		/* The register and field names follow the vendor RTL8367D API,
+		 * whose SDS numbering differs from the SDS13 window used
+		 * here. Bit 6 disables only the optical/fiber RX path (not
+		 * SGMII/2500BASE-X used by MAC6), and as in the vendor
+		 * sequence the whole 2-bit field (bits 7:6) is written, so
+		 * bit 7 is cleared as well.
+		 */
+		ret = regmap_update_bits(priv->map, RTL8365MB_D_FIBER_CFG2_REG,
+					 RTL8365MB_D_FIBER_CFG2_RX_DISABLE_MASK,
+					 RTL8365MB_D_FIBER_CFG2_RX_DISABLE_SDS0);
+		if (ret)
+			return ret;
+
+		misc_mask = RTL8365MB_D_SDS_MISC_CFG_MASK;
+		misc_val  = RTL8365MB_D_SDS_MISC_PA33PC_EN |
+			    RTL8365MB_D_SDS_MISC_PA12PC_EN |
+			    RTL8365MB_D_SDS_MISC_MAC6_SEL_SDS0 | sds_mode;
+	} else {
+		/* Mux the SerDes to MAC8 in the requested mode */
+		misc_mask = RTL8365MB_SDS_MISC_MAC8_SEL_SGMII_MASK |
+			    RTL8365MB_SDS_MISC_MAC8_SEL_HSGMII_MASK;
+		misc_val  = (sds_mode == RTL8365MB_EXT_PORT_MODE_SGMII) ?
+			    RTL8365MB_SDS_MISC_MAC8_SEL_SGMII_MASK :
+			    RTL8365MB_SDS_MISC_MAC8_SEL_HSGMII_MASK;
+	}
+
 	ret = regmap_update_bits(priv->map, RTL8365MB_SDS_MISC_REG,
-				 RTL8365MB_SDS_MISC_MAC8_SEL_SGMII_MASK |
-					 RTL8365MB_SDS_MISC_MAC8_SEL_HSGMII_MASK,
-				 mode == RTL8365MB_EXT_PORT_MODE_SGMII ?
-					 RTL8365MB_SDS_MISC_MAC8_SEL_SGMII_MASK :
-					 RTL8365MB_SDS_MISC_MAC8_SEL_HSGMII_MASK);
+				 misc_mask, misc_val);
 	if (ret)
 		return ret;
 
-	val = mode << RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_OFFSET(id);
-	ret = regmap_update_bits(priv->map,
-				 RTL8365MB_DIGITAL_INTERFACE_SELECT_REG(id),
-				 RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK(id),
-				 val);
-	if (ret)
-		return ret;
+	/* On family D, SDS_MISC selects the SerDes mode. id (1) refers to
+	 * RGMII port 7 on RTL8367S-VB and must not be overwritten. The EXT0
+	 * field of DIGITAL_INTERFACE_SELECT is intentionally not programmed:
+	 * the vendor RTL8367D API programs only the SDS_MISC mode and does
+	 * not write the EXT0 field for the SerDes. The link came up on all
+	 * tested boards.
+	 */
+	if (!is_d) {
+		val = sds_mode << RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_OFFSET(id);
+		ret = regmap_update_bits(priv->map,
+					 RTL8365MB_DIGITAL_INTERFACE_SELECT_REG(id),
+					 RTL8365MB_DIGITAL_INTERFACE_SELECT_MODE_MASK(id),
+					 val);
+		if (ret)
+			return ret;
+	}
 
 	/* Take the SerDes out of reset. The vendor driver does this only
 	 * after the SerDes mux and the interface mode are configured.
 	 */
-	ret = rtl8365mb_sds_write(priv, RTL8365MB_SDS_REG_RESET,
+	ret = rtl8365mb_sds_write(priv, sds_index,
+				  RTL8365MB_SDS_REG_RESET,
 				  RTL8365MB_SDS_RESET_DEASSERT);
 	if (ret)
 		return ret;
@@ -1616,27 +1747,32 @@ static int rtl8365mb_pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 	 * This flushes the FIFOs and ensures a clean state for the link,
 	 * preventing silent drops and CRC errors.
 	 */
-	ret = rtl8365mb_sds_write(priv, RTL8365MB_SDS_REG_BMCR,
+	ret = rtl8365mb_sds_write(priv, sds_index,
+				  RTL8365MB_SDS_REG_BMCR,
 				  RTL8365MB_SDS_BMCR_DPRST_PHASE1);
 	if (ret)
 		return ret;
 
-	ret = rtl8365mb_sds_write(priv, RTL8365MB_SDS_REG_BMCR,
+	ret = rtl8365mb_sds_write(priv, sds_index,
+				  RTL8365MB_SDS_REG_BMCR,
 				  RTL8365MB_SDS_BMCR_DPRST_PHASE2);
 	if (ret)
 		return ret;
 
 	/* Keep SGMII in-band autonegotiation disabled: the link parameters are
-	 * forced from rtl8365mb_pcs_link_up() instead.
+	 * forced from rtl8365mb_pcs_link_up() instead (family C), or from
+	 * mac_link_up() (family D).
 	 */
-	ret = rtl8365mb_sds_read(priv, RTL8365MB_SDS_REG_NWAY, &val);
+	ret = rtl8365mb_sds_read(priv, sds_index,
+				 RTL8365MB_SDS_REG_NWAY, &val);
 	if (ret)
 		return ret;
 
 	val &= ~RTL8365MB_SDS_NWAY_EN_MASK;
 	val |= RTL8365MB_SDS_NWAY_RESTART_MASK;
 
-	return rtl8365mb_sds_write(priv, RTL8365MB_SDS_REG_NWAY, val);
+	return rtl8365mb_sds_write(priv, sds_index,
+				   RTL8365MB_SDS_REG_NWAY, val);
 }
 
 static bool rtl8365mb_interface_is_serdes(phy_interface_t interface)
@@ -1661,18 +1797,27 @@ static void rtl8365mb_pcs_get_state(struct phylink_pcs *pcs,
 {
 	struct rtl8365mb *mb = pcs_to_rtl8365mb(pcs);
 	struct realtek_priv *priv = mb->priv;
+	u8 sds_index = 0;
 	u16 status;
+	bool is_d;
 	u32 val;
 	int ret;
 
-	/* In-band autonegotiation is not implemented, so the link parameters are
-	 * forced from rtl8365mb_pcs_link_up(). The real link state must still be
-	 * read from the SerDes itself: the embedded DW8051 microcontroller that
+	is_d = rtl8365mb_is_d(priv);
+
+	/* In-band autonegotiation is not implemented, so the link parameters
+	 * are forced from rtl8365mb_pcs_link_up() on family C, and from
+	 * mac_link_up() on family D. The real link state must still be read
+	 * from the SerDes itself: the embedded DW8051 microcontroller that
 	 * the vendor firmware uses to poll the SerDes is kept disabled (see
 	 * rtl8365mb_pcs_config()), so the link status register can be read
 	 * directly through the SDS_INDACS window without racing the auto-poll.
 	 */
-	ret = rtl8365mb_sds_read(priv, RTL8365MB_SDS_REG_LINK_STATUS, &status);
+	if (is_d)
+		sds_index = RTL8365MB_D_SDS_EXT0_INDEX;
+
+	ret = rtl8365mb_sds_read(priv, sds_index,
+				 RTL8365MB_SDS_REG_LINK_STATUS, &status);
 	if (ret) {
 		state->link = false;
 		return;
@@ -1683,6 +1828,23 @@ static void rtl8365mb_pcs_get_state(struct phylink_pcs *pcs,
 	if (!state->link)
 		return;
 
+	if (is_d) {
+		if (state->interface == PHY_INTERFACE_MODE_2500BASEX) {
+			state->duplex = DUPLEX_FULL;
+			state->speed = SPEED_2500;
+		} else {
+			/* Keep what phylink passed in, but never report the
+			 * link up with an unknown speed: mac_link_up() cannot
+			 * force the port with it.
+			 */
+			if (state->speed == SPEED_UNKNOWN)
+				state->speed = SPEED_1000;
+			if (state->duplex == DUPLEX_UNKNOWN)
+				state->duplex = DUPLEX_FULL;
+		}
+		return;
+	}
+
 	/* The speed and duplex are forced; read them back from the values
 	 * programmed into the SerDes MISC register.
 	 */
@@ -1724,6 +1886,12 @@ static void rtl8365mb_pcs_link_up(struct phylink_pcs *pcs,
 	u32 r_speed;
 	int ret;
 
+	/* Family D forces the external MAC ability from mac_link_up(); its
+	 * SDS_MISC fields do not share the family C link-force layout.
+	 */
+	if (rtl8365mb_is_d(priv))
+		return;
+
 	/* The speed field has no value for 2.5 Gbps: the rate is determined by
 	 * the HSGMII SerDes configuration, and the vendor driver programs the
 	 * 1 Gbps value here.
@@ -1986,10 +2154,17 @@ static void rtl8365mb_phylink_get_caps(struct dsa_switch *ds, int port,
 	}
 
 	if (extint->supported_interfaces & RTL8365MB_PHY_INTERFACE_MODE_SGMII &&
-	    mb->sds_supported)
+	    mb->sds_supported) {
 		__set_bit(PHY_INTERFACE_MODE_SGMII,
 			  config->supported_interfaces);
 
+		/* The SerDes rate is not programmed for 10 and 100 Mbit/s on
+		 * family D, see rtl8365mb_pcs_link_up().
+		 */
+		if (rtl8365mb_is_d(priv))
+			config->mac_capabilities &= ~(MAC_10 | MAC_100);
+	}
+
 	if (extint->supported_interfaces & RTL8365MB_PHY_INTERFACE_MODE_HSGMII &&
 	    mb->sds_supported) {
 		__set_bit(PHY_INTERFACE_MODE_2500BASEX,
@@ -2068,7 +2243,7 @@ static void rtl8365mb_phylink_mac_link_down(struct phylink_config *config,
 	/* phylink has no pcs_link_down callback, so on the SerDes path only the
 	 * MAC external interface force is reset here. Clearing the MAC force is
 	 * enough to bring the link down; the SerDes keeps presenting its last
-	 * forced state until the next pcs_link_up() reprograms it.
+	 * forced state (family C) until the next pcs_link_up() reprograms it.
 	 */
 	if (phy_interface_mode_is_rgmii(interface) ||
 	    rtl8365mb_interface_is_serdes(interface)) {
@@ -2103,9 +2278,11 @@ static void rtl8365mb_phylink_mac_link_up(struct phylink_config *config,
 	p = &mb->ports[port];
 	schedule_delayed_work(&p->mib_work, 0);
 
-	/* The SerDes forced link state is programmed by the PCS in
+	/* On family C the SerDes forced link state is programmed by the PCS in
 	 * rtl8365mb_pcs_link_up(); here only the MAC external interface force
-	 * is configured, for both RGMII and SerDes.
+	 * is configured. On family D pcs_link_up() does nothing, and the MAC
+	 * external interface force is the only forced link state, for both
+	 * RGMII and SerDes.
 	 */
 	if (phy_interface_mode_is_rgmii(interface) ||
 	    rtl8365mb_interface_is_serdes(interface)) {
@@ -2118,18 +2295,25 @@ static void rtl8365mb_phylink_mac_link_up(struct phylink_config *config,
 			return;
 		}
 
-		/* The SerDes has its own pause enables; program them from
-		 * the resolved pause modes, as the vendor driver does when
-		 * forcing the link on a SerDes external interface. These
-		 * bits, not the MAC force pause bits, gate pause on the
-		 * SerDes external interface: flow control testing shows
-		 * that pause frames are only emitted with the SerDes TXFC
-		 * bit set, while the MAC force pause bits alone have no
-		 * effect on this port. This is done here rather than in
-		 * rtl8365mb_pcs_link_up() because pcs_link_up() carries no
-		 * pause information.
+		/* Family C: the SerDes has its own pause enables; program
+		 * them from the resolved pause modes, as the vendor driver
+		 * does when forcing the link on a SerDes external
+		 * interface. These bits, not the MAC force pause bits, gate
+		 * pause on the SerDes external interface: flow control
+		 * testing shows that pause frames are only emitted with the
+		 * SerDes TXFC bit set, while the MAC force pause bits alone
+		 * have no effect on this port. This is done here rather
+		 * than in rtl8365mb_pcs_link_up() because pcs_link_up()
+		 * carries no pause information. On family D the vendor
+		 * RTL8367D API controls pause only through the MAC force
+		 * register (TXPAUSE/RXPAUSE, set by
+		 * rtl8365mb_d_ext_config_forcemode()), and SDS_MISC has no
+		 * TXFC/RXFC bits, so the SerDes pause enables of family C are
+		 * not used. Whether the SerDes port sends pause frames has
+		 * not been tested.
 		 */
-		if (rtl8365mb_interface_is_serdes(interface)) {
+		if (rtl8365mb_interface_is_serdes(interface) &&
+		    !rtl8365mb_is_d(priv)) {
 			u32 val = 0;
 
 			if (tx_pause)
--
2.53.0

