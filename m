Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263892;
	b=0xOE6UaHFh0PyUYiiTsuhfZ9+bNcrA++bcv4embgbrLlJpUboMNjTeExx5M/33NqWS+t
	 x8Qg2Bu851Ljyl1wr+KZCBH4czQE9sk/oyeYKnL0lRXPZzP4X5N2IPnQAsr+Cq6DYpsul
	 b6Ad9rQCILgCiIvp5sbU4dF043atqJLxA8CcIfvRx29JVKY/o/rQHLO2vcZTvn7FcCl1Z
	 sw/fUuVmJ1tDWVycHQqK0HNZvh+To8lgrmGwTk/PurCrBB2ZcNSy1yjOCTdaR+sh7MeQw
	 3ip7fYgSVuozy79kOwx4CvgAEiCIACGN+iJRCVxdYPfsxtiho23o+3PILdCyFoyZEjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263892;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=f2qSoN8WFN6c5LQV6wUTKwnjCCwnMk1+pweJAKg1Zvc=;
	b=G2ZHj1MnIDK9RTbi8ADsXTeOoWT0wYRtTm5gVkV3vh+ufCl/MrWuoX7gcQGrIOCjyhuN
	 aG8refc4nj5UlzCcs7Mr7nKbt7SX6AwedhsKOhZPIsOX9ATVm0riDeux5knzKo4W9vtYF
	 uIBcXxAUlD3NMWugmIYEZnbgL7Do96yp/CJfS294g8WRIPS8r2j5VTCiIWNvHlmqr73uh
	 fZuNA5Quzr12jzre1h/73DkSkEk3068vux6aZ074eN71jtVUq5NYf1qhrb0VL+iJuyOAq
	 vKv4xELpM2AXi6z3gaSfvhl3VTRvB6Hw+/s4aobdRXOHYzXwFbH9CAXC3B5JSMjUrug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="iN4rm//R";
	arc=none smtp.remote-ip=66.163.185.148
Received: from sonic305-22.consmr.mail.ne1.yahoo.com (sonic305-22.consmr.mail.ne1.yahoo.com [66.163.185.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B38606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B38606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=iN4rm//R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263891; bh=f2qSoN8WFN6c5LQV6wUTKwnjCCwnMk1+pweJAKg1Zvc=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=iN4rm//RUoCruXNvrASiG8Xp+VUcQbrYQSF9mqVx853U/ULzPwHdYty+HAEpXNMdBKESB+ng4qXQbxYPGzjY3qAhEr5qbDJ8PXjs6kOcFVzBy+pb9dRHRB9qcQ1dwoD6p4Orq9g1twpfnhoFxold+zhw1Du2n+JgWcy0f7NFfjVPa5Z5FmFzcGlIiYStjD/el49xa6cc6LDWJWw8i2BRMU/TPE42L1HIdCVQU/U79g3DNBFb7LTBqixSM/DErgHWhZxBWmgwNviNdWMWo5oskBxSs1i+SjmFER7QMCgGn0j+djEJYaAKTufhSFXn8HXVXdrzGigdcjH1fMYZ73r4pw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263891; bh=Q9rvG0sYQjw8LicY0y3rpYCsBaKUG7dxjpRJ9S4wKUB=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=cisarNMBuSce1WriADTUf/BxaNcO+2/VVkrw8RpRIIJZzh3u8781LqyZwtS/eGTE0kVGIKRRKGA3Z8O9QnGAvPTbWfntV8lPSq5gM/rpWOkIopZIk8cpxL6dvBc8Su/bUNWbcHa20TBBq77sFki237iSA1lI+Su/y8jwZqC2/Jn0WCGl5Q7PCLOEB5JXDM1ZzjsM0S0Kacn5VGaz5TqzbUKi1CSohWUuHVWD8jojMvbMoa5nXobwzJQl05W/E8mxEnRYOLfybARnbOh8CHBsgc1McvyJDBZgrNrOUFECbVqvLSxkX32rPjgYSIkXKpFwGgemnzav/fFwWBYWelwogA==
X-YMail-OSG: YfNnwOgVM1lgtYa.EUA7jURIlJV3Wu.na4CGayaXi1Um5Y5RgjxoYLvEnxsWNE9
 7eKbt9wd0qZ3fjobeZj40f5blL7gFPFFp5nIPWg6pTkLLJCcamPJL6LMuH1465ncksSYwwARAFq4
 o4o.tDKV3vsWnm4MSo6djuPuWDLAlBA3zqpx0vX1ihFgFeod3JHQBTAN.zIqygxj.2vP2SPeHJ90
 H5VCg0TJPhL_bRNQdBCookKeSJsUkNBl.Vk1v1htKnruwKB4Xx90ZU6N3HRAu7_uMO.TK1jjmHD.
 A3ZfapJqIdxgszUr1fSZ1GjTb0ESk2sorHGkmZ.gnosG7pkKGsyavbCZcTutXRz9NFlqTo8CzBMR
 KHnIX_1g0EH9cG8QZeAo16Tb1KcIsSS8Fa5zjBlD61K7QukYBqzZq1wXbRrtDoGQZswHncn3aQIz
 43LaoLayJ3cYwcXJNlRC9LTRrns1GyaJALPCbH9sPmfUxjPxU.WHV3wj1qsisRbori9NeFtLKvHI
 jZVGqCwTKn2Ab7LmUMVOWMQ1VHamCClU_8npryPwabMWgw7Iwf5lG7UDIXdwOF8TCx_GmjLgzl8k
 1_DMObtaomObQaH2jkJFIgt3fIdEMCCci575ZVsTWQ49.qltSkDtLrJhnKcgOVgdhOOimOS63dA9
 NgGXQaDIZHW.C0.uk_ti7CIa_00LP7NtWwL6dH9YYZaWdrIlKNOFhzXw3xClQCSo12Do4mTzIhcy
 BNhib9YUBKKICiRgOK3jpEnzzc5jvaXuLE0rC_yvYo2Pp_CH1__dB9XlmjOmE9iE9IzVRkNGEcPx
 I9r.ehPU3wfTSzbTTKsMHqfuCs7E8Nkq64fTPPHW691yBa7EwLBHjb4QeO6m_iL5wcURN.tq_9Vy
 F5niPqQ9XJICNZ7EVMBSXXWMNN9rRUZ1Mpj29dZitEQaVXhM7f_0CjpGMi8xeW62Az6TzwNmpdit
 2dhJzfZjdWJU.KRMYKotxHMPjO_X9KPZKup07ijQlXeuZKN5ihp_Lb9vLpajTboiYrUgGB5tDaqH
 BM7OyJaSZMUXClPnbEE6xtZmzeORC3RwONnoMbX9empzDnKwOb1ASlFzEbXtrT5XhUCXcQimzzcb
 7X7hpYOZOQn50SUhq1QmW0srpOXEpCbH24pjZe6R9zqDAnahX7Rm3foLOYI.YvaIExCA0L3QjZjQ
 UKx4u8rYO1R7n3xxUXAKMgDdESLz4omE9UUgbDwo1Vy2nETjqMzUdp2IYue.A9WZa3UgLPlvrI1I
 5EiDvCsdknCXAlnf1BvaYWlMD59kfszRWARwvAF48oo1ukFIFOonbkMiQbDDY_1mLDrAR8b1hIUU
 yIr4lRKINhQRkAaFMNuPu9SZG3YbekfD45XHchWPnygtuOs9yqXoUFb9FtC0j6sf4fHg3k3dnflC
 UKGW9ME8PtDw8aSsIPyUWLVcHZLEPbncxLOalLoggrLCFV4pCJBwt58AsOVg2CHMTSaVkrq.zdW8
 JfLiSd9e4anxsn.CuMd5sSJgpK3v5qdC4l0UBAOqnuvCvNjkTtZ.tYiekQxvFKKwYO1oAOFPZpDY
 LkltiytlgoDatWBBE7LacaGQqIohbtLYbwjvzSkO5L2WbKi0KeB_59ZqPQ3WPnsuKgzLV7RCrPqH
 PHCRKE.j_szKBGHLRPHuDfH8sJXupj1INmUcbQujFRCgH5Wb16DMSkv9HXdlgxMkMreCH3K2ma4d
 dhEpaiNjd.uhHer63gUOsIyxERlHtc9ks5842_DQ.RhCm9OHanmvQr0TIR5KXfLtO9XQsPRNOpxY
 hVYvRlhmeD_T7sf1Y568P23hjQijg..r5BM7IJaM4eBqsCpYrcdpOGdOVaqaRrsOzmAk3QbOHDal
 RsjMkmM7SEHvGsPfW_xv1znLoX_WS77T8kvlWCPs.QYvn6d_aUQA8nNnUI.NA2ouDRIceXX1wYcu
 .pFK_GX0pruxkpNdINPlg8eUXeGNsBq9zN8rbUMu6oulzSn81EwrMZIrinSy7OFEA4QmRJbWVTYW
 O5ofjsk2qKr9LXkZdmbv_TBeUGrKJ3x5Kz0_SB12cWt33tFSAyl419ZJon1KqIjpjrS92avfiIJG
 OEk_QiP9usXF_E3Uo5b4srOzYDoBGACJxZ8YRsAhpmeCamFZU5PNo7Lb_xl_w2ptBZ1iuVLs7aHA
 J7Zo5XQHp_A5u7seSJFqrq7WVqfXsWkuggfpIYCFq5QiTpicZNnDWkUcWdL7uKhS0CJcV8OdkOeR
 xh7awz.3DbPbgk3rHvwCu_1czDPBFDzdzdeZ8.fRL3w.phsFSRDgFU0xgxNIDIsJnQ2.WNK22DK6
 qwhkxT_LyZjhKx0_B7ZfXmZs7X2w9nCIWYCBkABjR8Q--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: d21d07a6-5be2-47bf-8acc-737d32ebeefd
Received: from sonic.gate.mail.ne1.yahoo.com by sonic305.consmr.mail.ne1.yahoo.com with HTTP; Thu, 3 Dec 2026 02:11:31 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8763db0375a975c1c174d03f1599c151;
          Thu, 03 Dec 2026 02:11:26 +0000 (UTC)
Message-ID: <5e723884-a612-4d37-ae42-5b4c8e911d1b@yahoo.com>
Date: Thu, 3 Dec 2026 03:11:23 +0100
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
Subject: [PATCH net-next v19 06/15] net: dsa: realtek: rtl8365mb: refactor
 VLAN 4k handling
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

