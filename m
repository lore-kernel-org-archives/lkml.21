Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263876;
	b=b1pAiW8Vggqnv0B497jnukn1KNY/FkrVfe7ftv6UliWWgIzrpL25WaAf62Ko7jaesgJt
	 xEschQwYsFjsLFpjR1RflZiOUTGCy7vzfVlT/Zp5afkG4a9aCp+ZXBHSiYivBnZfNpRY7
	 Z8iWcNZUa9byFQPehB+wC1u5IvmHgt/8Sp+O0Iz/C1TSWmT59YUIbghCBRvmMDRmpNvaq
	 twJrOJ1f8iWggd44FNhFssmzHS6t0Zj6P0VLUdvZqcSOdhLdsaJKQxire2N1rv37hG2E0
	 Q4bpG/1thSOI9v7FK8FAm9qknVYM0UsJqipf2e6YvUNdeQv5PgcDXGM6cyrycFZ5Jyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263876;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=;
	b=bL7CrsX5UMBn0FaQDbsuJ00h2OHFJq9HyQmL7T3+9V5Du0R04v8eZ3pnDZf3L1w3jOYu
	 boDHX9fUZPgB/UnykXjUSVq12VHz55I0/lbaBOCTOUuFgCPNRNBiya9LA9kqjSyTF91rC
	 3QASWZ+Cz923WCxloVSSS/eB99GJNrx16dRs/XzSPAL9nJvQ/URnRHYMH2l1w4OUECwL4
	 V6Vwcy89ksXQnkVxCVC37uM++E0Z1E4RuGy+2gEEf6WbbAEuf2Sc7yKb483/IEp/50Oaz
	 Qr2YmlM+ghP3jpnFZFFex3K2F/nd1meMXjJFk8udgurNRS2/lunIbI8vVFYJNe2cRZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=NVugJFYV;
	arc=none smtp.remote-ip=66.163.184.199
Received: from sonic301-30.consmr.mail.ne1.yahoo.com (sonic301-30.consmr.mail.ne1.yahoo.com [66.163.184.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBC22606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:11:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBC22606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=NVugJFYV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263875; bh=ALb/jG+qVCgMB8NrnWRonWHBRE5KXqa/tbIFS14gWIo=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=NVugJFYVQ9la1K8TSDWxw/H7VVKz6JdGlCVId2kuT69lRuCEp1uh70yriUPTcyLKlNq0RsJpSBfe6Twk2XevIaiNjTgYj1BGQoqRZce2dSyw8Fhmqu295WQ6+V7l+4kATwObqyn4oC8u0LiLd/jKEMyiY+oIUr29V0NGKupFNjpGbmAeozojwAVz+xolZz1Gmwp3w7GQmi2aMM4FvqjcXrujKl/hl7kQSKh1U/Tq8f7p3Ge1/8A45W5IqdHGfv7dFIzpLCORf9BCeHy4tyR0BYq/2V4TZ/hQMwYql6SqafPAuTmcDwFwlyqrzFje9aO54yq0JSqh7L1Ofeqq1ZjOuQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263875; bh=dkgratLBXq5lenmXEAgg6+WTVZXH6yu7aLm7os/RKDc=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=l6PRPpoEsk2wR3AxNDCCsdpRAWPuwXb3SPp1p5y6IHDXrHTD55lmb0UgkHzdogQQNKIobHsk9i+aRU+AEZIwuxd37EAvO3ZWOpd2//7ZJmgrcBRtVn+mwYdrWpQBmn74EuyEF+RvDHHAzTcX3W/kfcKwn/sOdy5J4noHV1aHqd4WGvuwLK+gX3VNuuY/LUW253s0oqnGyOIXfQqMYGmG0UiQcXqMm7WYIjr2YleZuyWgQRDQQZgjwN8S3egRgqwC2ZrKbxlty/PTwzCtzwvybnHuedFnxFOKeTvAsfkGb/4OIw2Nueu4OPWCPxVGd1kz390OSO1HU5MWc64j6NpbHg==
X-YMail-OSG: 6wVz2rUVM1nwRSMWcZTOmLgVYhOAU5DUoAFi5iQ.5W1DoMGNH4pePVw1t8uGyI8
 ya8EGqXT4zH7OoI_QGZOfPhAaC2VrNrGwMknS3PbIyRAQhrlvyw.Skg14lFXjY75YyTvdRSdBzJM
 U.aqFf7k8tOwbQ.0PH.P.PbrVaBBpOjSH3pEId_3Pv2J8ad2BRvv5pNIDLXD3w077IzRf.EnLNvi
 sKffjUjAp9.7kAbWDX4.QKtIY9L34BG3VMPA.ttEH8OtLYY3ljDBy3Iy9VdpTaNy8lWVRWcQ0GYF
 cPhtJ17l__cfwL0FXKeO2QOfLuGd2JXZNktpdSCEaD2eQS7CpqOY2Sz3dOngk0oRAjTrFMJZubjC
 tZsBZr0JzAJu9QVJm9TVgt_.DlVGxvtLkPYVE8FLylex3DUSLWiB6cySVU1UGcV5PJ0PjqDob_qh
 zzzizMWmjufiTTJG5YUZc90JXpulqAYxveh8fm.V8h2xkRB.Dv3LOM2KJORcLDNGesGSMAXmLpy1
 Vnccniz501sVZZ7iza_S56lDOZkUBh1Xl82O22jRhLkzg3ESf0yUmzDj7gtXsebm6ULrgJq8QX7Y
 i4mWf4FkqGdWDpiXPR6hPpcCIj7sgD3T1AkMhLTPwWMhWkUiTZj59hChEBrCxQ0jSO1XbMprNfsz
 A6wqBcfE9NWkb9.uVLx9vphkuAJPrTI5l3JT33tZwgJ9Jzv.eJtIIMjQ2Kha1bculmjM9B9Pqi9f
 URqmu0zZtvCn7C8CTzX6l0ZkQDpVfXDfNiI7zEAOGB6t3UuNzdXo6BWwTRF2WTkVd26tQYeBdyx5
 OeA_nUG1y1nJZcl_zBIPvydjT5k.vczNMpkIS0Nuec34zBpT3jUZ3neD2_FQSf9EjhoG_jlzj.Wf
 zaCzbrEFMD4zmKl6bArk1y8N.qGTyz1a_eHHFYNww2sjQvrBgVlX5m0TWHGm3EtoFOB17gLG4Uvk
 CQgjJ8_KPMJLMnpVl7xAKkrzxMcGaSLLpfEv3wEdOVqn_WO_hQd6W_iKREs8Dlr5mh2VZCmRQjUa
 irfCMA437k5g6Pf0euHhbA.v4CrQ8haui7F.Rd2WINJUPJLAcPyJ3OJwqU4yY2ltRe5eGJSQzKYe
 F1o26vTFWYTRcW0AgPSwf5BlJaLM8WwpzXUfD.JnvBtsl9T4WX1rc8HjeRlK0Y9qcwWlV7J_QIN.
 LdjRwHmpbnjtlRslmJ4A9KiyW8zeii6iKe8cprWYEKumhMfOeYOxiAXazJLIpuKF8lfHka_sksSA
 p24Q7K9HlUlXQId6FuXELBHZWlGEN5gY2LeIl0IK6kFoGFaphax5PVta8wD8ilfcAUFBHKwtX2Mv
 dBrgHUY02791ztm4YWHpSj.bhKbSM.E6qSWfcIRzFrA4uC5Lm6F9ADnU8Cky9ph1firrWD4Q0oxO
 SpDOTKGoZMYaijNcymBT6fjm9WNXl40McGby7f.GNYnSAG1kKpgLYf5ach621llJ7tNRJQ5C5PVQ
 h9lSh3D8LwjjY1Q4mOhU0IObvCMiW4xpwrLroiKRlZ9mzhof3AhplRoJghe4FcKVpijPpyw2MwWR
 AeicznIL_KHcmXLR9wKc.FiP3r0KAzcjSdySRh6WoOfVTnIG4QY37cgS_doletqF44FHXspr45QE
 nx3z2VZA30TaCee6M0eP4lDWw1kxqxuLNDUrRhYaa98_aVCtAmBFR51tjBIgl5EPOdvgQR8GGpKa
 KJSdTIt3anReeR3osg61e5IAV4Y_BNwzgizKtDyQ6mrbVFiaSWnuBnXoBVkzDf5BvSh9j18oMHao
 wn9BeByfmRAYXWO0pGiUXzdH4GhMonHeE0Q9fWhakRAO2NjV12B11YvlOTx8iAPFFxLldUZYhnni
 3vMMdA_5nEd5D7vx6wMT0eOSYbZntQbHyIm6CY9HKak9t1eXw2qgTgyUhGkUq9vjM7KdMgfaDfiZ
 T8E3iVcGpqdjEXv5MqJE2V5He7YaWPr9JJkoMVOQp7VXs2u15Pe0K3JvcbJ4Fcw3VIfv6rPVOl2V
 CIZYegw8vz2ZCjnfzxUHrfVxDS05p2o9ioWGZSC6L2rwvnE1Sj8BHXa9zhyNJ.FvQlFVNEdUHXFG
 DSSKkyMQ9dt3DRzMwgp9ry9b_63PBXBo0HdVxBOoWruusB3uPcnI6YeBMJ_cpKpbk1tRU2_sM22T
 kUbVdLsvjm5S14onBBzttQeKAvQ9IAZElnvT245SyCo6FwKu0WLQ3_6YFryH3yZaR08brEO2VaAX
 nTQ8UZdsjqR69rWNepCm.JZiMbG7VbbYbQio0hHPNcFksWGOsXbTbeK_1c6D2Li6TPxm4alkZGXj
 NPoP2tw7ZzEk7Ubei2Vk.FEfkYjMXxs96zu0-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 43c023a5-27f0-4149-89cc-11bf9d4d5fdb
Received: from sonic.gate.mail.ne1.yahoo.com by sonic301.consmr.mail.ne1.yahoo.com with HTTP; Thu, 3 Dec 2026 02:11:15 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8763db0375a975c1c174d03f1599c151;
          Thu, 03 Dec 2026 02:11:11 +0000 (UTC)
Message-ID: <6017e266-7a46-4309-b0a9-1e02a768930b@yahoo.com>
Date: Thu, 3 Dec 2026 03:11:07 +0100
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
Subject: [PATCH net-next v19 04/15] net: dsa: realtek: rtl8365mb: set speed
 for family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
Content-Language: pl
In-Reply-To: <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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

