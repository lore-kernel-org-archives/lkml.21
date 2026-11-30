Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.189.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796069455;
	b=cCnZClY0sbV6awD0fSampSjK/Ha5czEEdLkKB5FsadZ1AVH5iRebOmW9RWg6XA3DHfKl
	 kLqqjBWQD4zWjD97t2l6hXh/3Z5Ud9v8MsfSJnA0U266Zih/KpqQlgCZP7A/Av+Xi5IeE
	 cz6qXaZ2iyTB16O20Ey3uQ9A0TdElD++kHFyE9S/kyJQiHcCnXIKBvnWCbf6GvsDMeTBX
	 qoDcCvdkG6awGPGr4t8ssr4OX5mUm2J+NmRsQh9GwRWeYpfmqRx5tr7QCljBv7joPODL+
	 welmWZo5/Hi5qk1cZKiihNiz/LueU0Wb/TIdTXKnA1a5jyRcwNHt2yZb/lB39rqBf8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069455;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=Ar2IRnS9iFgVILeF2e0IjZmt0pa5LW4jxu5hrVEh2v8=;
	b=0cOTVKL8EYv9v74w3D5fCcWXFzp1dOMbs6GkUFA64uXRd0oUx7GqeHoykPxT/Sv3vHVY
	 n7anOg2YPzarkqRToteZF6CUjvxsK3oRQr6zGByOApmd7DgOX13Q/BOAVx/GJPGrhT35z
	 hG5oFgDthr6aXeLxPOoe7MIYR+reCVC07LZR9k3Fe7KdGSz+5XgVG3NFEHKk4DnhlOVcF
	 bzq8DfPr1hyA/y/Sm6GOV29Nyvz1ouPLu2kPk3ECMioQHZeTID3CTduyC8h+JnfF9Pu60
	 P4NBJzvT/Btm1/GtSTFkuzAROB5AVvh2GnlBoYotI6FAY6Egy/VUql505kp1YOdMk+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=FbLZLn9H;
	arc=none smtp.remote-ip=66.163.189.147
Received: from sonic314-21.consmr.mail.ne1.yahoo.com (sonic314-21.consmr.mail.ne1.yahoo.com [66.163.189.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 143AF60A2600
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:10:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 143AF60A2600
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=FbLZLn9H
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069454; bh=Ar2IRnS9iFgVILeF2e0IjZmt0pa5LW4jxu5hrVEh2v8=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=FbLZLn9HG24fkpUex7jbHcYNqv+yi3a5TyaX6JzLoOcEGSkwgqStpb9yr+j3P0W9NqLNqKB55wqMVGyM3BZMEAkhh0LU2/91IqA4uUPjVYuzwkdYnC66ewRyW25id9zEj2nbOeZxtTMwdVpZstyPWoS+NDCphLCzspbryFZZJUtyjZgIi12ueCd9CVrzc/VY6lJzTo9BGGvtHOxNkh2FcHjbFnp5a8Lmbj/vLC++COoEYT70G0dJ6BRb41SlD+fjSw12BZlRu4+j+mwvqFj0wOE0/4M8dnwPnPT0CHRSXr9QP48jo2eSDHBnW2TCJaU9RPVPO37sohYofGKwjAFICg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796069454; bh=GS8AJx/RMPQg4qZnVNaB1ffo7cqvfyhVrGn1TCaVu8X=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=CAq3ybPMdtQ0mzrkGQ1rBkU7Z2ynyBQMwcM5PNvrbkq+kW1BhGEQPgKe97b8FlRyPfQ9H3XTe+dsxRevJrIygCf8F2B6iutkNtIZhWpi3tP5fxytwuKy9DudmbCzP6WEAkBDTZ/5mICCMw6G7LchRVgrd9aeM77hXm8zaPC6twryNedF2rtJMeV/Y8oVTaOEziRBdd3Ymg2DiMx30ZaBNfuYwQwFdFyg+bHhxgVOkRmRU+qgOFnahTXm+ub0scgUTdGQDGhmP8gX9wBn1c3ZSBHnh3k4et2u/zJ4TiOmNxHnjpwhEnEXLUUdF0i21uFF3vFD6it/fULQoylrs4kvMg==
X-YMail-OSG: Q8LVF44VM1nEbxtQI4a77Rdk3gNRyjV2C.xnQh.hiFx.Wa.vYgQc3G3ca52Z9jS
 c_opjOnnlife_pLYH39ksauUGxGDX1n38gGONxVvH9Pp4fVtVT1NSr8h2VvkoxnYIAHl_Ns5..5M
 4hUk8N_LQobuTo1U8B7yCxXr4RKyGtPmrZ5WO_Y8W3Sa3ri_9.X2emc.qwJFnEUJ_NX9GZ2OL30U
 T1buERd6RzHZt8uLjeIQowjrU8y.HXUAdB_1WgJhsm2GLFnDvWO4K0O_0atcKnbtXztdjlUkrpba
 252YImcOwFmZtTSn2Iqf1_06DMfsHB9RNYfBf_9zNJnlk7jl_fhFqy5mz7iSyFdl3NlYKbC1_v7z
 mGBaz5CBsLQFwaAknUaXrEZPIwXF.qf9GmcfnNZ6R36lbDRehowzJlOoMnYeVK90SoPQeEfAOxKz
 ugP1vF1U9aPI0NeaOaCaQjm0PQa7piiP1.V9Dnsy8R1w17_.LVTgSPhIWtDjfaM0hqanJ475xeLy
 6OX5t3I4rLCZo7YiSBnzFU1WJsWuK3UPcvEuYt3Vhhq8oxB.xLB1.8WlUfYxYjcAwFvmp5gaAcPw
 KN4HLU_kVGRSHNvilzYfKvi.b2h7leAm2bSYR1ToKv4_46X2SdtZLV80hp2RhO2XcG15wmrP8UC9
 O_vZetMPiIcQevXzrnOsh1hOh9SvfvSuiUCzmvyMKa7B4XuaSUaCOJj4Gh2fldJiN_OSfh9lqrec
 vFpItUPWZcPD9dCmpMzwHWzAjiBhM3R5euuacmC4ekFHVSdARiF.H7t._tJk0YwKsV_M.rISqCvK
 7GcpeEQQtZkqoP1Np.CRtEywBCtITEwhUieCvz3OPG2ownsD7Gt29X0o2utxUOJtckg0rGHe_ByY
 0DXIbfeeWkv3SSFTsOMsXuGyUqxD3H3ZL0ScYAES6lz.HVIf8inPoA9Aj9EUZnaoVHxGz.IbMjGZ
 MD7m.WXs4k9sMV17cIP9eA4M8RFcTZMdrMgEGJcv1gxbomz7ZE52cq4iAj06aLFmsewIhBrqtk.S
 mPX.Jdm4Xa0kp0v0RqaBPMNhIHhbKr7uDsTEKBQcCyTSLWJHJdyhpf4zTMIkk9jXi0JBYbOCkcwt
 NpnUhfVWK.pgIh9AWJMabGcgxf6gt_rwxlNCs0w4O2MRgkuLkwAJBCzv9YpfBt7I7t1Or_I8gt55
 z3J2o9rv_u3C2qBT_IW_ElQudL9eKhNqcFRX22OFsGnCgZWU0KcXucEWd.iA6ZTKXICaE7Qpe6QA
 jojcp4kVa3GlEDw_tnUhrkq6bH4FVOeYjTmBia1OqQGjgle3Hf3LerIjRgmvZOIWr5TDfODVHYPD
 pWOrn2Cc8Am3aVo8.WXk5BVvBTGXvDOfUvT_eu_PtRol38Hb2Zg0AIm.oIGqnbnQVflZ9Jij2Vns
 Xxtle5TuHdNru.JYP3nZCpFkAGr8S.Tf58y5IXsHm.9sOnd7DVnx8X6KqR0waPvK_7ryU7wzh7QR
 a1T.HEEVt0SFbcubzN8lrZHWNfrNzGkMhtPa2y4VaPK9ghG9lDiHX1nq6ZYOsBywxnY_UZnoGyWN
 W0hnArb93jdaxOu6PNsYZyF.fHqRBav3N3Sa_qZFE1aWBQcE_d.zsSExRoDBUs7MEqfwyUPGXl5C
 BLuVvGCpxmb8un8Qk0jEqzOmJs_d0GaCClDI99ayfWtLiUjAkkM2rQ_MClU2d_cQfztWxrA0l3Ss
 _jc29jJNH6JYfuFLU7_wLCp9f3MtpGUYJNYoMA6WLAQC6oYUGx5pPkWNcRatccpV24NKCbYT35Oy
 ZEGbgZ_Wz5GAX8FiHNt7jXfDgV3Q9D9nfZiGCGHLEMVLsRZiODs3zSVssRv.JiDDAogNrSYPKSVO
 4sIO50OqDTlLMSKfjq7HOMPk9JnrhYxpZ1O9NPoE_NrrgSmln_oS7MeBxJnQfc5WDKOy9tEUmCjE
 GQ.j6deS1sr7ms24vWjSYCS_nVTjlI8gBtuEDO2pNL3yPEInvWclBfR7VOfadjt_Kqibo7DXXqs_
 Yul73wRoXDPihq4zbjg4Lp0h_yR2MK_k1ggQmzU7Y_SzrUFSl0BSc03Nto7MZMIMTs8aQKSQ_GMt
 5HcftPHaGeplEFzrOrgJ4UeZBlA57YJCfWYF7bCaqyYxwrHzJFIhpOPRubaMzbzUGpGgs6dQ6S31
 ZhVuhBD_GX8VpmBkk_YqUQoJYgZcKwKRiD642m6FYzuS6TsbId3GFPPPFJW26YSxzzKB6mUZdB1R
 mhS7m92KLoXxlG11QHHIfDise4v_Ptz7NyqAq3zLh3aD5TQw3gAZgB.zg226J9MK1CjmBfbpAty3
 KSsLUDKM__xybRVePGY2BOOiMypDniK4VNxSpD.Jh00tRLHnde_Av
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: e22175f4-450b-47ec-b670-8ab58751ebed
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.ne1.yahoo.com with HTTP; Mon, 30 Nov 2026 20:10:54 +0000
Received: by hermes--production-ir2-7c4859dc89-hgxcv (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 82c3c646e092d2e85dfbaab879a3818b;
          Mon, 30 Nov 2026 20:10:50 +0000 (UTC)
Message-ID: <68d036aa-7c5c-4fe2-9fd8-048cb96d471d@yahoo.com>
Date: Mon, 30 Nov 2026 21:10:46 +0100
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
Subject: [PATCH net-next v17 07/15] net: dsa: realtek: rtl8365mb: set and get
 VLAN 4k for family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
Content-Language: pl
In-Reply-To: <236d002f-5ca5-4f12-bf5b-0ed6442e5c9a@yahoo.com>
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
(SVL) entries (known limitation). The L2 patch limits the switch to one
offloaded bridge by rejecting a second bridge with -EOPNOTSUPP.

The update visits only the VIDs in use, tracked in the vlan_4k_used
bitmap in struct realtek_priv. rtl8365mb_vlan_4k_port_set() keeps it up
to date under vlan_lock, so a toggle does not read all 4094 entries over
the slow management bus (about 5 s per toggle on an RTL8367S-VB; 20-30 ms
with the bitmap). The bitmap covers the entries written by this driver:
an entry that was already in the table before the driver loaded is not
visited. An entry that loses its last member is written back with IVL_EN
cleared, as in its reset state, so that it is not left in IVL after it
drops out of the bitmap. The rewrite itself is a separate function,
rtl8365mb_d_vlan_4k_set_ivl(), so that an error path can do a best-effort
restore of the previous IVL_EN values (without flushing L2 entries).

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
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/realtek.h        |   8 +
 drivers/net/dsa/realtek/rtl8365mb_main.c |  13 ++
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 196 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   9 ++
 4 files changed, 224 insertions(+), 2 deletions(-)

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
index 566c6bc..2f2a1b2 100644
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
@@ -277,6 +325,133 @@ int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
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
+ * override the state of the port being changed, giving the target state
+ * both on normal calls (before DSA updates dp->vlan_filtering) and on
+ * DSA's error-restore path (before DSA reverts it). The result is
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
+	/* Best effort: restore IVL_EN on the entries rewritten so far (without
+	 * flushing L2 entries). IVL_EN is switch-wide, so before the scan
+	 * every entry in use had the old value (!want_ivl) and every entry
+	 * below @failed that now has want_ivl was rewritten above. The entry
+	 * that failed is included: its write may have reached the chip before
+	 * the error was reported.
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
@@ -314,7 +489,21 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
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
@@ -322,6 +511,9 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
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

