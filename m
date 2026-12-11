Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950729;
	b=NdSbro1YKSOn/V2jN6lPuM1JNCW/QvHL3j2YejO1L1uIHwQopi344e3F8BKQhbekbFTZ
	 Dt2C+OrguTueZhFiR6ukjp0mzwvvRqu0sDQ8FdJQ6LlZR3b4NKElPrN7liEdd0QBBg5CW
	 1HjSR5ggFsSdFyVqXx5aBk2D4VsRwM+U2cQJyVfccZHTEFl5nsXW8E6kjuSiazLaxCdLB
	 Og54jIbujHPYXQj76sM13dt2V5UIQtAfY1vstmmC9aQzAo2mIouGFuBqdsRTA3k/LMsLB
	 0u5SMNW6/bYybsfv7dC0DRZMwcOnOwscBkXfW6FZdJcFSOc/q2LORY0nPIWymqxJLWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950729;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=tk4HBz3yfBym7ed405/H9hVgiC3gkqT4JW/T25XrPYc=;
	b=ygeIH8q1pCp7WSfA/wjRq0s1kKbEHMyznqq/ZzsU87iuGyxJi67Fg7Q2s2fjzfglYKFP
	 uz+Jb+fL697ZywlZtpxZmVFDvUnAL5u9cCSM9q2ERtZDoLr0IalWdEW6o36WN684Dz2GH
	 6xc4fsndnyDQNELYybLMG2+vIkG84JJRdzOzpgixaPseHiZT9JjMXTnh3cJ2Tu7PgROgV
	 Eku8TIb/+COcYNiYKKDok5Pv93qAARMgOshiT2+GYQVrL3JdLbMJqSTq4wTqfN5yN+LTN
	 t8PKieWZzytSmn5w+C6ViFmx1doO7H314LaLqsVIoKe0UqfEQt6iVXQ1D0nlYZg/d9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=CQEWmP4o;
	arc=none smtp.remote-ip=66.163.184.148
Received: from sonic309-22.consmr.mail.ne1.yahoo.com (sonic309-22.consmr.mail.ne1.yahoo.com [66.163.184.148])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406DB606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=CQEWmP4o
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950727; bh=tk4HBz3yfBym7ed405/H9hVgiC3gkqT4JW/T25XrPYc=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=CQEWmP4onzd1ygJYHfLDURjI/oaw07MOaa3jER/4sQ582R2WGrqoTALHVunKH6ScVcAADwAiFcZ
 /ZynVOfZ6z7TrGZrRFjOCbWU1Fce8Q5+kMPwYm4ZCh3ph7chRTol0PsTTq6slMQDd0NtO+svjzQ9C
 wU2fKUFmCCtQC6MtHceTsUc+J+0yEndLbj2iEhTgM5d5izuOZ8jl3BGETgoejLuHp/H27jzLHryU6
 lDyU0tEQ47S48Nq5cMXhlWjn4OZ5XjalmUgI/xPhOtVb//yOiMFj1zs1xQiY6KDijDtYRebzgv/m6
 H5AhPVOVqLeSPn9Og2z2CTtJcJ77kirWoUFw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796950727; bh=8CbBkD9H3FEBM9FaWpk+fXf3XrebQ+Sqs6hKhdiVGu6=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=I42NZsbP3LSaMLkSCMGuIDwAWUH
 ya38XOSur1LYUc4970jogA/n/c9sKQur1X2rp6MxdVrY1I5P9YNyRnuon0J3Nhdg+Izy1P3seD/sf
 fV5BOijMDnZ4Y54aKHsQoNg+xZFfWUV0X00BXvO8VOFrdSiYeUXDAiI7BiIZGsl1cZg5q2r8BGzC6
 zz/C+A6JIQ51wQO07dSd7coi70AcSIueagRsase64jgjY0k7DBkKDrWX0d5oCqeEun4Avj/7Fu3Tc
 4I4QLX2uou+5soF08QN7w7Lw6CZPQZOSWYZzzRltfl9AWrl8IIJnDehCmVHzzQoWLv5jFN85c1zWz
 /6nnTOA==
X-YMail-OSG: 5Zx9I9gVM1mA0diB15zp20S1sBR81ZdmQk67Jx0xLXwfoKDMQZeDDlEb7VjsZkb
 etnsBgP1kAIaMHphn7SsncZuvaIYUJ13Al63I9ZNIUotVYPAUoRUyYbj.goHtrVuJnnj9xrxZOCy
 gXHiGD9TRdKkgFFi6SCRYvxB4tNme16HaEmZQvuHn0Mz9ot9L9CnlexEVGYbWizHs20gE4AXrckk
 3mkMVRZfLnCfpgTnTQnHTw3iFHx433IovP0DUK7bj8re6PGdnVFVhcYKzcTRrIHNIv1owYzOy8q.
 KK6322tG0Jz4pWHtZRtdzJ7Uj.8STctlhM.fHnv.DVo6fuXy5otmUsnEI_nIfJ01XWtZl59wg1fs
 99wrD2hF7LWMkRMK6ZaHYEgqpSz6jN9FKLz1MDYqNKsbYv0VA5tUPo4Fs4Fp2mnsTixoQITaKkN.
 QrtYA4MG9kIyzFeZZ9bm.Acp.c5Gpqs1S.RJzG9AJPg9budjNy1f2UbC7x2JbF0w0zZviJlhE53N
 q3kML_8VnA_eGUIRbzigzox8LU04E5glgaCvHDFXY.67RA0N0.LWsRUl04uLO6xyuzEM1wow7LyF
 Umt69LCkJGJNv.DjqZi8Q_9L35BoHTAPUZ0MIBMnnUzQIKuRgLlNX3Xdf8U4JYQmKxRa9OaupgOw
 7UmOjb0EKLoSLfL8KhFXxx3Wkfqz8sdqHX3LOMpEd8_20zroJNWET3TZHr71AV.e40SFB3zL.9gg
 NEUgN5lUQ_jOjHXRqJ8IZgSewaEr7.nkhV5FXh85jcNOh1FZh3DDNioMjvLsjL0BuaUzoTRwIVEG
 nxqE1xMToUQjKTPUqvwTCxFvWJLGHv1jmvybvpAe1jOrnN3Qk3xRVyWx_NVK7E0Sq7EexY2CjHX.
 .t9DFwTRyp5F1h9ZVgK6jEqVwIZsiCSNL.FjafSd1qoQuNZqVLdJdCDlIwCPta.WgbHaN.zjtNXk
 m71teVbHLb60Ud.GctQ3ebwR6SvLvBcEMcn49fqrTpnwuq.0nXxzY4FGzr5RrXs6tIL2QuycBKcP
 iyPJ41FK8eNU_YvtGoh.BYw39g007sFkXeG3y1t9uou5.p9Oe1N_wPz4576Gy7vMLkMxOamcAHVl
 ObqVyJmbh6URQCldpcNnvBRrDxM_qYrtYi9Si1j8z8doPqldItxUYhAy8.L4qVImwg1tWjz_Oagl
 aDtKEOmT10KZxY451W_jmhO6uirmXFOw9zt_SgVOvWCmhz_2fLWbM_9Ao2AVl3JCK5RBOTd.5w27
 tKCqLKK7FIged5.lEUo1MwL5rVfZENa7Dt6.3xQHUb4koFdVQop5yaYUtelzeI0AEf5uqhrUN1LP
 GgeHa6NBprmPKNCcprva.16wMNxTXe77ZxwnOBT_49xrcNDYMPi.keD19CADouiLYvmRVMsdM7nQ
 e1LCe9ys_i.4Xro3DYkXiwTrSJ7M7QNUbOkbibnFRH5fDy.YGHhlspAX9qB.qvvFL14IWuycTdhI
 .wgbTCnfE3qBGHep9NwANTdzFLZsh..kUO_KGc.1rcy50R7ophySJzoEJpFMXrhmAkCqe_pddgXj
 .2TLPZq1i5_VrjpJ2ZXXnYrxIiDXpQgUYe0LOBImXqeliaiia2UJhYVTHiyPWWUiE2f7h7TXO75r
 61XJMQuJflXjO2Z5lW9.w27akRvapEI7WVHTW5wZ6UA935j5Vo0IqXG7tdPm.DbcycR8Jc9A7jAr
 j.Mis7JhNz7dpJj0fuv.bnVOjiuC.QwOcvkqmvP6b8EWP1OB9JwJK5qpQ4AcWNRcKfJZ1i1SRiUo
 PjECaELQe0Qw_CNJqElSA12y6bvNlBoZYCBaT2k5ITpvhh22GFKwlETJ2897JecgGtybIXx3rmT.
 x8A6RZ5dz0jpXRVNZ4BbNuZu26RSWDjh0FQ6Bb3AKqlWSG8xahV7SSJnC6xLFGPusbO7sI_G5RK0
 OTNLeEX0TzXzzORWoF3Iw7ylBNMuABMIiVC115R2PuVLE7q.yMWeO4DfVWnFLt1ZZg.SIDA04tQJ
 KxbMJ96np_XEzoSAKBjlwAVIE5MaYOfXugYdX8INBjY8D9McafBvnxnWtKTFfsbWHm_DoJT71t0v
 09hI1c_VXdbK.sZaXDBLiL2OyM1lKDRYm.CAQL2ektrh_ADV3r49YCngf.PEFP1FyWmLrscTw08z
 JdwuR2w5JDLD6YNwY4NXSqMhF8T13jELQZSsScn9wfVmqsC4o.x3KQTg.Mi80IK0j55sA4hZQe_0
 TV6TUYBAW8SvlF4XmHItItvI_RMiIvy8V2fJHEx.UO7PhngmuNsaVhwAmZWcdp.GMvf6SH5vksiW
 .yk2u7uIHeh3YalEkOSUqH2w24IPNB.Yc1hoOUFSdIx8-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: dbd2987b-04b4-459f-8995-0f21341f602e
Received: from sonic.gate.mail.ne1.yahoo.com by sonic309.consmr.mail.ne1.yahoo.com with HTTP; Fri, 11 Dec 2026 00:58:47 +0000
Received: by hermes--production-ir2-7c4859dc89-qhgqd (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID e84ed732c9d99e70aa11dd1e0099b1c1;
          Fri, 11 Dec 2026 00:58:43 +0000 (UTC)
Message-ID: <93918098-e75e-4b3d-814d-34b5ede06189@yahoo.com>
Date: Fri, 11 Dec 2026 01:58:39 +0100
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
Subject: [PATCH net-next v22 07/15] net: dsa: realtek: rtl8365mb: add VLAN
 4k/IVL for family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
Content-Language: pl
In-Reply-To: <4ed49960-855f-4c31-b009-3ecb9ac7fb5e@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27199 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

The hardware structure of 4K VLAN table entries has changed between
silicon families. Family D's CVLAN entry is two 16-bit words rather
than three: there is no third word extending member/untag past bit 7,
and no priority/meter fields at all. The FID field is restricted to a
narrower 2-bit width. The chip itself supports both IVL and SVL.

IVL_EN (bit 3, versus bit 14 on family C) follows vlan4k->ivl_en. On
family D, vlan_4k_ivl records the last successfully programmed
switch-wide state, and rtl8365mb_vlan_4k_port_set() uses that state for
new entries. vlan_4k_ivl_valid records whether it is reliable. Family C
keeps IVL always enabled, as before.

When a vlan_filtering change flips this switch-wide state,
rtl8365mb_d_vlan_4k_refresh_ivl() updates IVL_EN across the active 4K
entries, so existing VLANs, including those programmed before filtering
was enabled, switch between SVL and IVL immediately. A reliable cached
state avoids scans that would not change it. Invalidate the state after
any failed transition, even if the table rollback succeeds, so DSA's error
restore or the next filtering operation rescans all used VIDs and retries
the L2 flush. This also removes dynamic entries that may have been learned
with the temporary IVL/SVL key. If the family D IVL refresh fails, restore
the previous VLAN egress mode before unwinding the frame-filter and
transparent-VLAN changes.

After a successful switch-wide IVL_EN change, flush the dynamically
learned L2 entries on every user port, so that none learned with the
previous SVL/IVL key remains, whatever the chip does on its own. Such
entries must not occupy LUT slots or become visible again after a later
toggle. Static entries are intentionally retained: their lookup key is
derived from the VID, so VID 0 stays in SVL/FID 1 and non-zero VIDs stay
in IVL. Add rtl83xx_port_fast_age_checked() so the transition can observe
L2 flush errors while the existing void DSA callback keeps its interface.

Do not advertise vlan_filtering_is_global: ingress and egress VLAN
filtering remain per-port, and only the learning key used by active VLAN
entries follows a switch-wide policy. VLAN-unaware traffic is meant to
use the SVL key with VID 0, which the L2 patch implements together with
port-based FID 1. The L2 patch limits the switch to one offloaded bridge
by rejecting a second bridge with -EOPNOTSUPP, so all offloaded ports
share the same VLAN filtering mode.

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
previous IVL_EN values if a table access or the subsequent L2 flush fails,
and logs any entry it could not restore. A flush failure rolls back every
used VID because the forward table scan has already completed.

Make ordinary VLAN membership updates failure-aware as well. Preserve the
complete old 4K entry and write it back if the new entry reports an error,
because the failed write may already have reached the chip. Keep the VID in
the used bitmap until that rollback succeeds, so a later IVL refresh still
visits an entry whose membership is uncertain. This error recovery also
applies to family C; successful family C behavior is unchanged.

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

Call cond_resched() in both the forward scan and rollback loop so a large
VLAN set does not monopolize the CPU. Exclude the current VID from
rollback after a failed read, but include it after a failed write because
the write may have reached the chip before the error was reported.

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/realtek.h        |  13 ++
 drivers/net/dsa/realtek/rtl8365mb_main.c |  27 ++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 263 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   7 +
 drivers/net/dsa/realtek/rtl83xx.c        |  28 ++-
 drivers/net/dsa/realtek/rtl83xx.h        |   1 +
 6 files changed, 328 insertions(+), 11 deletions(-)

diff --git a/drivers/net/dsa/realtek/realtek.h b/drivers/net/dsa/realtek/realtek.h
index dacb780..3d908ae 100644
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
@@ -65,6 +67,17 @@ struct realtek_priv {
 	 * deleting port VLAN memberships and PVID configurations.
 	 */
 	struct mutex		vlan_lock;
+	/* VIDs with a non-empty 4K VLAN entry written by rtl8365mb on family
+	 * D (left empty by other chips and drivers), protected by vlan_lock.
+	 * Lets a switch-wide update visit only the entries in use instead of
+	 * reading all 4094 over the slow management bus.
+	 */
+	DECLARE_BITMAP(vlan_4k_used, VLAN_N_VID);
+	/* Last switch-wide IVL_EN state programmed successfully on family D,
+	 * and whether that state is reliable. Protected by vlan_lock.
+	 */
+	bool			vlan_4k_ivl_valid;
+	bool			vlan_4k_ivl;
 	/* l2_lock is used to prevent concurrent modifications of L2 table
 	 * entries while another function is reading it. l2_(add,del)_mc
 	 * is an example that first read current table entry and then
diff --git a/drivers/net/dsa/realtek/rtl8365mb_main.c b/drivers/net/dsa/realtek/rtl8365mb_main.c
index 1a164d4..9a0e6d9 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_main.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_main.c
@@ -2336,8 +2336,23 @@ static int rtl8365mb_port_vlan_filtering(struct dsa_switch *ds, int port,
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
+	/* DSA calls this operation for an actual state transition, so the
+	 * previous mode corresponds to the opposite filtering state.
+	 */
+	(void)rtl8365mb_port_set_vlan_egress_mode(priv, port,
+		vlan_filtering ? RTL8365MB_VLAN_EGRESS_MODE_REAL_KEEP :
+				 RTL8365MB_VLAN_EGRESS_MODE_ORIGINAL);
 undo_set_framefilter:
 	if (prev_accepted_frame != accepted_frame)
 		rtl8365mb_vlan_port_set_framefilter(priv, port,
@@ -2349,8 +2364,7 @@ undo_transparent:
 	 * that case, any failure here aborts the entire switch initialization.
 	 *
 	 * VLAN_INGRESS and VLAN_EGRESS_TRANSPARENT states are directly derived
-	 * from vlan_filtering. That way, we can simply undo it without
-	 * checking the current HW state as we do with VLAN_EGRESS_MODE.
+	 * from vlan_filtering, so they can be restored to the opposite state.
 	 */
 	dsa_switch_for_each_port(dp, ds) {
 		if (configured_ports & BIT(dp->index))
@@ -2470,6 +2484,15 @@ static int rtl8365mb_vlan_setup(struct dsa_switch *ds)
 	struct dsa_port *dp;
 	int ret;
 
+	if (rtl8365mb_is_d(priv)) {
+		/* The reset leaves the empty family D VLAN table in SVL. */
+		mutex_lock(&priv->vlan_lock);
+		bitmap_zero(priv->vlan_4k_used, VLAN_N_VID);
+		priv->vlan_4k_ivl = false;
+		priv->vlan_4k_ivl_valid = true;
+		mutex_unlock(&priv->vlan_lock);
+	}
+
 	dsa_switch_for_each_available_port(dp, ds) {
 		/* Disable vlan-filtering for all ports */
 		ret = rtl8365mb_port_vlan_filtering(ds, dp->index, false, NULL);
diff --git a/drivers/net/dsa/realtek/rtl8365mb_vlan.c b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
index 566c6bc..e2b97f1 100644
--- a/drivers/net/dsa/realtek/rtl8365mb_vlan.c
+++ b/drivers/net/dsa/realtek/rtl8365mb_vlan.c
@@ -47,14 +47,20 @@
  */
 
 #include "rtl8365mb_vlan.h"
+#include "rtl83xx.h"
 #include "rtl8365mb_table.h"
 #include "rtl8365mb.h"
 #include <linux/if_bridge.h>
+#include <linux/if_vlan.h>
 #include <linux/lockdep.h>
 #include <linux/regmap.h>
+#include <linux/sched.h>
 
-/* CVLAN (i.e. VLAN4k) table entry layout, u16[3] */
+/* CVLAN (i.e. VLAN4k) table entry layout: u16[3] on family C, u16[2] on
+ * family D
+ */
 #define RTL8365MB_C_CVLAN_ENTRY_SIZE			3 /* 48-bits */
+#define RTL8365MB_D_CVLAN_ENTRY_SIZE			2 /* 32-bits */
 #define RTL8365MB_CVLAN_ENTRY_D0_MBR_MASK		GENMASK(7, 0)
 #define   RTL8365MB_CVLAN_MBR_LO_MASK			GENMASK(7, 0)
 #define RTL8365MB_CVLAN_ENTRY_D0_UNTAG_MASK		GENMASK(15, 8)
@@ -66,6 +72,10 @@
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
@@ -231,6 +241,45 @@ int rtl8365mb_c_vlan_4k_read(struct realtek_priv *priv, u16 vid,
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
@@ -277,6 +326,179 @@ int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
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
+ * filtering and SVL otherwise. The family D L2 helpers use the matching
+ * key for static FDB/MDB entries. @port/@filtering override the state of
+ * the port being changed, giving the target state both on normal calls
+ * and on DSA's error-restore path. The policy is switch-wide, but family
+ * D allows at most one offloaded bridge, so all its offloaded ports share
+ * the same VLAN filtering mode.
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
+/* Set IVL_EN of every 4K entry in use to @want_ivl. If the current state is
+ * known, a failed update is rolled back to it. If it is unknown after an
+ * earlier rollback failure, leave it invalid on error so a later call retries
+ * the complete scan. Must be called with &priv->vlan_lock held.
+ */
+static int rtl8365mb_d_vlan_4k_set_ivl(struct dsa_switch *ds, bool want_ivl)
+{
+	const struct rtl8365mb_family_info *fi;
+	struct realtek_priv *priv = ds->priv;
+	struct rtl8365mb_vlan4k vlan4k;
+	bool can_rollback;
+	struct dsa_port *dp;
+	unsigned int failed;
+	unsigned int vid;
+	int ret;
+
+	lockdep_assert_held(&priv->vlan_lock);
+
+	fi = rtl8365mb_get_family_info(priv);
+	can_rollback = priv->vlan_4k_ivl_valid;
+
+	for_each_set_bit(vid, priv->vlan_4k_used, VLAN_N_VID) {
+		cond_resched();
+
+		ret = fi->vlan_4k_read(priv, vid, &vlan4k);
+		if (ret) {
+			failed = vid;
+			goto rollback;
+		}
+		if (!vlan4k.member || vlan4k.ivl_en == want_ivl)
+			continue;
+
+		vlan4k.ivl_en = want_ivl;
+		ret = fi->vlan_4k_write(priv, &vlan4k);
+		if (ret) {
+			failed = vid + 1;
+			goto rollback;
+		}
+	}
+
+	/* Dynamic entries were learned with the previous IVL/SVL key and must
+	 * be discarded. Static entries are intentionally kept: their key is
+	 * derived from the VID, so VID 0 stays in SVL/FID 1 and a non-zero VID
+	 * stays in IVL.
+	 */
+	dsa_switch_for_each_user_port(dp, ds) {
+		ret = rtl83xx_port_fast_age_checked(ds, dp->index);
+		if (ret) {
+			dev_err(priv->dev,
+				"failed to fast age port %d after IVL_EN update: %pe\n",
+				dp->index, ERR_PTR(ret));
+			failed = VLAN_N_VID;
+			goto rollback;
+		}
+	}
+
+	return 0;
+
+rollback:
+	/* Even a successful table rollback cannot rule out dynamic entries
+	 * learned with the temporary IVL/SVL key. Force the next filtering
+	 * operation (including DSA's error restore) to rescan the table and
+	 * retry the L2 flush instead of accepting the cached state.
+	 */
+	priv->vlan_4k_ivl_valid = false;
+
+	if (!can_rollback)
+		return ret;
+
+	/* Best effort: restore IVL_EN on the entries rewritten so far (without
+	 * flushing L2 entries). IVL_EN is switch-wide, so before the scan
+	 * every entry in use had the old value (!want_ivl) and every entry
+	 * below @failed that now has want_ivl was rewritten above. An entry
+	 * whose write failed is included because the write may have reached the
+	 * chip; an entry whose read failed is excluded because it was not
+	 * rewritten. A failed L2 flush sets @failed to VLAN_N_VID because the
+	 * forward scan completed and every used entry may need restoring.
+	 */
+	for_each_set_bit(vid, priv->vlan_4k_used, failed) {
+		cond_resched();
+
+		if (fi->vlan_4k_read(priv, vid, &vlan4k)) {
+			dev_warn(priv->dev, "VID %u: IVL_EN rollback read failed\n",
+				 vid);
+			continue;
+		}
+		if (!vlan4k.member || vlan4k.ivl_en != want_ivl)
+			continue;
+		vlan4k.ivl_en = !want_ivl;
+		if (fi->vlan_4k_write(priv, &vlan4k)) {
+			dev_warn(priv->dev, "VID %u: IVL_EN rollback failed\n",
+				 vid);
+		}
+	}
+	return ret;
+}
+
+/* Must be called with &priv->vlan_lock held. */
+int rtl8365mb_d_vlan_4k_refresh_ivl(struct dsa_switch *ds, int port,
+				    bool filtering)
+{
+	struct realtek_priv *priv = ds->priv;
+	bool want_ivl = rtl8365mb_d_want_ivl(ds, port, filtering);
+	int ret;
+
+	/* Avoid a full scan only when the cached hardware state is reliable. */
+	if (priv->vlan_4k_ivl_valid && want_ivl == priv->vlan_4k_ivl)
+		return 0;
+
+	ret = rtl8365mb_d_vlan_4k_set_ivl(ds, want_ivl);
+	if (!ret) {
+		priv->vlan_4k_ivl = want_ivl;
+		priv->vlan_4k_ivl_valid = true;
+	}
+
+	return ret;
+}
+
 static int
 rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 			   const struct switchdev_obj_port_vlan *vlan,
@@ -285,7 +507,9 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 {
 	const struct rtl8365mb_family_info *fi;
 	struct realtek_priv *priv = ds->priv;
+	struct rtl8365mb_vlan4k old_vlan4k;
 	struct rtl8365mb_vlan4k vlan4k = {0};
+	int rollback_ret;
 	int ret;
 
 	dev_dbg(priv->dev, "%s VLAN %d 4K on port %d\n",
@@ -304,6 +528,7 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 		dev_err(priv->dev, "Failed to read VLAN 4k table\n");
 		return ret;
 	}
+	old_vlan4k = vlan4k;
 
 	if (include)
 		vlan4k.member |= BIT(port);
@@ -314,14 +539,48 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
 		vlan4k.untag |= BIT(port);
 	else
 		vlan4k.untag &= ~BIT(port);
-	vlan4k.ivl_en = true; /* always use Independent VLAN Learning */
+
+	if (!rtl8365mb_is_d(priv))
+		vlan4k.ivl_en = true;
+	else
+		/* An emptied entry goes back to its reset state, so that
+		 * it is not left in IVL after it leaves vlan_4k_used. If the
+		 * cached state is invalid after a rollback failure, use the last
+		 * known state here; the next refresh will rescan every used VID.
+		 */
+		vlan4k.ivl_en = vlan4k.member && priv->vlan_4k_ivl;
+
+	/* The write may reach the chip even if an error is reported. Keep the
+	 * VID in the conservative used set while either the old or requested
+	 * entry is populated.
+	 */
+	if (rtl8365mb_is_d(priv) &&
+	    (old_vlan4k.member || vlan4k.member))
+		set_bit(vlan->vid, priv->vlan_4k_used);
 
 	ret = fi->vlan_4k_write(priv, &vlan4k);
 	if (ret) {
 		dev_err(priv->dev, "Failed to write VLAN 4k table\n");
+
+		/* The failed write may have reached the table. Restore the complete
+		 * old entry, not only membership, so untag and IVL_EN remain atomic
+		 * from the caller's point of view.
+		 */
+		rollback_ret = fi->vlan_4k_write(priv, &old_vlan4k);
+		if (rollback_ret) {
+			dev_err(priv->dev,
+				"VID %u: failed to restore VLAN 4k entry: %pe\n",
+				vlan->vid, ERR_PTR(rollback_ret));
+		} else if (rtl8365mb_is_d(priv) && !old_vlan4k.member) {
+			clear_bit(vlan->vid, priv->vlan_4k_used);
+		}
+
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
diff --git a/drivers/net/dsa/realtek/rtl83xx.c b/drivers/net/dsa/realtek/rtl83xx.c
index ad42c05..b727628 100644
--- a/drivers/net/dsa/realtek/rtl83xx.c
+++ b/drivers/net/dsa/realtek/rtl83xx.c
@@ -538,7 +538,7 @@ void rtl83xx_port_bridge_leave(struct dsa_switch *ds, int port,
 EXPORT_SYMBOL_NS_GPL(rtl83xx_port_bridge_leave, "REALTEK_DSA");
 
 /**
- * rtl83xx_port_fast_age() - flush dynamic FDB entries learned on a port
+ * rtl83xx_port_fast_age_checked() - flush dynamic FDB entries on a port
  * @ds: DSA switch instance
  * @port: port index
  *
@@ -546,23 +546,37 @@ EXPORT_SYMBOL_NS_GPL(rtl83xx_port_bridge_leave, "REALTEK_DSA");
  * @port.
  *
  * Context: Can sleep.
- * Return: Nothing.
+ * Return: 0 on success, or a negative error code on failure.
  */
-void rtl83xx_port_fast_age(struct dsa_switch *ds, int port)
+int rtl83xx_port_fast_age_checked(struct dsa_switch *ds, int port)
 {
 	struct realtek_priv *priv = ds->priv;
 	int ret;
 
-	if (!priv->ops->l2_flush) {
-		dev_warn_once(priv->dev, "l2_flush op not defined\n");
-		return;
-	}
+	if (!priv->ops->l2_flush)
+		return -EOPNOTSUPP;
 
 	dev_dbg(priv->dev, "fast_age port %d\n", port);
 
 	mutex_lock(&priv->l2_lock);
 	ret = priv->ops->l2_flush(priv, port, 0);
 	mutex_unlock(&priv->l2_lock);
+
+	return ret;
+}
+EXPORT_SYMBOL_NS_GPL(rtl83xx_port_fast_age_checked, "REALTEK_DSA");
+
+void rtl83xx_port_fast_age(struct dsa_switch *ds, int port)
+{
+	struct realtek_priv *priv = ds->priv;
+	int ret;
+
+	ret = rtl83xx_port_fast_age_checked(ds, port);
+	if (ret == -EOPNOTSUPP) {
+		dev_warn_once(priv->dev, "l2_flush op not defined\n");
+		return;
+	}
+
 	if (ret)
 		dev_err(priv->dev, "failed to fast age on port %d: %d\n", port,
 			ret);
diff --git a/drivers/net/dsa/realtek/rtl83xx.h b/drivers/net/dsa/realtek/rtl83xx.h
index d864471..faace3a 100644
--- a/drivers/net/dsa/realtek/rtl83xx.h
+++ b/drivers/net/dsa/realtek/rtl83xx.h
@@ -33,6 +33,7 @@ int rtl83xx_port_bridge_flags(struct dsa_switch *ds, int port,
 int rtl83xx_setup_port_flood_control(struct realtek_priv *priv, int port);
 
 void rtl83xx_port_fast_age(struct dsa_switch *ds, int port);
+int rtl83xx_port_fast_age_checked(struct dsa_switch *ds, int port);
 int rtl83xx_port_fdb_add(struct dsa_switch *ds, int port,
 			 const unsigned char *addr, u16 vid,
 			 struct dsa_db db);
--
2.53.0

