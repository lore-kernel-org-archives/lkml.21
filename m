Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996036;
	b=GmDnht8u8r4F2nI9X1MBNRW1N39V64CYtercRFnSBDq6HJkjcRmajQJQYxUu3BD/AIUb
	 eG8UyrzIMnZxCSl0tS9x35G/72vnZOmGg486uXT7vbJjGTbT69dYgNBgx5Swtv1nsjb2R
	 uFODk/lvbGy686o3KJBZQdGWAxrLAvqumNgNwdC5avHAT5qxKNWmUXwlSgjRrhStJMm/O
	 Ih6U7Ve7KHleJc1lopov4LxohLReKE01Por4O4TvB4hEbVw0RFhHVTT7xV6qJ53yjmuHb
	 zgh5qlh2i0jeWWX/buvMQQH1Ke+GbNp7p3bun14ys7c+22euvWRhWXj97kCB7UJfPtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996036;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=ZwMeKwt7eLPHCxCKrPcplIDOpZwCg+bgwtOiHRdMADA=;
	b=DokDjid4oI4GQDyyLSVQqpsW875gGkkViBd0+2flzFOvXU5W6JLEKABk9ospyxNE2ObB
	 iSRA/Loj1OuZvqhafWtQ+967SFzPnO4HEAPCysqdu8DU1Ox8/FwpQH2AT7ik4CH+PVNNj
	 DDpHcXAKy8dMUuiEQZ5cR53F0/BtsVEZnjsSrAY/9f9+wnRJ09hl9Ea/rx8ZzoguMYoRG
	 O/rRHox0FEQlslcjzTezQRJWemSKs338rI+HbQdOB0JqGpTc8vbhIsQZCc5equhqGL3eC
	 QkXpO8sfF0bAyoi+E97WPdLwILnULTvvYnIUNbCxmljxGkj1JcFmDJBaEB8QugCZlwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jonasjelonek.de;
	spf=pass smtp.mailfrom=jonasjelonek.de;
	dkim=pass header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=vN3DuYRb;
	arc=none smtp.remote-ip=212.227.126.130
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041DA606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 041DA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jonasjelonek.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jonasjelonek.de header.i=jonas@jonasjelonek.de header.a=rsa-sha256 header.s=s1-ionos header.b=vN3DuYRb
DKIM2-Signature:  i=1; m=1; t=1795996034;
 mf=PGpvbmFzQGpvbmFzamVsb25lay5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=jonasjelonek.de;
 s=s1-ionos:rsa-sha256:s91CGDV8oHu47DgNPE9NAb2TstDw
   hby/KODax6NCdgPMK6bBD1Nyrj3qYGwdEle3pWqHIgUuaxQ7VCK3nyTaDOfy+jK78t2FLN3gkF/
   h2V6ExGe4tYx3Iv5Xbly3+ryf0cF1qVUJK6JmF5KCwkPKTzYleld91GPTkqiGgzvZTsSETGVWk+
   dWDwwMyc0OpJ9xnm3FNq1LWW5CQpTr9dPLyZ3z14fDkuM6zp1wCRI+ZQo6YmKHHL1dS9Z0du7uG
   DjHr6cNGA+BwxOZ9KGkK3dbcKveZ5HNLaxbiudskrp5bWtydCKINNmfwDQ31E6nPBngjAdFvp0E
   VcDK3Z4nbw5cRA==;
Message-Instance:  m=1;
 h=sha256:
   vKiUHqBIloQ7ZMfnlnSMez+/tZ3kcvU+seFeToG/ZB0=:
   BLH7o0EdqFKWxczif7S68FrB8gY96IeIjIMPeC+s4Ms=,
  sha512:
   +xRpptTrXqk1RYVy0SLIKlF8oinXFNM2EMVCmIXtsZYBLTM5SQ5oCHF/dJ7vMrzgo0RLvIf6n6JSuK7EIEXXgQ==:
   JmomNUVtDSsRqR/pWn/o1zppqZG1vlusV7lM7yk8n8xdkC24DFhBmGTXrlnzlTcHu5a7Pe5LbZxSVD0PN+FXOw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jonasjelonek.de;
	s=s1-ionos; t=1795996030; x=1796600830; i=jonas@jonasjelonek.de;
	bh=ZwMeKwt7eLPHCxCKrPcplIDOpZwCg+bgwtOiHRdMADA=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=vN3DuYRb+unNV4pBGsMOSpqRpxWuGtJ0SizmlRSy+Uu2lKNv+S7tV1qUQDY7fugZ
	 g+symN1H3e2H1WzY7wXI8Oj4XcctYfOJcri8adGb4pfRDhr/8KZyNgq9GioPFbNRI
	 sN57wDsT+fNw+jD9UpOOH2/shaFyC0ULDpaOhPOldHZANxJ145uA5PNyVSRkiFrWk
	 cKDKiI0zdDuAtUKxsPgHQIUPEF5ieIDxdsDU48YGzq+i/2d7sq2NenrVU9Rv5wp34
	 X5QqhiwEg6vHZpRQi0u8PdbOSudYKeQKhWnvTbY+cMyvgYehTzN5Q/T/dpHFCbtHb
	 5Df6QCjm5f2fs4bocg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue011
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1MY5s5-1xzbFb2J13-00QiGo; Mon, 30
 Nov 2026 00:47:10 +0100
From: Jonas Jelonek <jonas@jonasjelonek.de>
To: Oleksij Rempel <o.rempel@pengutronix.de>,
	Kory Maincent <kory.maincent@bootlin.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	netdev@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	Russell Senior <russell@personaltelco.net>,
	Jonas Jelonek <jonas@jonasjelonek.de>
Subject: [PATCH net] net: pse-pd: realtek-pse-mcu: ensure MCU does dynamic power management
Date: Sun, 29 Nov 2026 23:46:35 +0000
Message-ID: <20261129234635.3357243-1-jonas@jonasjelonek.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:HYpSU0xKgVq0RniCLSWoDX8lsTpVwFMeRN0F4hyKyvTUDGBagIs
 jpEnLu9KWCWkuKfzOuo2EmHX0I0H73V300eLAllQPuCzDLzNw3Wd/urL8kizI4ixP6aO1ZX
 0mK79fwWF7Kb4gdaSJ+9v+DcddA4Sj4vdyC6tGHPrYkNxSS8RIHE+sCtrwpkjiaeR9nrpWs
 9w2ye0yktSI7SCpWrJHpg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:F70Ow4MOhlo=;U+TMyw7q/+o+kLoxwSDu+jqBtKr
 MLVVtLHni+Icd0aXOjKFCv4+ilEY/1qGBthT171w4J4RYrug70XCmFGGB7dwsTFARNOVRljzS
 dKSo7Hzf59ROwfNGdXVH7EjQEl8c7bapYirGMy67l9lvPZjRKvhWC9ZMRVFjFtaN+pJlQtvVn
 MgxiNv/J6H/njf3EryxIlNnn4eG6U5w0tcp3YM7N291Kh/ZefAZDCZBmR+G2TmpJyy2q3BLOc
 DA4K0Mz38z0NUE9lq20XkLGnjKrHNFq266UHv5n2y5saTgCQ9wwtgKtWk9XfCbWJFiu8tZjpj
 cjxjhVzh6otx1JkdNQmbOBLMU7Yh9sP2ROIHYi1i4mhtoELKA9cE466t1U2C36HVbq3k8Ykgl
 2RnVK9Ma58aqnuJP5Pbpie02XljqedIjmIgbNQX9bLhQtrl7FqVBIeAI9vvSetKq+5M3W0s2d
 E5r+Avj5mt6ePImHIk4E5yDU8XwcHSnDK2Y5potxs79HfU4MeEL0RuOV6MzlCgJ/RtgVngZ2K
 EbMaY3KAWECxPUvTYzJ8pz3v+DO15dKD7emtV2X+N3ke+8n+fu8fbHdw5I2oRf3r5WqlNpOGK
 Y6+Ksv1QVqhUOqIlSAj00SS/3JaPPUsZAvR0ApamdAP/193pQ/nkkstpcsfSctDuk2uSdbrMr
 mAdYH4CaXwuKoCpj2qpXMrU7NdMppRzPcCUpr8kshKB7vr0i3ROuNp2hEmVej51CyIIcBCHCz
 Uc7oEkNVZxr6fsQFBOV30L7Plu0jTLqvi6VYHykC7MKS4je/ZVRmG0rwtvTHZ6KMJ8ULdK9XL
 Rz4JfeFTCG0FGKLhNasvN95KDG/fNig25LuMFvEeI9ZXTBgsU+ecM/3azvSpjf2KgUvFlLiSX
 8DseAUo4ayL19EYSOzqH8pF6IFPr92SnPrcZzufyF6Iu71dRf0lF9eNAs4w1HidAwvxl9+Pey
 syZeHUjJGbUodryhuc4KEiwvW4LAiJiIhRHILCdXlMYBXDlzKGw3MKGBhhLmARCtimqR6ivRV
 KGqpVLyVtouZhKuB90pQ2TlUy95YLU3aigALGuizSvhNjjkrwZeAvjeNmRYpUOiettuUX3rOM
 8Be8pj0xj/3T0ToTTUL1xD+hbqWDJ+LdR+T3D56RDixYScnyK4kCTQfX/Ea8cpBUw6dZzjo+4
 K3lPl+uS0dwMLTiHuFEHTKEKZ/hfW37JVAtqJSDVbWVzNUXwS3lHaDPt4hrJMNmOwU9jWsXxE
 64h1M0mgq4OiJxKAfZ1Hp+6QYTG6CLMPrbTNMzvydsc/aCmv0sTMRMhp+8m0LO+Om0JkR4g2x
 eVFJzh3fKr1ZQAe8N/AJB921KHn8ObEL41a45oZFHGHwfXnHtmE5Tdfk3WeHlWhz4xwm+hr7r
 PyipQKFDzCn/5ySER5Ya5swormK7eFAQbmYE+Q1r2tR8NRBsisdWZ4p1ze2KxB25CCiqMHHQ8
 jjVcj6aq86fPSTyBxPIWqkGakzwkmSHom7H/BxQjVLF0pZEgJX9kXFRXcnwEwiy+zY8R+zmCc
 gGWDsLqhPRv/DfEN9gE8Ba7McOMJI0pbEijHEu72mTfxnD6Hu7+Zv+oNMqcDpy0uUllBDPcz7
 ObUL4HuiLrAC9b0Ehndpvjl6B4D9N8tDOXBVKDW/BxV+fdk2GSgflFUMc2gOhLZ7HHmvkBC0U
 WFBud9brDWbRSq5ACNaThTT986tLQGWqer/8zttkuoWFbfHDQIpPIb1mAztdFzGBzjDJ8fXMU
 0j4P4q9dNke2s2yNp0hvvvfrqbpkhDX0sO+IsSsVDD6MTnUHj/I4VFhzoJ0qyQCKtNncHs23I
 /AC6HV0x4hcTpLPtxgX7mQgCdIL3I0Z3TkdrW17gJmDyt6wqiUsq11PG9Ytv8H7F7KvyRUSx0
 /CcvLAV69knRIULd7MZoMwA+fKlfunfK2WV4Bm8PtmbLGONqLPwIrkroLNhaOC7gWt4fgWcOg
 QTuy8B/TW9l6TpMcBwqprzDb6l5ZG02gdRoIO215cplO+RfDgzmqmv0b0Ui39IBA9YV33TimK
 vY1sU6CS3e8d2bm9NEkQKzp3Xgv6MoRO4iBLQlBatrzcQSqoFCmm9rdff7Ju4a9A+R9lKqKSt
 Je00KJjnG7mViHWYu1zOxmAAQZOvO7J0aGBzrCGCpd2k1d94TCmLHzMIpEK+4Ssh6A9ScnABg
 ei5VoxxJ33bSqsoAShJUInHcNhpvl+saAbUMeYko56ZcxSvHS82/Vk38cvvWLw149gwmO48K+
 IVJJp/THVyPpET3QglItAPg1KP5sZbkmxEOyh5S3kGaZrL2XQrD3LQcb+HREg8+qs/k5PkGbw
 coTYngoKiLULQA8tOZOFoRejPgalIiUAaGjD32v4jczcBcYBNMo+YMU/ij6tJAw35SqBZiexE
 wqnRNjqd7tyDcpQeNcvobskFPtbN/4Jm2orZxnryquMfZTaJQdev4pUSAp21t5mOXGQ3745Bo
 fsvwClFMnUsZFUbPgcjN+zJXxQ3NvGmaVi5YK8f1cgv4Nw6eFtdck+W3l5SVfiIkbtlZr27mn
 MPZST2Hlm4D9Id9CzOv6HuRIYlrJe3zKasc65NVql+7yQ+96LJh0pHin5XcP+2aD/AZs13Mjb
 w+e//I7lxSyN28slRHIAFitWXpseMNKuIE3MeL9fbEhzRJFhKqRTvOBKzKbW5jxZYTZR+chMt
 n/0rk4Vf36Evogt1ZmKlzA4cy4GkX6eYxmKUdKtVReZj4iMFAwBH0YTVeO+ksnjyg03LFIJ+i
 bPGhYUftXZVBbWiEwaMPYCSvfOjB6QLGJMgv4qQTz9mYJFw8OD/E7ZrK9ZQ4KkG/Ewlv3sULe
 5RG79td8/77hGqCiServGb4ZdNSQ==

From: Russell Senior <russell@personaltelco.net>

The MCU may have any power management mode configuration by default
but the driver should ensure that the MCU performs dynamic power
management with priorities as advertised. On certain devices, the
default MCU configuration ships with another default, possibly
preventing any power delivery.

Both protocol generations define the mode-setting command, and no
firmware lacking it is known. Fail probe if the command fails rather
than register a controller advertising dynamic power management without
having established that policy in the MCU.

Select the mode before deasserting the hardware port gate, so a failure
to establish the management policy does not ungate the ports.

Fixes: 44566e614d84 ("net: pse-pd: add Realtek PSE MCU core")
Signed-off-by: Russell Senior <russell@personaltelco.net>
[jonas@jonasjelonek.de: adjust commit message, macro naming and comment;
 shorten command and helper names to "mgmt"; change error handling; select
 the mode before ungating ports; set dynamic mode with priorities directly
 in the helper]
Signed-off-by: Jonas Jelonek <jonas@jonasjelonek.de>
=2D--
 drivers/net/pse-pd/realtek-pse-mcu-core.c | 36 +++++++++++++++++++++--
 1 file changed, 34 insertions(+), 2 deletions(-)

diff --git a/drivers/net/pse-pd/realtek-pse-mcu-core.c b/drivers/net/pse-p=
d/realtek-pse-mcu-core.c
index c70b09ca2012..e382045932e9 100644
=2D-- a/drivers/net/pse-pd/realtek-pse-mcu-core.c
+++ b/drivers/net/pse-pd/realtek-pse-mcu-core.c
@@ -68,10 +68,14 @@
 /* Nominal PSE rail; 802.3at/bt operating range. */
 #define RTPSE_MCU_PSE_VOLTAGE_UV		54000000
=20
+/* RTPSE_MCU_CMD_SET_POWER_MGMT_MODE values */
+#define RTPSE_MCU_POWER_MGMT_DYNAMIC_PRIO	0x02	/* dynamic, with port prio=
rity */
+
 enum rtpse_mcu_cmd {
 	RTPSE_MCU_CMD_SET_GLOBAL_STATE,
 	RTPSE_MCU_CMD_GET_SYSTEM_INFO,
 	RTPSE_MCU_CMD_GET_EXT_CONFIG,
+	RTPSE_MCU_CMD_SET_POWER_MGMT_MODE,
=20
 	RTPSE_MCU_CMD_PORT_ENABLE,
 	RTPSE_MCU_CMD_PORT_SET_POWER_LIMIT_TYPE,
@@ -369,6 +373,26 @@ static int rtpse_mcu_set_global_state(struct rtpse_mc=
u_ctrl *pse, bool enable)
 	return (resp.payload[0] =3D=3D 0x0) ? 0 : -EIO;
 }
=20
+static int rtpse_mcu_set_power_mgmt_mode(struct rtpse_mcu_ctrl *pse)
+{
+	struct rtpse_mcu_msg req, resp;
+	const struct rtpse_mcu_opcode *opc;
+	int ret;
+
+	opc =3D &pse->dialect->opcode[RTPSE_MCU_CMD_SET_POWER_MGMT_MODE];
+	if (!opc->valid)
+		return -EOPNOTSUPP;
+
+	rtpse_mcu_msg_init(&req, opc->op);
+	req.payload[0] =3D RTPSE_MCU_POWER_MGMT_DYNAMIC_PRIO;
+
+	ret =3D rtpse_mcu_do_xfer(pse, &req, &resp);
+	if (ret)
+		return ret;
+
+	return (resp.payload[0] =3D=3D 0x0) ? 0 : -EIO;
+}
+
 /* Port operations */
=20
 static int rtpse_mcu_port_get_status(struct rtpse_mcu_ctrl *pse, unsigned=
 int port,
@@ -826,10 +850,16 @@ int rtpse_mcu_register(struct rtpse_mcu_ctrl *pse)
 	if (ret)
 		return ret;
=20
+	/* ensure the MCU does dynamic power management with priorities */
+	ret =3D rtpse_mcu_set_power_mgmt_mode(pse);
+	if (ret)
+		return dev_err_probe(pse->dev, ret,
+				     "failed to set power management mode\n");
+
 	/*
 	 * Some boards gate all ports through a hardware line; deassert it only
-	 * after the MCU is confirmed, so a discover failure never ungates the
-	 * ports. It is then left to the MCU - not re-gated on unbind or a later
+	 * after discovery and management-mode selection succeed.
+	 * It is then left to the MCU - not re-gated on unbind or a later
 	 * probe error - so a driver reload doesn't black out PoE.
 	 */
 	gpiod =3D devm_gpiod_get_optional(pse->dev, "disable-ports", GPIOD_OUT_L=
OW);
@@ -944,6 +974,7 @@ static const struct rtpse_mcu_dialect rtpse_mcu_dialec=
t_gen2 =3D {
 		[RTPSE_MCU_CMD_SET_GLOBAL_STATE]	=3D RTPSE_MCU_OP(0x00),
 		[RTPSE_MCU_CMD_GET_SYSTEM_INFO]		=3D RTPSE_MCU_OP(0x40),
 		[RTPSE_MCU_CMD_GET_EXT_CONFIG]		=3D RTPSE_MCU_OP(0x4a),
+		[RTPSE_MCU_CMD_SET_POWER_MGMT_MODE]	=3D RTPSE_MCU_OP(0x10),
=20
 		[RTPSE_MCU_CMD_PORT_ENABLE]		=3D RTPSE_MCU_OP(0x01),
 		[RTPSE_MCU_CMD_PORT_SET_POWER_LIMIT_TYPE] =3D RTPSE_MCU_OP(0x12),
@@ -964,6 +995,7 @@ static const struct rtpse_mcu_dialect rtpse_mcu_dialec=
t_gen1 =3D {
 	.opcode =3D {
 		[RTPSE_MCU_CMD_GET_SYSTEM_INFO]		=3D RTPSE_MCU_OP(0x20),
 		[RTPSE_MCU_CMD_GET_EXT_CONFIG]		=3D RTPSE_MCU_OP(0x2b),
+		[RTPSE_MCU_CMD_SET_POWER_MGMT_MODE]	=3D RTPSE_MCU_OP(0x17),
=20
 		[RTPSE_MCU_CMD_PORT_ENABLE]		=3D RTPSE_MCU_OP(0x00),
 		[RTPSE_MCU_CMD_PORT_SET_POWER_LIMIT_TYPE] =3D RTPSE_MCU_OP(0x15),

base-commit: fad0d57b12f6979bc0127f0a4f704c6d7177ca78
=2D-=20
2.53.0

