Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.190.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796421882;
	b=OdyeWXn1du3FW03S85sI3g7jXrdZou+E2h8yDeIF7k9IXI5WpTBNfqvNscQEGoRn0uNw
	 icMOxN8NTLCjupWXexuqx+TUKNSgjPsalBbRSII9JsZCnNZzMjzkL5khoLmqH89Mc0ZW2
	 C7UW2cfFf3LV5PF+yt1+u/drlp2iq9lGp8+jMXezWnBPJoa1USTtuG6TloJTvlBE9ZR4C
	 oC8UREiIX5AutGWlOSAlw0uW2szktgfi0/dHwHMnR7VzDCXaE06QYawnt6qbSzo69fwvd
	 1gVCsDPRC3yv92R1rh1xVkJZJllakGR3dulzoJlBKzrrwIB2V98kD+cgcw8G/KIl/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796421882;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=f2qSoN8WFN6c5LQV6wUTKwnjCCwnMk1+pweJAKg1Zvc=;
	b=jHnCZT0wldh7Q0drjzWt+Yi0oLMR8JczkvnDvruhZP1k3sFDGuMDDsiMyPiANM81A6+1
	 9OgRignTkc8ZFgc9wVLOHSQ5zl+I9hsZrre8Yp7L6pdtSX/QRFy3JRz9UGgIUWXmbNAYd
	 7gLkR4qBji+sq4/hdIbifPzxTUwF8Od65OYN6c3oViwr1+7QF3vZq/0vC4YCLhL6N91Go
	 A8PnAzjNvWaJ7EwRH6nEVPrfVfP5l0ucnynvyr36kGhJeNnak4NzIrP2pqLSv/jLY44N/
	 hoT88EZuVYGEuL0+3XGI7WncQxgd8CL9Qs8ff8aJMd7ed0kw7K+97l4gkDg5ABmXw9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=LOrf9Fkp;
	arc=none smtp.remote-ip=66.163.190.147
Received: from sonic315-21.consmr.mail.ne1.yahoo.com (sonic315-21.consmr.mail.ne1.yahoo.com [66.163.190.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 156E2606A33B
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:04:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 156E2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=LOrf9Fkp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421881; bh=f2qSoN8WFN6c5LQV6wUTKwnjCCwnMk1+pweJAKg1Zvc=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=LOrf9FkpW2LPeiDNieg0PFeOxyaOSTD6jgt2sKFSyAcKv75L8rTCtYkxfsgkj/iiivkI1ufE37a
 MkjCr/Z9FMbOqlM+ODYmwMzmd77YpSQU4yrfWti19y71xxJGVGSAG3akwy/PmIp4vX8Dbdo3S3Wky
 gphHtxiygrb51zdlVnz+Exh7WkdJht2YpkH9w/3xweOxTCEDGtOV9X1YmJIcfP8+RqN92q3FwwzO5
 z8dddsGDCSZ0KFjdxbqukPlJGd4ef7zlpC4lA1ywAbUdfzI4JkJWYCXZWK6Iald92mEUseeyr9ROd
 SE3EpXY2Gu7SwMPWKSKgy6HLP2NlixXLTnJg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796421881; bh=hBVuOhFhh1mxWUb/nfyCkiYA5LhaFNebv7YlJVbn9vo=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=XW50hAJjxQkCcLUWMjZCdSLoiSX
 zWqBCALeZfgED7baJdzMvG2sYE6rrGeMAo1KPSZpbkGydXT/orehVcJ0VcRtcO696wkbnSLBaLPpK
 KSOt5iOpf7EWs8Wxfm42/s5MvbTV3RfxF8K0yh1XHaxTEwB5qsJJyJsgjgX/c/jj8dUi7KjaRZt+b
 ooyJ7QuzK2z7hWKq9MDULm/YfxfxvhXW+W1gZpq2GYnLfe8egv6fYsd+z0QMV80CM3bD+4ZLouNu2
 2AvqNi0iUQYjLlXV1R9VwfF1ozsiZ821Hr/GzZzjvp/shB72gaErUIaWfDLsjC2teM3HaC+5pfijd
 xsc7V1w==
X-YMail-OSG: KnQ.ZWIVM1kN4Z9EkuG0eUXifdbTJgIEgRlzUJ2vvG_PI7ppLDNsk4zyNKVm0Hz
 bAFanNJdNbesz_G7mltTkYYQ82RAWo.TVYONjiIZMRCZltveC45.6B21pAtWymmHW5gGPryFiNy8
 PlY3BGVGLLS1y5xtsMc4TWz82lEkGKG55OPJspubn.XzFc2wWwI6ueakzs0aQQ.y6KX5X8KkJR48
 FS6MiXUO5BQkNKqlP6X0XfniL5kIsBiypIKvhoIWdHZqFYL_OW8hZv0SwxiAnEOfa8liFBMD0O8O
 9dqVG6ShYl1fI_.CZeaXIK23uZlLgmT3Sbk3aISQYia1Hc7IlLwaVFKnxJ4A7JAz1.OrfJlCME5o
 ta8ZZXAbhUb56Kfu7tAJ3QGOlpO9PbM7BgBMCF2cxybzBUmRCy7hXrS2O4Cewu9Xcj2SvGm.dosC
 b81NYR0JK.yERs6aCthtRNNQMETgqcb_HolptlTIkQgrQNgC2Fn3ftWZrpb49p1h3gH4DL9DrnAO
 Mpb0nVsiThXfpdxI940BYrmTozOroVgn3zupxnTP7fG_9Y5gnRi0pxIN_G2QPMFtpGxE9.Lk9tF9
 esOK7Nn4I199GbKIGF2_kxaU6gAU3svWSjrVIC8kpoYNYlZ7kKJvpVZgP21GL92LyTb16l3L2zUt
 _uUJm3_nCPXjhGPt0Yc3aRXz4tm1JldRWo.tT1RZTFOJsbdZjID2HQ2U40zR.L91VdHu1MHoBCbs
 hDAQSzFTWZcl2n_hXy_kULFPuknd7t4.AlBNRYkCYdIuuEI4POKqmFxu91R9z90.wFbyyW7IDqSa
 Qfhpkiaj39hzq7UmV2Jv7ZuDxBitKIwrf44j7fd4fpw746PKdgY71XrvTL9Yy8LPHE5cb3Flx5qY
 y5nJE.TZeDgt6Uws1CMWjA7OFIfcXH4RDL1d4D0sdLOokuFqdTL5T6gaXVPhiXqAYoiUeeiQrckm
 uWBIyd7RFtpql9Ose8tYzq5nMhX5U2kq.3O6SF2A8vw.vM7xdCrJmi4yQnehNLe1izInUQszCqDP
 hGKHJ7RK9U2RooqHoJ5s5zk0a8SOfKB_pzGQ5wbVVRl.6SfMpNQEuNzCubdPu6IbENiExaOzwadI
 Igh_uk.KD3FvqabF6vLyArr2PiGtjZfefFc71UnRlFrLuSrZXMX6r2NBSYyPFxNgFX0H.rW953.B
 9aKLOMAD20U_6pzkQurQayz43ESEofpGMybkby0rF.OVJQScUliJ5mFE0COAsxFjJfIf5lipK.ua
 YfKtocvjMMDUyh8A66skrV464Vb.VF_I7DcCqkCWvIZ3hZMpqkMWvnC1XgM68gcVBKqgFvVIIXlY
 HWzZNOiPN8e7F32ygJc13U3mFMpEf_wbMrSMWyD6jjj6TXFXS7BzFejmOf04LdDQJHM6e1186AH3
 EoiwXjVkkUpCcML.mXFkcdAz.bE2O8m7ypamHnORWvdWPn060wq2Lzf.kkdSnkX3_kWxIU__fPYK
 9XKbuuQ61J8_hynlGqLMCqAX0Jf6wz5h2lxI5PIDap3P.OQ5DhlKh9MRBxz0_GUyAtMq_6Zd3Wic
 A8EY00F9DFhbE2E5iYnUQRqew_Iaahw1iTByvqaF8Cz6snB3_2tTwvGXt0lQUBB.57ekLA3toAqI
 PbmOuYEIooJjb6hCcpvdM8Iv4_0yD_j5XqIXT0MRQtxINE22Cgq9BLbixM5xHEdbDe_jahkYjPDH
 IaxBgZ58QTpDgPekpYpTzKoLOdLLVhzYdJo5wlDT9nM4OJBvXxSwVqyT7Sjr1DYmJWiU0tR7O.A7
 mVs5AvLnajwV6ttIVQOQY34m3VOwS6koy2mZf2Gi6EbOA52Wb7JJypf1fD3fWttCiCO5SXmSkKCa
 UuMNtBp1eFe8eko5PMj0VU7GfJ9My2MbqAGSZ4FAUlCO9VQTQdZs6LIGuriK9zqyWAkcDSh_3KrK
 BGs1i61JEn94ppYfzwP.yFI_GAtkhAh9.9s4fDkTpNcno15j8hUH7zQfwpoCr4M65kwRJ2AJ.YxD
 Ol1hrPzHvBfmzEZd5HWH5wF8Tn44yMXDJT6i1VA8cnQi55OsIAih7mQ9Qw9z_xWFxN7EbgNrCRV2
 Ixhp9zbgN6h4qJVOS_9IV2450kLE_hfrZ.ooXsBVzBEXu8MFQXyb9jsIsmlgjbdsn8AfyFF0UXEk
 9zwcedvbbZGJjQjA_LLbTCJQckz8KVMPShkUGfj_lJzgNtYPOX7S.EG7xA4kqL.SvUpktygwRhZJ
 lDACTqMJgqLFz2pKMgOo4oWAoAX0UQV76m38h13LZu9twiqxJ0ly3QHLEBI71VJCGLQ8s6lxFgXp
 gIaRoXQwThHJQe_cODBxNvQVlfW3YciOTzTTxq7av20t8OcI-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: bdfaf452-9179-4b28-ae3c-871c338c012a
Received: from sonic.gate.mail.ne1.yahoo.com by sonic315.consmr.mail.ne1.yahoo.com with HTTP; Fri, 4 Dec 2026 22:04:41 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID de3af766082b3ab7fc4b83278806e301;
          Fri, 04 Dec 2026 22:04:38 +0000 (UTC)
Message-ID: <92f376c1-387c-4032-9ed5-652a33903472@yahoo.com>
Date: Fri, 4 Dec 2026 23:04:36 +0100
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
Subject: [PATCH net-next v20 06/15] net: dsa: realtek: rtl8365mb: refactor
 VLAN 4k handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
Content-Language: pl
In-Reply-To: <9efcb80a-517c-4413-8261-4f9380e0eb83@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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
index ccf20d4..2e35452 100644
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

