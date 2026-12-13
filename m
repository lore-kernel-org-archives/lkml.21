Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179022;
	b=s0w/YRFnnMd70Ai/eAM5CG4+3niSNlqQam19EJ4ICSQoHUn3f5GfJf7ZaF1UNjzGcZLN
	 TSwnEaMy1ghNh9Yrptguuhoe+QnIKf9RJ0YWAaMYoxxlFZVDMUDBMT0woHZIjIMfX9I/0
	 F8ZUycW1bAWHMhWaelk7bJPX4AbFGHQZU5/TTFuJ7S8i+UYOQQucyDpTs95iCAymobZtV
	 KdkLoyS5ivp/zgDpj+724r2ZkK8nLxxX4FyPp4YmKaHbasfgxh9RwfzBWuu74UrGZfiFo
	 QkkckLBvAvolo0gV//1s+JKc64sk1KnHk4EEPBGD25oefmAW9LOsLwMYz0WVKYQU6qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179022;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=PvWdZ0bWzYhrOnfKkzAi0PFwIgpwV3Bi24wN80yK7eY=;
	b=MydaNiJJ4PTfCkpGPk1/ae2m5kwde3yPLDzqm/oqlJBAulxw7tYYAIyHF7JYP99eDQH/
	 NmGBkcpLhM9lAaxMuk8Je3/Pd3+jK5HNEhQQ8FlUtsm8qjmrzSXyrdbAvq6OA3V/MXzHB
	 ULvmQZKG1MCRVtXmgP2Hf+uddDhpbAstKZ3HeUG/xRRIguVs8U9UhEdZy3Go2x5Qu4G7x
	 i8qYX3Wa/R4UL1R5ME36X6tXTS4ule8oowTebTNvY9P+HsSflQcwJivRUXoYPB0PRg/lI
	 LN8tWAktsQ3mtlojLF85+FtqfFEZwIUKlV+7KBvIQM/XF71RgwzoH2uMgYq/4wbE36g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=R1pyjRBE;
	arc=none smtp.remote-ip=66.163.186.147
Received: from sonic302-21.consmr.mail.ne1.yahoo.com (sonic302-21.consmr.mail.ne1.yahoo.com [66.163.186.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7098B606A32C
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7098B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=R1pyjRBE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179020; bh=PvWdZ0bWzYhrOnfKkzAi0PFwIgpwV3Bi24wN80yK7eY=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=R1pyjRBEJQwYU9JtfoutMlmNwpePJktpZl/mwXnkjGapM44Q+ecFlqLkPTiJeqwPyuN1lVUT603
 1mdtIZCd5eELymxeAiQtBrFzF+o2aOn6w6DtWFqQQZiQYZju8CNi4MLr7S4GiI+2cBOptiGBf29N9
 0tvb+Ar/QlHhmqv3AdUrnM7Afapxo66aOX2rAFZ+MMBhnmk8h3xh3dDPw4dsAlh6g18kCECmoX/xE
 dAigkg7F3LCEjtGutF5k4ucG4XJphtUSLhCeIO6VKds1Ds9EqV1VnrtKKggIqpdphFYZ0Dnz+CNuw
 x53ETkAnxIyYgwhdMRjOPSN0x33IomaOzM4A==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179020; bh=JXzxiJJ9hTzfEkyucZrVqfdCTNkP445ob8pKArrumWZ=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=dekFJzBRyn9ajRwe05emV41J2qD
 KkJ19TY4JTv7DO0vecztt4y2Qu3KN5GOW6zCvvlh4yXYw3InheB+q83tkxx5CDcg5Uoeq6EYTi+f0
 3Q2Ys7/s5GsUNEI/UzY+wO/OigbEQI4CoEFBXMq+y86aQbUDC/5hyMyODIiduYnTVjC2b8gcSZcoL
 Jy6A4vwAHexrH35mSVHvr50TS500843jd2HGTejEXPpx7UmxPaoUqumcXXVsTR7YBLkttHZI4ylDY
 et9kDcTSrakDU2FqtAE/I7nSLTq7un74thIuhajthYMbaJ/mgQ4Lyh10q2c1sSdkeS8goqPeLKgXG
 Mz7xs3g==
X-YMail-OSG: wxxUwygVM1lHOthHhITB_04BioQyxHhRWKL.6E6lsNfg.psg9NyVjiMGTyEuPFI
 zaUqrcO9E2Mq29uUFXFtbJFYaeW_YKvbobh7soR6jnUSYqfD0rHX6GG90EtSJ.bhjSuo3q3qXdsp
 hyfkWnFgnNkH2dG3ykQ_wr7cb0RZSZqCFZJx4OP36mEGwD9oucLGIVK7NTAPjKZUttQqdP5zyI4A
 9ByF1nMYd0EKb341m_dsTiRHwE2OkdNvU8PfOfr7V3tEXX2._nmlvNn6VcsVy.GiTadt3fOsgDGk
 TGWiebwFT_FLmoJWHqooAEv98.rC.hTWd3DbE4y_yw4KPdrmd0yL1A2CLDRA6On_RvfnYK7oVLbP
 LEpBWfayxosuAHEXIHq2mp1GLWQEHZzPnLkX.bFCazpfP32Znd4iQLBrKlZygxsr0sWnW9KVjhdD
 hKOKYvQ4VTFhMqx4BB9qnMw4LMfbjOy44mRuLKLxnj09M1k9pZz2QQnVayB3RXKXnBjB.My9agEZ
 Sbz6oXIMw5zWjy92ZPmiTpP6F5UG7xeml5H7.CqUvHyl3lRhrJZ7vKzgoaiYQnppRvJiwKgGUAZu
 eGHVx4Q.5OPtbz1v3gFbR54G5jFeCHKndrESziamP7CfLDtVTxdEr82PqCi2KPziMecWqQeNnrjl
 9bIwWO6NsvZeDIjUygccQIf19UMU6o.eR2Qt.ixOeZ0V_d6n3WrWYYTOXRytQZ1_AFGY4lWl3dvI
 Z60Fyp90ZcB.giIWXhaFbIHJROX.Nz5bpqSq6iDyF3BD4K6VS41XdEnp.k2VsHqBqAJ_xydzjR9n
 NirOmdqydp9AGCjW3SIwkXMfIaGXJlouKCOX4qS3VgSlA3J8K9GnyR6tisEb91EbPOv4vJAd7E2T
 .UFgmYPRHjOm1yumTkyMS9.akB9Uubaxyhr7NVOHDEsknMHbXbPJj1hXy8X25W2yaU7caa9K8xwI
 D7G6Fsd2wQaHoCXD0LKEhGEG9ubLRPyUFUnBK9UYoSC_1zYnVnrsUAuOIQxwar5fJDW9ytm1QMJc
 ajsZzK0z6c6clohRmDpJwDegNRbSjkEJqtZPti3NDi27.3Aiupz7.L1S4BkV.P_VBHBofrmQIXP1
 U8ZJAiRQCA9xCZs7q71Sf7NlpQReLzwBOF96m5AA6sYADMYCQIzYSCRPZ5dTx1nAwiuwWC.kWkfI
 rHBCtRWFGDBT6ZPmcxKW6w3EmHGO02oq6opk.goj3Tr.e5zHYyGMatetJ3W4s5t9Z5FaVFWBQwtE
 BhUhPBGs2JJVZug14n3aATsp2DkVZS2AJ50XoOvh8770DCn8WOMJkw_t.LVqfLyQacx8C_Xa4g97
 PmGB9tFtaw9_NrFmmBJXzT5aGYfxfUEgEuY.HpuuHHs_v.xHxLf5Q_tnr82s_WvZcmm4_Ql4YMW4
 F1ZamnA4zoOVXVZZ2.ugak6Kktezj1jXMRkmn.CdALM1lItPv6JME0qVJ3nIAhNqDtt3i2FPEVf4
 i1VP9MONAaX7XXv_UtVLlzigSqnvTwyeOTRWOabrickjnV9upbYA8acOtJ_KKfZBpBdfpVw5egN1
 9uZvOArvBBkc7Yy.gnvh92LFx1zxISbgZ5bzG8ccoqnnvC3xl5CzHNY5g.dX3TSZyHtn15ixb0nx
 Wd0k7cYp8.Pu8HeP2awyoBKRZuP0fzuVbsEBCUTZpQcd.xAMZC585X6QswvteY9tvlmPtxuo3dm5
 lm64ub4CGGvQo82VO0pbtLhR6RliyScTaoWmCHuGbxHnP30BBGOASjM6Gqwa7i5klL3TOmBU3bcs
 sSjK4YoqHNPvYdEEBouAIAFHeT4PYR072fQ0Psd1l.wqNfeXAmrX4SHscg_aLf66BW__XBbi7VHs
 2nfV5FKfCCfkH97XazU9ULUJUxmZMTNTrzwW45.yJl8W88d4CcRnAuId_C9TZsvomDF5CSaKU4hD
 0JVGkFJZSRC6G9o2wD.qsS1Tull4iBBwtUf0VylU_FqNjTUdpIcRh8khWxBf1Eo0T20UfYV8CU9B
 j2RCvpCO.wn7o56TQ9S1yAm6mlHkJwxZhJm4LGhmTeZmWgYn9BU.hY8auo8HOvb_kdjmYFRHyyWr
 j_QcIOxMyVYg8ZiHg0wLLVoPc_OGFLsSCJN_SRQ9ZkhZGuGOzEsEvzLzHxd3s2sgJeIaM.2UnxKO
 oikMTFsZg3CRrsf0VbZcllplqt6J93TNG.nYtAlIQOrP.36SC5e3umoETuSZwX7iHMWVzA3jV9Nt
 xxdzyX.ri6eVbW.9mC2vDwhgosdnXxwuZtNhgs5LeLnDvSVJ9oaO7SljhF7rj11lgrFDe4JGAQKY
 L0IaQZw56X664_qJWAqrB0dAUgrUZ2zI0wBmwJQ2T9S.IuLnzTJ4-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 21ce06f7-c78b-460f-a8fb-4b6427281ece
Received: from sonic.gate.mail.ne1.yahoo.com by sonic302.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:23:40 +0000
Received: by hermes--production-ir2-7c4859dc89-jz229 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 7266be8ca227ba113abdfd34ea72fa0c;
          Sun, 13 Dec 2026 16:23:36 +0000 (UTC)
Message-ID: <7a1b506b-fe41-444e-9af6-a9dd26810575@yahoo.com>
Date: Sun, 13 Dec 2026 17:23:33 +0100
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
Subject: [PATCH net-next v25 06/15] net: dsa: realtek: rtl8365mb: refactor
 VLAN 4k handling
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
Content-Language: pl
In-Reply-To: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Move the family-specific VLAN 4k table accessors behind struct
rtl8365mb_family_info, so that family D can provide its own versions
without is_d() checks in the shared code. The existing code becomes the
family C implementation and is otherwise unchanged: rename the
functions to rtl8365mb_c_vlan_4k_read() and rtl8365mb_c_vlan_4k_write(),
export them and call them through the family info.

No functional change.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Tested-by: Oleg Gavrilov <gabonpivovich@gmail.com>
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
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
index f3f3af8..1a164d4 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -766,6 +766,8 @@ static const struct rtl8365mb_family_info rtl8365mb_family_c = {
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

