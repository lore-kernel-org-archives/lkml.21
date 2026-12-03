Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.191.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263901;
	b=CW4WKKe6iWP22WOm2WQMUScbbjDqr1nhjpxv1wJ5vXbgjPsEDrct8EfF6sked/qlGnZ+
	 +wvTo40n88kHRtn1dO5KyV/BdlHr+wWB0XenIOIr7O1tAe/vhC8SN1QN3qXXqGaXa/oSm
	 SHnmKgh26scKwlwxF1YHjfckDvr8gWUdwYwLUM1eVDxUyejWqzpOZacs+Jekia0Hum2bY
	 BYfrGDaU45Q8one4MZNK0kVFZ8wG+9eLZtHL4URoNVcGTsmA45hTkdPwmu6z2cRouvOaB
	 rHvwVjRwwmYs70qtC/FlxCGxhHSaWFr0FSzdQC5cZrwor3sNH/akbiPqSSa5JEEqFDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263901;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=uVeQOGO4N8sNzDQywewiKx1ArU2P3TuVzBcQ5e/8x0U=;
	b=VE9S/PmGgHitrdtPsSWgsAUmNadzFFOS9jUUqubJJgI/OZSS4LpRxfB7O1cNrE8/8yAL
	 bWsPfaujAnGmdH1FtzAzPtlfSk/EtHA0E2QX2PprUkhFxfGwNJnGemleBUl87uQWSXHdK
	 d45YXeifPoN9GYLOlP1QW59fKYfZyYF6KjA2FIvHPOJK4JXdUjuJmilwA35OtRYZOcwWF
	 hPaLzlPm+8UEA8ydR3g3Z+1sS9t25S4qd4GrrCFA41e03LciNljJdPxa2+FWRD1+yxEBG
	 f0cj7xSW3d6HTwr2plH3aNjVKIWcYR0D0aXUVgITSTJzcHoeENU7AOPNLaBUWDFnVvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=FqksBGiR;
	arc=none smtp.remote-ip=66.163.191.206
Received: from sonic312-25.consmr.mail.ne1.yahoo.com (sonic312-25.consmr.mail.ne1.yahoo.com [66.163.191.206])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81A1606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:11:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81A1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=FqksBGiR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263900; bh=uVeQOGO4N8sNzDQywewiKx1ArU2P3TuVzBcQ5e/8x0U=; h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type; b=FqksBGiRV70LNZVmGbFsmYwlUj4OmpgLSi/zwvl4fc1kFFycuW4GvBQzTQ9BhcLWemvL6clp1QIJa7q+wUwWUj3KMJJZApxeFvbHpissLOn9+/p5hJIe1V+NxEZOA/hFB8olkO9l6hUXniGDno1icLFO+stD362JX0rZAybpPuRpcP+bbdsfqgPDmQQswzVHadEEvCbJgfmd8oj5kJ+iEmRe5XDsI9S8sYh2WtABqV8LQZKMs3B9Vx5EISZsU92p6zBJbRPBE5PHdxPy8WtV0ZAOBskbSDhDZPvFx+41dWMSSGYQadRHTq4lE4u9zWJZCrC62oaFKrw0HGA38PREaA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048; t=1796263900; bh=FCz3lFtqj69iU3qxdNvEdf4j5S/LQTFBMjviJTRNHLJ=; h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=iFsYsdjfYpnBvEvQw8GiD2OuKL0u/vu/3JSSDiC2D2ZGywynVS3PrhBEbWIHBxsY9S2qO3eEvuKxsXuo4Eg2XMfXWpU4+elXiCbKNUOKg0luFsn0rKql/pQXrlepHMRTIq9GKapHtnJu94o+b0e7dklgMB7mfd6qsZsPmw0iwpF7LbhLhtES/3a+GgQyCPmJlymr10zQHpiBaCAY/NPMrSLmgdEAcCf8zzCWbwurlNEtoWs1g01RKjgbAbv9006+ypkNAB9q6jhYu7RtprM3iu1j29VOaQUtqwF9Vr9dYkP9BqIkfTog0SxWMuWFc/9KW+/wtllLDIC8HMM0SIT4aA==
X-YMail-OSG: 1iugE3EVM1mh.4Ta_CjJIvuFC66IRqOGiyVKWIQyBhY7RVChE3Iq1gVrQVGAoYE
 HwiNrZzAkIKzFuznvKNcWDcqVfZSYiW07NOzQp64fXl0h9T2.NbHR9F_H.Cm0qdvJTG462kKQvA7
 MIUn0gXJOghD8_B6LsPhTVw7cdkJicoVIC_tX90gjvo_WXMuz3eS62ibQi5kRnuTH3opNKUgy6qu
 FifWKawjBslGXc_5yvIbCjdbdzK4odmEPEX2xEctzClxAsWTjNkkwrkXsfdYPCkS3E5B8D1QDT9O
 jyC6LS9vLMWa_Z.yPdnP5EajT1KtZ3MIFRiU.DQzZqVSw5z_Z4qJPgkRMPN9Q6shNXJ1YZy.XDeY
 oAx8AFWmvXWtMTKt2JppdB_ICcKde_q7apUldkYnQr6t2eDIAzgEJxHD2GvT_AAEmfVzlfcDxb5V
 pwke._SxuXinT97U3ilnbpn9yogUQZd1T1_3cuQu1IdMtb3a1XfN5pqiXhOKRgebtGapuUfymoo7
 OJeo22LoeZGlRgABK83gDFFvELrJODgaxObhRBSktxyjkNoqFHCydczOsg5Pp2_HosfNOx0p6l0C
 ZZwJsy5sEXuRo665TUt8PrFebn5Rl48g00xxJHBcSpkHccP0cka3JQTNEHAW0hH_7n241qjzOmNn
 GxZJT8Pj6cjNjtMxCsgEjrgo481SnM8vnU.ArrFCL_0dCc13RM7dPLz9iOwJ2pwoq1NgLSFwlnR5
 2a7uTRziXef37HQ5hl8.McXFYMpL16U1uQKeOdmom_sD2G6UoeqH0uftbrV1l1pN6bpGx5UVmuMM
 JOjRn6rLM8ANj4.MloIicUJzxZg7J99nlLAyQikI4Ft_MR9u5wCkKhvmot6Q.w9Sqzx4nphqs4Qz
 3_YdbT.GDZrkphWJ3U7DLofxLd1UWdRpgXp7lnaiocqfDbPoKTrgx9bPmZOZ1jmG16x_3GkFZUAQ
 VZFQgJCQjdOAzayGqBNqu2Hcy_nzTzBOA2B8fuLtTYcxY4UdUQZ77h0k9OS4M8aWyUgI1SApCzI5
 MZnFjaIE_Hn8XFKpIlW6w77nqOj0xDQ9pNTrZVe7YhJN7vkRPm.cLYOKUIWQwRYR1Nfj37ks77G5
 GSkDHUOCcM8PxcvppoaHptHV0B.y7mRbgEElzcuBylrCkOXhku2904zo4L0bdbhVxOvIxpzajgW6
 uYlU0mc5B72CTYaEe1rLjtVuAWCYNi6ckPV1p2gbEykbD3sBw_tav6uEKYh.PDt15TnwAt8eqKij
 6_iE63QPfDnctEDPsegmlgQnPSxX98CuXZ3UwB.FbkDsmlre9fLjZv3.D.Pv9pMjDbb6EfoJSV1w
 STbyoE99XlxRTUZ7T4exfev4.nXFvwu9NvZ1maKaMp9Z23Xu6GsVUwgvB_59UEU.777lexkEuhG5
 kQqZM0vLKKX79aDoVe9V3qqF1d__UJ_nNyPA68BLv39goMTy_uqY8SW_KW1.dprd9CHolC8KHOek
 6wEzEwQjQYZVV4rzDxDJsxIxh1dOH_zXIR.2zLtLJx_0JrQ3sFUPBAc_fkYl_b7Ul1FxXShTKQZZ
 NX4x2Myd5lRNUgv3Zpa2Thrjk0tlaEauME2WEW.o_N65a1pqn0eHS3uOAlU3YmtxpeXRJb8xgw.S
 gW6eZT76anfSp66VmNvKTmPMsyMyOeLoQFc65bqKPrjt7w.1sYcb4v.wvmo8vuX0Q8j5cfjFTAyM
 CHaOIBUqwvMDMfPEhWADQW78njUb5hPNoZhLYHFon9iNpKP.pc.cofbjArAlUY1LlmTS6VQ0TOs7
 Rl5seOatB6jnYQfZpc4yDRfvgiFKeGJnuPFn7TMedx0X65xCAsX862OyNJi6Upaf2OKbkWq8qyBy
 Kg4QJ4rVh9aNUqZdP9rIikVf9dVejkSDAdXRP1NoT1q4kQaPhBMpdoIDs.9bwwB.xGjzzLIY2hek
 T5rM4kKAzRwqzhxY6koJzHXWemDkDI9AOzweL4qPQ2lmybNz5bjKGuaz44RPonG4vRtnEp_U5_5H
 TsgmEFof8cPmDEudiAMKLAeVERF4JmDMbqr9xDLXBp34P5lKUDNN5X47BwPYhf.AIMklu9Mdok5h
 q4zMjTEaTLKZManOMkmIUdfkKl1Ecj0WZp73LO11PhF4.9Zy.I2HaTSlHd08t2RE.BfHJWsj9iwO
 h5dYth.opXycz9NjREydinmF4Ch2bY_HwcVnwTvhEQw7W8vVEyln8CA1MMJWA5F.ZY6snLLF.p1O
 lpdzS3k37FakxA8ydTWoZcajmRY7hIS.e8OGw0FHj7M06.yAtK87hRjfnDpX8c44lOzy6a340cfY
 XjTy17Ryzhf2lEYcnH6bemEKRsGv6c61KPZA6lgyykA--
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 9dfbbb8a-45f5-4afe-8923-d2a28b10e59b
Received: from sonic.gate.mail.ne1.yahoo.com by sonic312.consmr.mail.ne1.yahoo.com with HTTP; Thu, 3 Dec 2026 02:11:40 +0000
Received: by hermes--production-ir2-7c4859dc89-cgshs (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID e1e8690fa08bb975a793d5631df8af9d;
          Thu, 03 Dec 2026 02:11:34 +0000 (UTC)
Message-ID: <f57b22af-0b80-444b-a538-a30811fa2111@yahoo.com>
Date: Thu, 3 Dec 2026 03:11:29 +0100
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
Subject: [PATCH net-next v19 07/15] net: dsa: realtek: rtl8365mb: add VLAN
 4k/IVL for family D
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
rtl8365mb_d_vlan_4k_set_ivl(), which does a best-effort restore of the
previous IVL_EN values if a read or write fails part way through, without
flushing L2 entries, and logs any entry it could not restore.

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
the chip table entry in the last patch. They are non-static and declared
in rtl8365mb_vlan.h because struct rtl8365mb_family_info in
rtl8365mb_main.c references them.

Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/realtek.h        |   8 +
 drivers/net/dsa/realtek/rtl8365mb_main.c |  13 ++
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 202 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   7 +
 4 files changed, 228 insertions(+), 2 deletions(-)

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
index 2e35452..d1f1b4a 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -2333,8 +2333,21 @@ static int rtl8365mb_port_vlan_filtering(struct dsa_switch *ds, int port,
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
index 566c6bc..ca2815b 100644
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
@@ -277,6 +325,139 @@ int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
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
+static bool rtl8365mb_d_want_ivl(struct dsa_switch *ds, int port,
+				 bool filtering)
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
+static int rtl8365mb_d_vlan_4k_set_ivl(struct dsa_switch *ds, bool want_ivl)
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
+		if (fi->vlan_4k_read(priv, vid, &vlan4k)) {
+			dev_warn(priv->dev, "VID %u: IVL_EN rollback read failed\n",
+				 vid);
+			continue;
+		}
+		if (!vlan4k.member || vlan4k.ivl_en != want_ivl)
+			continue;
+		vlan4k.ivl_en = !want_ivl;
+		if (fi->vlan_4k_write(priv, &vlan4k))
+			dev_warn(priv->dev, "VID %u: IVL_EN rollback failed\n",
+				 vid);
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
@@ -314,7 +495,21 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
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
@@ -322,6 +517,9 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 		return ret;
 	}
 
+	if (rtl8365mb_is_d(priv) && !vlan4k.member)
+		clear_bit(vlan->vid, priv->vlan_4k_used);
+
 	return 0;
 }
 
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.h b/drivers/net/dsa/realtek/rtl8365mb_vlan.h
index 009b127..625d4c1 100644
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
@@ -43,4 +47,7 @@ int rtl8365mb_vlan_4k_port_del(struct dsa_switch *ds, int port,
 int rtl8365mb_vlan_pvid_port_set(struct dsa_switch *ds, int port, u16 vid,
 				 struct netlink_ext_ack *extack);
 int rtl8365mb_vlan_pvid_port_clear(struct dsa_switch *ds, int port, u16 vid);
+
+int rtl8365mb_d_vlan_4k_refresh_ivl(struct dsa_switch *ds, int port,
+				    bool filtering);
 #endif /* _REALTEK_RTL8365MB_VLAN_H */
--
2.53.0

