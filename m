Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964851;
	b=LAx4vqMGFxAsgMDyLkb9dBKJHc16EjWP9Wg58SnD7O6yhUnHVo+KuncpBhCdgJT3vtYi
	 +hEWRohy+JjHILB37+FaOp10HVu8a+nQhy0JW7iKBy3j02T1Cq2GcttUYWkdGq9LOhNdp
	 Go0t24Um4tmLgiR4Dt++F++trbaMn2LjKZn0OpMdhAUNRpufrT/9XDL3H6w7znaTPX0PX
	 tDkPfgIfpmDCwyD1J/mXHJSeTXp6l3dIf//6xBrrKzRCVYecd568yoiYiwLMkLYmdTVq7
	 gPyaYqBplXZeeP8ArvpH7TFcRNH7BLfILKleKqfWxTn1Ijhh/8BcXQAZdeUfteY8Vqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964851;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=H3vPWCdmzXLao8mp2yXLoc6i4oAJCfIzVo83Lxj1uL4=;
	b=TdG4sH1iOmq9rPcav/pHXLAuGAm7aVXJLl3nXiPwBB6PiaaYbuel0lge9QdgftRpHg8G
	 n88G5v3ILjm9XmuQ3ZEHjxILoz0YqjyLcPHlKX4T4+f7bUweBLcKdBTpSwDLExafYLvBS
	 6jg0RH7skP6maOPQCcZ3syUWl7+frtug8t3xN6gUc6QdjBxu/Iis1JGusZ4L2e7xZhLkm
	 xBA4n/IJDyUgoRcQPKEOD95OAXNMkcDhA/lnxv+ujjFVkwHKnsNVNeH95ojNhldgFfQ7Z
	 G2dSTO0OIXJoG3g/ocgi1mgkIXnYOvTh9LdWvFCxzor+5uH0dYVWDhUpYP/vk+dHmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ET3FnV7L;
	arc=none smtp.remote-ip=66.163.188.147
Received: from sonic303-21.consmr.mail.ne1.yahoo.com (sonic303-21.consmr.mail.ne1.yahoo.com [66.163.188.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8222606A327
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8222606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=ET3FnV7L
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964850; bh=H3vPWCdmzXLao8mp2yXLoc6i4oAJCfIzVo83Lxj1uL4=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=ET3FnV7L0yl+PeBIAkcXfi/2TbCHVtrXg/X/AFWzNV3IYZeXpQaHuAggIs3p8fmskgWS1b2OKZJ/HUITq2pxy98+qpn/wGAD4kaXEvr9tzviimd08iY1aR5D6tZa97JonjA5U7FINPHYxrvcab4blg1FcdzCEM0J5MsLGsEWzD7uX0H+QeCiEgUThlQosI5flkGux3fFTFisyDPgRca4gI7NEEoeqv20Xc3S0E+3vc7qx9y+QmbmMz0+AW3FFFaA9yVFOiaz74NKG4tB4SdH2aWh3tm9lEOPhAhB3agGNvvjjT/NSZxZD7rkwietS6ExD+xhxx0Bi2M+Z4UyRR6DAw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964850; bh=eM4wuqlRbnLz5i/amHb/nBas3TM4bqBtObkVumzYHir=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=gKM5p19W5iSrR++3YiwYyUAfhr3ZbhwibORFldCKDVHPTyYsrZHPDml11KIxOatMKpDaL0WeyDXU6GmTEGfDVzxupfcgjCpFRDnZptatXHIVdg/zC8mVh2Gy+l1siyxHygJO0JnD4hgufo1UND/t9qxfOlCpU5zPxosO1FOjUZM4aAbyLasHaLSUdOOgK5QRhLrHRZbQ/VvkFyZVN9lODNPPwHn6ur6kQR9FJ+wuNG9PPqMEVeGUVB8yTSp5YX+9sQU3t0UZzeq26d2Nh1jjo0w+xwq/P40oX57hI0MrzBEQ/bx1SZ86SaF6gdNNX+r3u84uzmdpmQaYq1qwkWK3Aw==
X-YMail-OSG: gZfBP4cVM1ltyA7la9rq63wUfmxYdw1jW4HDq8KIG4nr0t9Gb90tf5MaZoMXL_7
 l_39TLbkVL2Y5UGDXbSPeXnBXE8_MJ7zGTiCZJ6pTqzKFrY_PVja7lH7P1huw0mRzBACm9pH9yCl
 G1O6rmZ69Y0RlpYOgHolViF7McVX_nF41Td_8V5ma3dOKGf5qP1hvmoIIOpnQh2Nr6Vtyp7f75Lb
 L3JfmW.rF4dxMyyc2Q_bWBAZRt0U.znjpbDlrJSNeQGnOpM2CNQ9ae.H.Qw_jvQBh2pFZBSCJl4I
 XGtEMEE_tDkBB.RWDRaEN_Vcyf.2sIQTAT8w10I7gZHsmST6fKRun2BuyKUsRW3LVlBQ51CnVTPs
 4IMfkZZXLeIq0zXyrFLWG3MkYoqlHTLL.uFlqNOofRNmNWe1MwEpH63KPL6xtjsIk_tsfHaCrePL
 AEMBohZx52M8my291aLEDztRjcUcHA8lwiB1VXcuQhvom5refCqlzgVW1bxn0pOsOYNLXBl220jj
 e4H0s0.xIydq0r0iU00YTToHEpWjmXaDIxuL552Ys_DXVa5f0uCEUozWU8NCSJG8dUbFPoU2r.91
 Drj.ItLo.px.eSwneygmP4zu5Hp_czkA8sYczYjwkJENPR.SysoAr2GePFjd1RVzF0bFoYyV1Fny
 6haO8Gi9zEV6uM4Y7wXfB1wTC8Rb3jPF7NQ01ISlL3_rzRePoEua4rSZ1AFdnlQ9sYPAbw4YjYPz
 TYvcrX6J7ifN9tNk1h203vySyZ3JqC_36ob_zhS2o6mUKPSfYVlD_rUn6TYQ87KBkmJTz4.74lSA
 fXaDmo42JT9KoN.523YsZfxCiv7Ob7rXf1jljwC6W525KATR9WOzI6xilDK_9oWyP5bdu.d.7PIF
 OqSrTsGUlnv1R3f4qtpDSsgOaif4nh6YrdK9WqacXcLgk_9J9IFWDbb8s99WwGLNkaIyalEEUXHF
 0v53Pvh2NgskVizVZbIxkLt8m8lRKXVVzPNSbYh2ANSED10wpFoY3ZH4vCevA.04K3PRr6Ju0ATW
 KuTVVB_gTk108LkgOJqiR_4Kd1YiaqEgl7Bhh.6mATSqtjmOd7auctnNmbN0NrjGI_isq3m.6BHF
 YhOQEGEXUMDFUJ0hKH138HBb7GxSjxey9lhyRcRd48SCjeu5qY0JYw5.F93LAOnZ0AFoagvVCDhi
 pCKfMpO9tIRqxuoCQhc39OOgBZs0e9RlXfw39zfoo4pk9tDRnG.Nq7D2D2cxli_LFtO7tXvO_0xf
 o9M2b0ZmuuspAt69rr8bjQLUJoK8l15P2b9Af6FFFxni8HBsfhH0vfS5EpdCzIUuxY5EQmMInR8f
 uQIHU5rJlxFOhVL_L_nLpwhC_gKQ4PMcCu4s7Wtg0PXXDDqCW8ZGzpX8erK1EUOJcoOXQQ9Yd8sg
 GMuHU9jhI09Aohmuv.925D00IvVxlA5XeYq7JgzHu6uMRC2ig6LLY27FKfdVm3I.BiR4SuevxuSa
 Wf6B5Qg9SqWPZa2DV_bCkztPeL12Ix0REEZHBo2BHtcgzseCAx2fDKT0dpalNEFHY9j3WLFz5npt
 hqfaXRIdARa.svegMZlZJTpyA2VfKnz1EK.M.YNx2EbDkI3bIn1DkfvPpY3rd23WOIgoE8Ol5_G9
 SZWT8Mcnc74culbI.o2ehS4NWVInE4xdl9yjA.biX7f1wAOAwblv.SOxMccIEKJdo45MNaqAPp3F
 U1PzgQzosW.lRusGAx83DPkPyfFq.jP1BnqHxmGHQeLYEaQSxSzW6zTMD6s36NARQfeHrt.KPYrq
 427Whcluvz5BW6zLivPS27wafEnAnK51EDZNUgGYfsC4jF3kgnT1uL720g6z4bdmD2VXy8kvZsU3
 xTjtofm.lipjbJQnXlNAT8T0cWOoI.gFTuypvaWq1Z_amXoOcoF2D6LQXRaQKUfAZqKyPmjCmTzy
 6cQRO_o16VjmMnj7jdzPZxHlHl35RQ9gEGloj69UIn1xg1v4cW5DJRY3EZSilwsWQvmKBwA58rzU
 2JTfu7k1R2gFAOvN48YVO2eK2kO5IHiKioGDksbXavXCXdZYg1bdxmr71LWgTAC.Z5rj1wzcUrFv
 qXDBOfd9JgBDHAp_9FTlkxWmUp9RhJoknRnwn78_9k8_h0IMg_X_mdORn65zF5Gjr9zSs8r0cxSl
 .0ZyQXlQcrOD8DoIF5_1po8S89lgnN_OcFhmXgpqmKh0dEuXZZPr6vc.PDEvo_1kW6U6AHKffzit
 JB_HI7.LWG167qNq0k9hr0ct8H3opwZfQoZHcu0qOV1i997NxpaL.x2KpWhYUksokEIL3wNml36O
 Vh.YArcm4Hpw7Jm0gzI5kOX1Qa4FaUQQq4NFDRuMQoZk-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 34e72101-9f0b-466e-a19e-2082f14eba82
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.ne1.yahoo.com with HTTP; Sun, 29 Nov 2026 15:07:30 +0000
Received: by hermes--production-ir2-7c4859dc89-jbbfn (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0a821a143201cffd980a6992ca5d6f5e;
          Sun, 29 Nov 2026 15:07:25 +0000 (UTC)
Message-ID: <b0c840e5-abd2-4660-bbe8-38a92ce20730@yahoo.com>
Date: Sun, 29 Nov 2026 16:07:23 +0100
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
Subject: [PATCH net-next v16 06/15] net: dsa: realtek: rtl8365mb: refactor
 VLAN 4k handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
Content-Language: pl
In-Reply-To: <aebcc7f6-d5f8-4157-b63a-e2e707d9859b@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27100 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Move the family-specific VLAN 4k table accessors behind struct
rtl8365mb_family_info, so that family D can provide its own versions
without is_d() checks in the shared code. The existing code becomes the
family C implementation and is otherwise unchanged: rename the
functions to rtl8365mb_c_vlan_4k_read() and rtl8365mb_c_vlan_4k_write(),
export them and call them through the family info.

No functional change.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8365mb.h      |  5 +++++
 drivers/net/dsa/realtek/rtl8365mb_main.c |  2 ++
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 21 ++++++++++++---------
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |  7 +++++++
 4 files changed, 26 insertions(+), 9 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8365mb.h b/drivers/net/dsa/realtek/rtl8365mb.h
index a9bf4f2..be0f49e 100644
--- a/drivers/net/dsa/realtek/rtl8365mb.h
+++ b/drivers/net/dsa/realtek/rtl8365mb.h
@@ -10,6 +10,7 @@ enum rtl8365mb_family {
 };
 
 struct rtl8365mb_jam_tbl_entry;
+struct rtl8365mb_vlan4k;
 
 struct rtl8365mb_family_info {
 	enum rtl8365mb_family family;
@@ -18,6 +19,10 @@ struct rtl8365mb_family_info {
 	int (*ext_config_forcemode)(struct realtek_priv *priv, int port,
 				    bool link, int speed, int duplex,
 				    bool tx_pause, bool rx_pause);
+	int (*vlan_4k_read)(struct realtek_priv *priv, u16 vid,
+			    struct rtl8365mb_vlan4k *vlan4k);
+	int (*vlan_4k_write)(struct realtek_priv *priv,
+			     const struct rtl8365mb_vlan4k *vlan4k);
 };
 
 const struct rtl8365mb_family_info *
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index e239894..c41b2d4 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -763,6 +763,8 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
 	.jam_table = rtl8365mb_c_init_jam,
 	.jam_size = ARRAY_SIZE(rtl8365mb_c_init_jam),
 	.ext_config_forcemode = rtl8365mb_c_ext_config_forcemode,
+	.vlan_4k_read = rtl8365mb_c_vlan_4k_read,
+	.vlan_4k_write = rtl8365mb_c_vlan_4k_write,
 };
 
 /**
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
index 8d49ffa..566c6bc 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
@@ -48,12 +48,13 @@
 
 #include "rtl8365mb_vlan.h"
 #include "rtl8365mb_table.h"
+#include "rtl8365mb.h"
 #include <linux/if_bridge.h>
 #include <linux/lockdep.h>
 #include <linux/regmap.h>
 
 /* CVLAN (i.e. VLAN4k) table entry layout, u16[3] */
-#define RTL8365MB_CVLAN_ENTRY_SIZE			3 /* 48-bits */
+#define RTL8365MB_C_CVLAN_ENTRY_SIZE			3 /* 48-bits */
 #define RTL8365MB_CVLAN_ENTRY_D0_MBR_MASK		GENMASK(7, 0)
 #define   RTL8365MB_CVLAN_MBR_LO_MASK			GENMASK(7, 0)
 #define RTL8365MB_CVLAN_ENTRY_D0_UNTAG_MASK		GENMASK(15, 8)
@@ -182,10 +183,10 @@ struct rtl8365mb_vlanmc {
 	u8 meteridx : 6;
 };
 
-static int rtl8365mb_vlan_4k_read(struct realtek_priv *priv, u16 vid,
-				  struct rtl8365mb_vlan4k *vlan4k)
+int rtl8365mb_c_vlan_4k_read(struct realtek_priv *priv, u16 vid,
+			     struct rtl8365mb_vlan4k *vlan4k)
 {
-	u16 data[RTL8365MB_CVLAN_ENTRY_SIZE];
+	u16 data[RTL8365MB_C_CVLAN_ENTRY_SIZE];
 	int val;
 	int ret;
 
@@ -230,10 +231,10 @@ static int rtl8365mb_vlan_4k_read(struct realtek_priv *priv, u16 vid,
 	return 0;
 }
 
-static int rtl8365mb_vlan_4k_write(struct realtek_priv *priv,
-				   const struct rtl8365mb_vlan4k *vlan4k)
+int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
+			      const struct rtl8365mb_vlan4k *vlan4k)
 {
-	u16 data[RTL8365MB_CVLAN_ENTRY_SIZE] = { 0 };
+	u16 data[RTL8365MB_C_CVLAN_ENTRY_SIZE] = { 0 };
 	u16 vid;
 	int val;
 
@@ -282,6 +283,7 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 			   struct netlink_ext_ack *extack,
 			   bool include)
 {
+	const struct rtl8365mb_family_info *fi;
 	struct realtek_priv *priv = ds->priv;
 	struct rtl8365mb_vlan4k vlan4k = {0};
 	int ret;
@@ -296,7 +298,8 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 		return -EINVAL;
 	}
 
-	ret = rtl8365mb_vlan_4k_read(priv, vlan->vid, &vlan4k);
+	fi = rtl8365mb_get_family_info(priv);
+	ret = fi->vlan_4k_read(priv, vlan->vid, &vlan4k);
 	if (ret) {
 		dev_err(priv->dev, "Failed to read VLAN 4k table\n");
 		return ret;
@@ -313,7 +316,7 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 		vlan4k.untag &= ~BIT(port);
 	vlan4k.ivl_en = true; /* always use Independent VLAN Learning */
 
-	ret = rtl8365mb_vlan_4k_write(priv, &vlan4k);
+	ret = fi->vlan_4k_write(priv, &vlan4k);
 	if (ret) {
 		dev_err(priv->dev, "Failed to write VLAN 4k table\n");
 		return ret;
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.h b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
index 27a526b..009b127 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
@@ -18,6 +18,13 @@ enum rtl8365mb_frame_ingress {
 	RTL8365MB_FRAME_TYPE_UNTAGGED_ONLY,
 };
 
+struct rtl8365mb_vlan4k;
+
+int rtl8365mb_c_vlan_4k_read(struct realtek_priv *priv, u16 vid,
+			     struct rtl8365mb_vlan4k *vlan4k);
+int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
+			      const struct rtl8365mb_vlan4k *vlan4k);
+
 int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port,
 				 u16 *pvid);
 int
--
2.53.0

