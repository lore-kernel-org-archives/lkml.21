Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.185.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075114;
	b=uC14Viqh+/3g6uhk9cwGuhshQge6lbV3ZQ0WwhKguCazPebfzEE83TefU3UOTA1U6WhU
	 T0aiBVnMer5KVjMc2Bv7+ongWuQDukS/QcSJiGLgW8otlrB/Hb+0BRDRwid3NsTDMSAHH
	 0PQsjWzeBANhel6J7CT/EXxjEPDa3FOlyASRSL22gYQw0hw5+K1e2I6627s6i3XGVhRMd
	 IvuehlWVxkysoNiu4avMM5+iPzEh0F327OxZ6Ysj7iLDmsrkJ2rPqpmKcJxcXJDI6hUK9
	 1KOGTiYlkKRI5+F6uYR8iZLLtNHZStm37v4QuONTIHHs8VOuTXGUPXSrXmisQn3RI9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075114;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=L/aut/b8A4dR3qN3QPguA8eXivz1JT/LQiUHkjiZqX8=;
	b=X3r/UVHikC8lsUK8ZpGtZzXzvAvO/8zHx+0biiZwI0T1AV2YSH78HPABUpIUffhMfJqF
	 71N/SnPBPVCM8JAn8c2XfI7U9cRCvi/Puhdaxivqjh65G0rhTZe/TwZmqIjSK0zwj3RxF
	 37mKyOkXoRe16Y19shocc1+CtaMzAZ78mqdEsaTWHk94AiDvIihJci+MvIpuq/x9M5AX9
	 Rwt8mQO27izVFfdmzncSgAXV37/iSdktjO+S0rHLXTI/a9vn/DeahMJjm7hJs52HXvGdn
	 GsJF0NeT8a4QYEqffGIMKMA8dWB4dxOBAEDBPNELN/y8QmH6nHrNNNu/VhbuWAPeTSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=JV6Hv7Xz;
	arc=none smtp.remote-ip=66.163.185.31
Received: from sonic313-56.consmr.mail.ne1.yahoo.com (sonic313-56.consmr.mail.ne1.yahoo.com [66.163.185.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B85606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7B85606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=JV6Hv7Xz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075113; bh=L/aut/b8A4dR3qN3QPguA8eXivz1JT/LQiUHkjiZqX8=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=JV6Hv7XzpssdA3r5db+BOGi52CseQEp2Avxvg4dJgH4SG0xBvdSsfVlg5RqT+S7HBi9UXbrgv09
 0x64r6GqmCR8R4ar0sBqG9M87sQKAlptMYD0AWMlxd2Dr8WJhmpAF8MYVGno1O8NY15suEHfBqn+H
 cjQbB1STS+1OxeLniPXX31axBqJqD81l1ABs23Hrgk8hDfU1EHg7KxSEwgRh6WfYPNy73ob2nfetg
 YF6fFMou4BhzUreG3TMtGMZPGmqUWcPILZddOy/ooiDsDSx6HH2C5A1IyX7UZ7lGfmfnzQu/hEJrH
 dkKnFWgIzMLHlQmEMowJvn8+A98SXu4mLfJg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797075113; bh=JPoDGRxB59hAwARbjYYpG/A2A7d8PpH8y7EZZkJ/Bsq=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=luOOiwlLqnr3BGXXBWy66fgnuau
 Y+5tl8ihEADczCPUIXfCV2smsp/wSbmi6nAHmqJyFYTudDbhO56WDHfOP2u2ygZyaVOi/1yHcE7bj
 Nr+xU9WzCqgpeKp8tMhZWb/bxEAgqphZC4kwVz5q6+V8WlgzOerOvoXLs3RP6P6sO60EwYSj8QmIN
 7cZhzi2Evxr1AAlUx+jdx0yB+msWo3B0fE2azx/SwX90oxo/DJ8vBkvMnoUN0UjEGzFngDnztUNoA
 BGdtku7eGJVoqhHPXxyNDcFPlwJ8xLyXJkrx8OP7K0mnpJ8AcLy6hGXJZsmJsUTOMoGOvNzVZ9TxM
 aZCZ1ng==
X-YMail-OSG: R5QQxoYVM1lxw5ucXqUkMwkaivlvGs9kgCfVF2kQZumTv1r14GhslBWc7l5Vost
 XK6bG73URxmcKByhZtOXtP6FVYxAhRjJFd0Zs2MpIYMkpBgIC9U5C5ecjLKJuPKeAEnzGoxEVb9D
 .CcBC_4jxrpm_NL7bMP20YfwBRJvVCkAIDWdYGzQLBukN9cBq5nobm0DdrIZxM0omVLfjSkPEZ0o
 DOe7E7J0U6y5hm3prxaM08F11IWJyLIoN92ogoshH5h2ulmVBeGZk7sl4OGf8MOjJ3hgOi4jBpKB
 GjVWnlxv2N_OWy9af2.BYXGDKPVU8yHaKFfPWsC3wnV3MbShk2VNmjNQcMFl3iMax_z45cHMIHmn
 naG1C_lciOrCNF..m07d783AWB4yljC2YKG7Jjt8biI_c582d3UCOdSs_edL3ofqdQOiRqY31RYF
 PFk97fwErNyXihK5YFYguM.uofnjmr5Fdduw_zzubT.ZAyNwdSWdyA.Bj_zJn9vh_LPHqYfuEj4b
 UbcmuBIfzywB1PjRcbD8HKfHayqeQIkZmjWnfxBcE6QsDi_EutfpW24Gs5CS8KO5fn3xxfLI9T3u
 IuBio34LWNHeO_EmBZSJdDAcZP7H5u0GYhb8tmCDDkS0XaMYKp3_wNwtCaKWH5wLoj7k1RRm3GCO
 pU_7rG2vEMoFOuhYbsQ7i7TwTSt7c4oD.6d08xqvEkat_KWFfAoU52pEIenpjqRL4je_d7SPSwGB
 5CbcXGP0eh5Vf42LCDt0OGdjoBC4_2He2YCLf8jLomJf7FALG_C0dzeo2SyhbcHO4DlQx7FcKbwd
 L6Z_Lp_o7TlP2JgAiwL_Y._suNhudAC.y0IPN7gdaWgbxB1OLC4Uh7vObRKsq4BNUF2MjOKiUbc1
 OlI6sXK5zjDMXTDwwwd6noOM.CHM4HgR9o6WE10B431umiNgVgBEusrg8FAxjIPkCkqBaGrtequ4
 9b5FxBW1QDxgb61IgiuFCBd1v8Imn1W1WO6ZWN.3liW2a5Q1ozKbyX12EK7cHDAOE8SxbrSbM4kG
 kUfub2lyi.iV3xS9f6OwSI10_Pugik7.cey2LJhRtNpmb0_6SvUwKrnKSE2d4ELdtwUPKASBafto
 zezfJvoS5TqhmterE.P1Myd0GQXgNrvc6yOeLWm1TIVs3yZhOFSmYYYoveC0qBEuyFk1LUDQjfm3
 Je2ipMGCGC5oWdBfH_kmD.ts24SoTna9bGs50gxkOY0y6GeYcAc5d03GkIa..R9A31Adsr6Up7oT
 3GpbLYg13u.hBWao18YtA_3lcZYhKXkzI_DPHZFRYF0GeFfGBtTycugiZ0hApzInbnyf36WAlAT0
 XmR1jr1fwh7R_SefJ5EaHQ9uEEh3o4QWeVICl5gRWKaTTKXyb4aZ9KF4cFKXPtWh1JO6.2QJZfjI
 QtK870e8z5WO7IKxs7tL.gkomiSYPTdohnDBDxY.NgNrP_0B2E5OVasA3RBTJYIPIri3eaH9wQ84
 0ykWbYiQFsbhQ64iKXc.GL_12ptDgHHUpUu_FAw368k9Ox4tqd4gz_Gog6o4p_c9ep0ta1Y4W.Q0
 EzBGxt_fjJi_Tmx0wweifE83tH.UO8JVPwWivS1ZJRI2BhdH__AezXw9qCJb0D31ivAq3E5auMpB
 m59KFs2nBXptzqf3s1hlvxgvwoLuEq9J9573XFEdSNuNrWnjDbNXC0kH8QvsBak92QEab5fWj8dp
 7MHT9dUzLsDnab2eIZOOh5tCWzwZ5W_fVh4EsezGpivmaorG1R11X5i2LokVmIGf08wzaMrxdE0R
 Fb0VfBWNOeZ4AfbYmFnErrvv_XV_EFhhNAy_2zOVkDiRfXpA9ypUAYKRFVFCkoHuY._C4lhSriz0
 7EWdT7MJF7xj_xESwQWhUE1xmRNRfut7B6zl_m8aJDjPGmXRMychkKVUgFRCWX0DLn4ZUMHxzu4X
 ah9Y813Jm5vpY1RVy95Xs3KkteoZbCcJxyrM3ZKkv1rtjBX2YCcUyp209zV4wj9QuHwjRBROH27h
 NY2UDbDR.Eq2o.SxfUInn4ZLAwRbyOspFvYSGKZOfBJpd9IW1_2JExn2.WyPoyLr7bGLfR9end6k
 oVfSH9gtrL3xG0rnxFFgRG_2U4FBXgqcM6sMXw0p07lNcEE75gOf57wN8Q.jxF3DPAe9vSihpICD
 xbDjmmfIfkLTJgQfM..JEgM9ddbf9dpMQP7ZK3IjFpjnyVocHVgWm8lfuxPjXSu1IWlD1awJm0Lj
 g2bWdMchjcbjZgnqELXnuq38rvUkNzvHOsnDLKqfoN5ZanC1zjQKHVLQnw8YL.4TSCJCqjgoK5Ww
 Ucdv2OAkhTlMTzoDoEAhWvevVjuWHtk79t6DaoCXDL6mCSA--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 4d37f77a-192b-46d8-b329-58ad0b97acf3
Received: from sonic.gate.mail.ne1.yahoo.com by sonic313.consmr.mail.ne1.yahoo.com with HTTP; Sat, 12 Dec 2026 11:31:53 +0000
Received: by hermes--production-ir2-7c4859dc89-4b5bc (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 8048acf8ba33f38c744cc1a0bee4760c;
          Sat, 12 Dec 2026 11:31:48 +0000 (UTC)
Message-ID: <a9ed59d9-601a-4526-8200-0f8b59fe1072@yahoo.com>
Date: Sat, 12 Dec 2026 12:31:45 +0100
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
Subject: [PATCH net-next v23 06/15] net: dsa: realtek: rtl8365mb: refactor
 VLAN 4k handling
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

