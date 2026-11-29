Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795964856;
	b=zohjedWCKMRU1Lh4KNwtATBzmHghvDas1veorsPqnBpGLwiWM5DKl8gKDwsVpbff7sKM
	 K3fkoM+m7aKbRWO+DqOJ5vPMBOWypKO8zkDPP5jwbiHI/T09PdCPEo7T3W9wGhcLdEFDU
	 l8B9AwQdfDoJFaQE/lsvG2EjrHv3GhlNcjYP2J5YNFwVR2uKoj1lNUL3issTXFQLN9IqF
	 L/BrnZD9aNb26txZ++EH6RJIATkiJ2XbUlYfYnHksGxe4eFROsvFFOKp/z/EGbN+wHTD+
	 NWRms+R9Y1QSAT/m2Zb0mxndjtnuHk0t06oU8FTr/DpImXfryQ79YKVUfymYDL2/Yeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795964856;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=MaAIWRzKfQFl6Mu+JjQg5mM7jnxBC85/LoU3fRLVR4c=;
	b=CJ85CfYItNUZOOj59FqUoL9gsVbnjC0YsJ7x84VEjRB2h4O3AJPizwATZzBqPbLqgpdX
	 oWsJruRJC7di76/JaikvE5G9EoVgoBPo1OIlkaHFmGt0eWixCG+j1VZkKy9jfIwzmibmr
	 JstgewJp4WVDoP6k90pz1pjTMG0LrC58Su01zyi4fbB1jei+ShiwuI3GN26nooXMUwdkM
	 e7TrzJJhaOTXHO6T5zYBwIyLJnTO8xXiXr3p9hkCfml/7prT83v/gCOsYFKbCXohpUWN7
	 yYykp5xcxGXnq3EzNGuoLFB99WUuXN9xixDStCtVFlVAzDkbdSkXwCd+VrIQ82VMktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=lwgAz4wM;
	arc=none smtp.remote-ip=66.163.184.146
Received: from sonic309-20.consmr.mail.ne1.yahoo.com (sonic309-20.consmr.mail.ne1.yahoo.com [66.163.184.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27608606A336
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 15:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27608606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=lwgAz4wM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964855; bh=MaAIWRzKfQFl6Mu+JjQg5mM7jnxBC85/LoU3fRLVR4c=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=lwgAz4wM0okIU+PZ3V14b+rmqldgzsnq/lsLagYbW2L4UBG3UT1CnxW5rL1pF5QmZfvHaSVC3Wnu95cS4Pfsuy+S4JULAPf+DGdGbqXOQn1lZqAf70nSN5PcHgM9ryUv2fuWSSpcl62IeNhrmlPunZbhbWVWullFfpXACevZ4U6Ja/gUAfJXu2+OrS27zlxiC2gVyMnscqEJ8EEX2JGR8aCiTxLWZ0XnV5AmZwDlb/wDsniKJKM138FwmkPoKzb6id6ZJFuNX3wfKtv9tzdYYiiQjRLCkQY5DFr1k89L0Q9qmkddI1KCzo9ZUeHbWtQH1iMrSrKzw1VJyX6Bo4L9Xg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1795964855; bh=/SQz6dgKyYv21QPJ9eX0MXRhw7eywMlNCbCp2it8yxf=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=RA45VuVw1Ewq38fbt+Nyd0JMTphdJqZ3Ms87tPoCb1pwXQ4ucrThDIfO/X2OdLgFyDkW3mCzyUD10BuWs3TjX/d40O0kmJ6W3X+wKxDyvrBIlFKZCOhk4o0tWxxDgeIAcStErZD2bWHH9Xe3CGOSiH2HG0QbVTXnlvNGfGexFg6fMaLNQ2OQNIWupiHwpSdeeAGrFT55srW4Frf00cH63SfNIJMUsIP9NjnRFbFSp3G14yBddzvOMg5EQ3tG++g3CuoD1kljFGXA9kha8yUDcnHYHvHKxsSh+Iua/u0TtmVTFvglwzlzkG3CcSiLEfsDyrcY6u+u35uCjG2zoaoN7Q==
X-YMail-OSG: cnl9cDoVM1kBy23jA.wT8gZY7kxt5KyuUr.wTDw0inxlK_xF.Sv3QoLAywZRlOs
 _lbkVCWZyXKzlzPeruyTjuUJfO8E6bcbESDbK6H1P66cpmVQSK1ybs1amXa3JpP.80jSGunoCPAi
 GAAC8WafA8p1_3jQZ6q..hQlGMKInBTxYMV_jCmTjP4OCbJGrS3WZ5oD4e78LS8XL6IH96fgTsui
 oqMNIu6GZO7RAMUAgEebIQzL5Fdh2yzwiDFRlagrgAK8AJnC8xkeeryHW0TkQpC0wseszNapKHXm
 Ixht6PMeGqDbM4uBe5R8a9PRJYk3y_htbNoeLKTwmt0Fnw_kbO8hAGsnp13Y77GWkgo.mPI7VFYg
 jUmMvSh0BGA6_O3AX010hKnsIKRGKY8.kcB.EgF7TC5Xf_G2CULUL44O7tBrwRfzsKDVbaW03ylE
 InAiHrai1t9AFdeM_HcmU47aqOBklH6sATrqBrEkDG3BpUaQdWdoM4HMjaqFI7KxH155i9SHiJOt
 6ZnvNrbmguVdd.8sJhGY_2.SelqhfgWxSTYeGeObdauA5jvMTMENV4xXcBvFVV2TPtv1oJBlqBOb
 _NCO1OZcWWDjtXfKNhUplqutqqdMlkTMjqVw2BEPySA.1JEy.JGv096fyJk2E9bfQvBupPbigBpZ
 yhWBLQg_ujT8vE9MoYkv8L5Y5tAg17uoNW52qFmb7Sb9m.pak02HtXAyggOlHd8nE_6FuJniGwCO
 2AVeRL1k0asf7aFM9Q9IOds0IFBFdaadW6SRkTMjlFXfo0.8oNS1Vot5eK3RLLnJOad9ArdLqD.S
 ezmNGok_5bg_QiJAJF_yZhxKg46f5uyvAc9LREKFaDL2.Fvmp1sQMU1iZJJKijLxb5sipw5P8.mn
 F9pCK1kNrIGLbikDJb7MEAd9fvlK3luT2J1q5MOPjrlOwZM6_1Y5VD7Q24AVUyrYY9apnM11PHtF
 xiEXq6Py2MC1Poz_IWpkcu.MiXxNFBEs4R9AItEW_r6AOJCMe1Y2_CaytbRjZ6po44MN.JXk5Xf5
 1CYvpHfZGVsQJFEZRLDay44dryknd7jDd2fLi_78G4EYCh84KKBg.0Ef.87DEZM85QwX3hQiDpKC
 hTU_h1x9SJgvatF3h7fdwp7uA3QcDfnC1_1uZcCp_flbEXLS.9kJJR0KO7fYPpldj_BUJX8Rycat
 A6h510tbk_.tzGr95YmimzrhTdVa4IKVtwnDwivE700NiArTOCXDNhr4Nn375mEsz8AaSR227FAQ
 5e_flXLNO5x5aP4qoyfb5BkRXuwAr0HR0r1BCj0j5vAw70hDJWx4OYYSioqrlDdEiZWynEIcxy83
 8lcq_T58vpqccLGgV9GATeqqM.IPWw6emrNYmNHPMnvSD_v9kyiX3LUalT_kKw0RPRFFGDuxO_1R
 MXkyU1ZekN.o6DWzOWZIs8k8SjgulvBWlUO7rA1psfKwAitH9mpi3fs2NLcPmQZlQoTRIL4RzcBl
 FB23jKaoC2Ky7l3bv_WnOHMN8YC8toMt0um6sx6CS5.ohLs20TRjyAsQt5AQdaIF4vkz_i65TDnw
 IpbNmX5eEcL52BODDIZJqRftWwJH0onOGQVRxevDTCTHBI3Y2GXrs3wCJ_yTU4EJjERzAenerplA
 H6Oia.iJz6loGfEc1kSP5UcfiyhkzgX.8jGKcz5I9JgR7oiCHjZGuTPmz1ixbupTrhSq1yKXE_hu
 pszxxDgcB9wCvM05A04jQze9OYHMdRMbuf0roXXiyBp8ZP9DKP3vH2.k4G2VWC6hE9W445CRmx4A
 BrOYI78XpJ2eO9G_WoBarpDHQkdICFyUWDzZBE7Av4BeXEvGohxnTnej7XzGQo3MJ3fohSQiMD_5
 bd_qbJsISPNmcrI4M5K.OzHWVEqB20qbJ7yH6KMoyiskSsCcdcWcI36NmizgoubQHI3stDsIGwEL
 hmXAUEHmFHykriI4exM1Cnq7pRsD6pf.lKAHUN4bTpPTp4bhx1zxe3eWODhWsFL9jnT2xxO1S4pt
 SL2k4Xh1fvGjWbL_FixJ_X9Rnef82bVE0lkWwHjdkWiGsluyd9zH8i0MYIulnZkxLah_DY.AkIRP
 8g7pv1D852Sl4WsbP46OWDOLHCQlSLKw_1iHyv10ZG15e3nNUV3BdpouZ3J10.2xaSKVcnvobaQY
 mSQQIlRa_8e.h27TU.wg2eQPEhzDXIaVX0JNrfqW5WgTIXps0GWRZtnuW4chQpkrzmIVJ1IYkogl
 Ep9WdCZmpAe3ezNGYkTH1F5QZqwYzyTAuH5GmSG4HYKWf76YibivBO0PAy9UNdY0SAf2pf_Uyf_E
 qLMpSVZ6S.XfKklb0PdXO8ji68gOF2Fx_gn_EByI_s4.C
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 0e7373f0-9ef7-4081-a0b3-7650391a5a00
Received: from sonic.gate.mail.ne1.yahoo.com by sonic309.consmr.mail.ne1.yahoo.com with HTTP; Sun, 29 Nov 2026 15:07:35 +0000
Received: by hermes--production-ir2-7c4859dc89-jbbfn (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0a821a143201cffd980a6992ca5d6f5e;
          Sun, 29 Nov 2026 15:07:31 +0000 (UTC)
Message-ID: <388e3024-0731-4113-a25a-1e739d6a0c39@yahoo.com>
Date: Sun, 29 Nov 2026 16:07:29 +0100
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
Subject: [PATCH net-next v16 07/15] net: dsa: realtek: rtl8365mb: set and get
 VLAN 4k for family D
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

The hardware structure of 4K VLAN table entries has changed between
silicon families. Family D's CVLAN entry is two 16-bit words rather
than three: there is no third word extending member/untag past bit 7,
and no priority/meter fields at all. The FID field is restricted to a
narrower 2-bit width. The chip itself supports both IVL and SVL.

IVL_EN (bit 3, versus bit 14 on family C) follows vlan4k->ivl_en. On
family D, rtl8365mb_vlan_4k_port_set() enables it while any user port
has VLAN filtering enabled (dsa_port_is_vlan_filtering()), so that
static and learned FDB/MDB entries use the same key. Family C keeps IVL
always enabled, as before.

When a vlan_filtering change flips this switch-wide state,
rtl8365mb_d_vlan_4k_refresh_ivl() updates IVL_EN across the active 4K
entries, so existing VLANs, including those programmed before filtering
was enabled, switch between SVL and IVL immediately. Changes that leave
the state as it is do not touch the table.

After a successful switch-wide IVL_EN change, flush the dynamically
learned L2 entries on every user port, so that none learned with the
previous SVL/IVL key remains, whatever the chip does on its own. Such
entries must not occupy LUT slots or become visible again after a later
toggle.

Do not advertise vlan_filtering_is_global: ingress and egress VLAN
filtering remain per-port, and only the learning key used by active VLAN
entries follows a switch-wide policy. VLAN-unaware traffic is meant to
use the SVL key with VID 0, which the L2 patch implements together with
port-based FID 1. Because the policy is switch-wide, if a VLAN-aware and
a VLAN-unaware bridge share the switch, the VLANs of both use IVL and the
learned entries of the VLAN-unaware one no longer match its static VID 0
(SVL) entries. The L2 patch limits the switch to one new bridge number,
but a bridge numbered by another switch can still be offloaded here. This
is a known limitation.

The update visits only the VIDs in use, tracked in the vlan_4k_used
bitmap in struct realtek_priv. rtl8365mb_vlan_4k_port_set() keeps it up
to date under vlan_lock, so a toggle does not read all 4094 entries over
the slow management bus (about 5 s per toggle on an RTL8367S-VB; 20-30 ms
with the bitmap). The bitmap covers the entries written by this driver:
an entry that was already in the table before the driver loaded is not
visited. An entry that loses its last member is written back with IVL_EN
cleared, as in its reset state, so that it is not left in IVL after it
drops out of the bitmap. The rewrite itself is a separate function,
rtl8365mb_d_vlan_4k_set_ivl(), so that an error path can restore the
previous state.

Reusing the three-word family C layout on family D would read a third
word that does not exist as a distinct table word on family D's die.
Whatever data happens to be in that register would be folded into
member/untag bits [10:8] on read, and written back on every
read-modify-write cycle in rtl8365mb_vlan_4k_port_set(). Give family D
its own two-word pack/unpack instead, which matches the vendor switch API
for this chip family (it writes only 0x0510/0x0511 for a CVLAN entry):
add rtl8365mb_d_vlan_4k_read() and rtl8365mb_d_vlan_4k_write(). The
shared code reaches them through the vlan_4k_read and vlan_4k_write
pointers in struct rtl8365mb_family_info, so the pack/unpack code needs
no is_d() check.

Nothing points to them until the family D info is added together with
the chip table entry in the last patch. Until then they are not static
and are declared in rtl8365mb_vlan.h, so that the build does not warn
about unused functions.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/realtek.h        |   8 +
 drivers/net/dsa/realtek/rtl8365mb_main.c |  13 ++
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 194 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   9 ++
 4 files changed, 222 insertions(+), 2 deletions(-)

diff --git a/drivers/net/dsa/realtek/realtek.h b/drivers/net/dsa/realtek/realtek.h
index dacb780..fda385e 100644
--- a/drivers/net/dsa/realtek/realtek.h
+++ b/drivers/net/dsa/realtek/realtek.h
@@ -8,6 +8,8 @@
 #ifndef _REALTEK_H
 #define _REALTEK_H
 
+#include <linux/bitmap.h>
+#include <linux/if_vlan.h>
 #include <linux/phy.h>
 #include <linux/platform_device.h>
 #include <linux/gpio/consumer.h>
@@ -65,6 +67,12 @@ struct realtek_priv {
 	 * deleting port VLAN memberships and PVID configurations.
 	 */
 	struct mutex		vlan_lock;
+	/* VIDs with a non-empty 4K VLAN entry written by rtl8365mb on family
+	 * D (left empty by other chips and drivers), protected by vlan_lock.
+	 * Lets a switch-wide update visit only the entries in use instead of
+	 * reading all 4094 over the slow management bus.
+	 */
+	DECLARE_BITMAP(vlan_4k_used, VLAN_N_VID);
 	/* l2_lock is used to prevent concurrent modifications of L2 table
 	 * entries while another function is reading it. l2_(add,del)_mc
 	 * is an example that first read current table entry and then
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index c41b2d4..208d7b9 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -2332,8 +2332,21 @@ static int rtl8365mb_port_vlan_filtering(struct dsa_switch *ds, int port,
 	if (ret)
 		goto undo_set_framefilter;
 
+	if (rtl8365mb_is_d(priv)) {
+		mutex_lock(&priv->vlan_lock);
+		ret = rtl8365mb_d_vlan_4k_refresh_ivl(ds, port, vlan_filtering);
+		mutex_unlock(&priv->vlan_lock);
+		if (ret)
+			goto undo_egress_mode;
+	}
+
 	return ret;
 
+undo_egress_mode:
+	/* The previous state was the opposite of the new one, see below */
+	(void)rtl8365mb_port_set_vlan_egress_mode(priv, port,
+		vlan_filtering ? RTL8365MB_VLAN_EGRESS_MODE_REAL_KEEP :
+				 RTL8365MB_VLAN_EGRESS_MODE_ORIGINAL);
 undo_set_framefilter:
 	if (prev_accepted_frame != accepted_frame)
 		rtl8365mb_vlan_port_set_framefilter(priv, port,
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
index 566c6bc..e923c7f 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
@@ -47,14 +47,19 @@
  */
 
 #include "rtl8365mb_vlan.h"
+#include "rtl83xx.h"
 #include "rtl8365mb_table.h"
 #include "rtl8365mb.h"
 #include <linux/if_bridge.h>
+#include <linux/if_vlan.h>
 #include <linux/lockdep.h>
 #include <linux/regmap.h>
 
-/* CVLAN (i.e. VLAN4k) table entry layout, u16[3] */
+/* CVLAN (i.e. VLAN4k) table entry layout: u16[3] on family C, u16[2] on
+ * family D
+ */
 #define RTL8365MB_C_CVLAN_ENTRY_SIZE			3 /* 48-bits */
+#define RTL8365MB_D_CVLAN_ENTRY_SIZE			2 /* 32-bits */
 #define RTL8365MB_CVLAN_ENTRY_D0_MBR_MASK		GENMASK(7, 0)
 #define   RTL8365MB_CVLAN_MBR_LO_MASK			GENMASK(7, 0)
 #define RTL8365MB_CVLAN_ENTRY_D0_UNTAG_MASK		GENMASK(15, 8)
@@ -66,6 +71,10 @@
 #define RTL8365MB_CVLAN_ENTRY_D1_METERIDX_MASK		GENMASK(13, 9)
 #define   RTL8365MB_CVLAN_METERIDX_LO_MASK		GENMASK(4, 0)
 #define RTL8365MB_CVLAN_ENTRY_D1_IVL_SVL_MASK		GENMASK(14, 14)
+/* Family D CVLAN entry, word 1 (family D has no word 2) */
+#define RTL8365MB_D_CVLAN_ENTRY_D1_IVL_EN_MASK		GENMASK(3, 3)
+/* FID_MSTI in the vendor API: the same bits hold the FID or the MSTI */
+#define RTL8365MB_D_CVLAN_ENTRY_D1_FID_MASK		GENMASK(1, 0)
 /* extends RTL8365MB_CVLAN_ENTRY_D0_MBR_MASK */
 #define RTL8365MB_CVLAN_ENTRY_D2_MBR_EXT_MASK		GENMASK(2, 0)
 #define   RTL8365MB_CVLAN_MBR_HI_MASK			GENMASK(10, 8)
@@ -231,6 +240,45 @@ int rtl8365mb_c_vlan_4k_read(struct realtek_priv *priv, u16 vid,
 	return 0;
 }
 
+int rtl8365mb_d_vlan_4k_read(struct realtek_priv *priv, u16 vid,
+			     struct rtl8365mb_vlan4k *vlan4k)
+{
+	u16 data[RTL8365MB_D_CVLAN_ENTRY_SIZE];
+	int val;
+	int ret;
+
+	ret = rtl8365mb_table_query(priv, RTL8365MB_TABLE_CVLAN,
+				    RTL8365MB_TABLE_OP_READ, &vid, 0, 0,
+				    data, RTL8365MB_D_CVLAN_ENTRY_SIZE);
+	if (ret)
+		return ret;
+
+	/* Unpack table entry */
+	memset(vlan4k, 0, sizeof(*vlan4k));
+	vlan4k->vid = vid;
+
+	/* member/untag: d0[7:0]/d0[15:8] on both families. Family C
+	 * extends these into data[2] bits [2:0]/[5:3] for its 9th-11th
+	 * ports; family D represents ports 0-7 in the first word and has
+	 * no third table word, so data[2] must not be read.
+	 */
+	val = FIELD_GET(RTL8365MB_CVLAN_ENTRY_D0_MBR_MASK, data[0]);
+	vlan4k->member = FIELD_PREP(RTL8365MB_CVLAN_MBR_LO_MASK, val);
+
+	val = FIELD_GET(RTL8365MB_CVLAN_ENTRY_D0_UNTAG_MASK, data[0]);
+	vlan4k->untag = FIELD_PREP(RTL8365MB_CVLAN_UNTAG_LO_MASK, val);
+
+	vlan4k->fid = FIELD_GET(RTL8365MB_D_CVLAN_ENTRY_D1_FID_MASK,
+				data[1]);
+	/* Family D has no priority/meter fields in this entry -
+	 * left zeroed by the memset() above.
+	 */
+	vlan4k->ivl_en = FIELD_GET(RTL8365MB_D_CVLAN_ENTRY_D1_IVL_EN_MASK,
+				   data[1]);
+
+	return 0;
+}
+
 int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
 			      const struct rtl8365mb_vlan4k *vlan4k)
 {
@@ -277,6 +325,131 @@ int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
 				     data, ARRAY_SIZE(data));
 }
 
+int rtl8365mb_d_vlan_4k_write(struct realtek_priv *priv,
+			      const struct rtl8365mb_vlan4k *vlan4k)
+{
+	/* Bit 2 of word 1 is SVLAN_CHK_IVL_SVL in the vendor API; like
+	 * the other bits not described above, it is written as zero, as
+	 * the vendor API does for this chip family.
+	 */
+	u16 data[RTL8365MB_D_CVLAN_ENTRY_SIZE] = { 0 };
+	u16 vid;
+	int val;
+
+	/* Pack table entry value */
+	val = FIELD_GET(RTL8365MB_CVLAN_MBR_LO_MASK, vlan4k->member);
+	data[0] |= FIELD_PREP(RTL8365MB_CVLAN_ENTRY_D0_MBR_MASK, val);
+
+	val = FIELD_GET(RTL8365MB_CVLAN_UNTAG_LO_MASK, vlan4k->untag);
+	data[0] |= FIELD_PREP(RTL8365MB_CVLAN_ENTRY_D0_UNTAG_MASK, val);
+
+	data[1] |= FIELD_PREP(RTL8365MB_D_CVLAN_ENTRY_D1_IVL_EN_MASK,
+			      vlan4k->ivl_en);
+	data[1] |= FIELD_PREP(RTL8365MB_D_CVLAN_ENTRY_D1_FID_MASK,
+			      vlan4k->fid);
+	/* No priority/meter/member-untag-extension fields exist in
+	 * family D's 2-word entry - data[1] and data[0] above are
+	 * the whole entry, and data[2] is not part of it at all.
+	 */
+
+	vid = vlan4k->vid;
+	return rtl8365mb_table_query(priv, RTL8365MB_TABLE_CVLAN,
+				     RTL8365MB_TABLE_OP_WRITE, &vid, 0, 0,
+				     data, RTL8365MB_D_CVLAN_ENTRY_SIZE);
+}
+
+/* Family D has no EFID. Use IVL while at least one user port is VLAN
+ * filtering and SVL otherwise. The family D L2 helpers added later in the
+ * series use the matching key for static FDB/MDB entries. @port/@filtering
+ * override the state of the port currently being changed, as DSA updates
+ * dp->vlan_filtering only after the driver callback returns. The result is
+ * switch-wide: a VLAN-unaware bridge that shares the switch with a
+ * VLAN-aware one also gets IVL (known limitation).
+ */
+bool rtl8365mb_d_want_ivl(struct dsa_switch *ds, int port, bool filtering)
+{
+	struct dsa_port *dp;
+
+	dsa_switch_for_each_user_port(dp, ds) {
+		if (dp->index == port ? filtering :
+					dsa_port_is_vlan_filtering(dp))
+			return true;
+	}
+
+	return false;
+}
+
+/* Set IVL_EN of every 4K entry in use to @want_ivl. Callers must use it only
+ * for a change of the switch-wide state (see
+ * rtl8365mb_d_vlan_4k_refresh_ivl()), so that every entry in use holds
+ * !@want_ivl on entry. Must be called with &priv->vlan_lock held.
+ */
+int rtl8365mb_d_vlan_4k_set_ivl(struct dsa_switch *ds, bool want_ivl)
+{
+	const struct rtl8365mb_family_info *fi;
+	struct realtek_priv *priv = ds->priv;
+	struct rtl8365mb_vlan4k vlan4k;
+	struct dsa_port *dp;
+	unsigned int failed;
+	unsigned int vid;
+	int ret;
+
+	lockdep_assert_held(&priv->vlan_lock);
+
+	fi = rtl8365mb_get_family_info(priv);
+
+	for_each_set_bit(vid, priv->vlan_4k_used, VLAN_N_VID) {
+		ret = fi->vlan_4k_read(priv, vid, &vlan4k);
+		if (ret)
+			goto rollback;
+		if (!vlan4k.member || vlan4k.ivl_en == want_ivl)
+			continue;
+
+		vlan4k.ivl_en = want_ivl;
+		ret = fi->vlan_4k_write(priv, &vlan4k);
+		if (ret)
+			goto rollback;
+	}
+
+	dsa_switch_for_each_user_port(dp, ds)
+		rtl83xx_port_fast_age(ds, dp->index);
+
+	return 0;
+
+rollback:
+	/* Best effort: restore the entries rewritten so far. IVL_EN is
+	 * switch-wide, so before the scan every entry in use had the old
+	 * value (!want_ivl) and every entry below @failed that now has
+	 * want_ivl was rewritten above. The entry that failed is included:
+	 * its write may have reached the chip before the error was reported.
+	 */
+	failed = vid + 1;
+	for_each_set_bit(vid, priv->vlan_4k_used, failed) {
+		if (fi->vlan_4k_read(priv, vid, &vlan4k))
+			continue;
+		if (!vlan4k.member || vlan4k.ivl_en != want_ivl)
+			continue;
+		vlan4k.ivl_en = !want_ivl;
+		fi->vlan_4k_write(priv, &vlan4k);
+	}
+	return ret;
+}
+
+/* Must be called with &priv->vlan_lock held. */
+int rtl8365mb_d_vlan_4k_refresh_ivl(struct dsa_switch *ds, int port,
+				    bool filtering)
+{
+	bool want_ivl = rtl8365mb_d_want_ivl(ds, port, filtering);
+
+	/* The scan visits every entry in use, so do it only if this
+	 * change flips the switch-wide state, not for each port of a bridge.
+	 */
+	if (want_ivl == rtl8365mb_d_want_ivl(ds, -1, false))
+		return 0;
+
+	return rtl8365mb_d_vlan_4k_set_ivl(ds, want_ivl);
+}
+
 static int
 rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 			   const struct switchdev_obj_port_vlan *vlan,
@@ -314,7 +487,21 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 		vlan4k.untag |= BIT(port);
 	else
 		vlan4k.untag &= ~BIT(port);
-	vlan4k.ivl_en = true; /* always use Independent VLAN Learning */
+
+	if (!rtl8365mb_is_d(priv))
+		vlan4k.ivl_en = true;
+	else
+		/* An emptied entry goes back to its reset state, so that
+		 * it is not left in IVL after it leaves vlan_4k_used.
+		 */
+		vlan4k.ivl_en = vlan4k.member &&
+				rtl8365mb_d_want_ivl(ds, -1, false);
+
+	/* The write may reach the chip even if an error is reported, so mark
+	 * a populated entry as used before writing it.
+	 */
+	if (rtl8365mb_is_d(priv) && vlan4k.member)
+		set_bit(vlan->vid, priv->vlan_4k_used);
 
 	ret = fi->vlan_4k_write(priv, &vlan4k);
 	if (ret) {
@@ -322,6 +509,9 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 		return ret;
 	}
 
+	if (rtl8365mb_is_d(priv) && !vlan4k.member)
+		clear_bit(vlan->vid, priv->vlan_4k_used);
+
 	return 0;
 }
 
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.h b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
index 009b127..f6230eb 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.h
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
@@ -24,6 +24,10 @@ int rtl8365mb_c_vlan_4k_read(struct realtek_priv *priv, u16 vid,
 			     struct rtl8365mb_vlan4k *vlan4k);
 int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
 			      const struct rtl8365mb_vlan4k *vlan4k);
+int rtl8365mb_d_vlan_4k_read(struct realtek_priv *priv, u16 vid,
+			     struct rtl8365mb_vlan4k *vlan4k);
+int rtl8365mb_d_vlan_4k_write(struct realtek_priv *priv,
+			      const struct rtl8365mb_vlan4k *vlan4k);
 
 int rtl8365mb_vlan_port_get_pvid(struct realtek_priv *priv, int port,
 				 u16 *pvid);
@@ -43,4 +47,9 @@ int rtl8365mb_vlan_4k_port_del(struct dsa_switch *ds, int port,
 int rtl8365mb_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
 				 struct netlink_ext_ack *extack);
 int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid);
+
+bool rtl8365mb_d_want_ivl(struct dsa_switch *ds, int port, bool filtering);
+int rtl8365mb_d_vlan_4k_set_ivl(struct dsa_switch *ds, bool want_ivl);
+int rtl8365mb_d_vlan_4k_refresh_ivl(struct dsa_switch *ds, int port,
+				    bool filtering);
 #endif /* _REALTEK_RTL8365MB_VLAN_H */
--
2.53.0

