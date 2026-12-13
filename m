Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.188.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797179032;
	b=bNF+rZ+6naNXpxlvd+C34N3U9QNX1nwIdlR6MdJAQkI7KQeteevQaVRrWClA/HDJx0rm
	 09KWhF4qRSn6A+QJ4psj5m5Rz0vpk5mFeJBty/F6LaexjoWyxzPfkm0RNaEhn5xBYUc49
	 hFZaV3Mgs2tduwELcRxn3YnGM6BmnS+PvcZ3ZlWFl6fl+GZ8rMA1BhE3e4tVr/KyBIzDu
	 VeCcCeGs6O8GEgKKwpmDoniTEQlTVCU+KmYsZSSHIY2/l2iUoiPBsvNkD5hu6lJmMMWhu
	 NQZsF5jG0hzMs/sCMjhu0t3t9y6NcxVBCt8zas7EWPl4N13VysFFgExINV40fCwzDmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797179032;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=0EssZeaySZ+9vj5RFf8kLXn4+oHTQj3iL5MhVV+p5gc=;
	b=tzasCxL3CkRReSKs8Moiu31OL87RtzKFkmtpPCs1Qt0ONSRlMgK3F98QHbmCWH+50aS1
	 7y4H55vruDbzCZ84NRnaTal5bkDDG0WHX6sJa5FEcRNnTO90R0TOilYklzgOh6X/ZBb7D
	 MXpgdlv0tOAS6bBtmCzdr9L8iCiUaLehngTsOiMn4Ts/Q/0KZ1eQfhKyBD2QNAMWfRBW/
	 6RAYqY/PZhARcZX129Iopotn7bIXqBXftyc3Qtf6jgJvKtq/qi7su0yhwBo0qAO9tZcfz
	 QIuHBzalJm09yo4CCUDNbHpxsTBiNCHNL/6FyZprUHITmmDDbf5CVkOIC9thtsp/qag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=UpFdJX5i;
	arc=none smtp.remote-ip=66.163.188.147
Received: from sonic303-21.consmr.mail.ne1.yahoo.com (sonic303-21.consmr.mail.ne1.yahoo.com [66.163.188.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C401606A329
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C401606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=UpFdJX5i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179030; bh=0EssZeaySZ+9vj5RFf8kLXn4+oHTQj3iL5MhVV+p5gc=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=UpFdJX5iMA3tT61HmyGPwKEJlQpTwiDBskJZvA1J3jdiHmhLn4DoXifYnomxR5skEOY8Qs2GARb
 zvYOiyT5OVCBpQ4OCHmvIWJGUXIcmYRWIrQ6lrvqmR3vZ6vaSyGHfBFcdu436h1L+axU0bTFF/the
 ldZAV6dmyVie1FoihSylr8gIUlXSQKa43lVGpruwwqPflIwfw6hA/VoSc+iITXcBHGmmGsiEDx8NG
 0ht0fm4Y1FAviKOz5G+DRHEr0eSgbo//gGWEsypqCKlDmDnWsW10FALwheC46KiQDfzvuDB2Z77a4
 MgUvOPBbMcmmgvNHMAbYNzFcP9IDGKm7fC6A==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797179030; bh=4lMie3/6LNIvg5USMTTUmO4ke0FuPHGRbdNmgrBLJk7=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=s3WeYoNnwh30OlI/FwnSxuTSLe6
 Fc/DmLFm7L5z3+IjCd/XyjSkNM7ju5GHPSEuxgD8LinxQz8Jdc6jGKZSsWvGLQd1W3yNV/h/2MD3t
 U6GCi49FPnVf34jHT3r9Us1MKzhnR+QC+h2H0plOQ4J6t4Xcg3l3WxsU47jfTComGWCMBlcIBtWGK
 KWH/+KidW6lHnEjjPABB6+MCzgqcJRosCk8dJ0eP/Wnbn5ln1rH8Hr9GnxE5RiWXH3UibMkCZWu9x
 kIzDr0d/sOu2XBU6TrGeLp1uNOtTtDas4cRaQxuUbfTWYKgd7+UYKSFgU7/2z1svANOu9lHJQqocK
 An9X94w==
X-YMail-OSG: ezep6dEVM1nr0sKjjnkKFNlVxFuP_wNWnh6aI52SOq9xnvKSFdvSi5IxL6M1GL9
 E5abxJn.aBA9OgS9T2VK_MvOL5D0Z8BtTtzUIyF0wZcmVRVQnjkpakSsky7qC4pbEYHa_cZ84eJ9
 g7fAwbHlYhHL4dFgIG6x3EwrLXAt_NrN6upH1sSR6wKk210ZFo7iypOym8P0zD9_B4udjASbw7t.
 Ks.K2uSTqeX_N2UklqBVp_ge1EL7HcIIIHU6y68bSc_viiMwQB5bjZPWCNuArgIbLGzyplsYQsCv
 d9HuRpT_rvT5BLtWJhMC78_hodHzBkybtTCZW_wbNjJ4SAbaqEnqw0lL320Ha5MQd0iLEERCqCLh
 VwJ1Jjt5Hc6q06R66U5NTrZcLW8CZWjiXegzPs5RIXK4UtSpJGlrP9x6uhzWBnW0aKy9mrtaeDSF
 h_CbbXYPUwdcJe1ameXZmGfojLqYn5igrMg3G71lCHWAc8kiKFRqnw4RM3G8b1.FeH.6H_erpiBa
 2sSQGSjDc0DkMiLajYJT8uIvDdHvofPl5KZtFj.L3gomAR4Vea6WHuRm.CqpO3xtsLQ7FQBLbXCq
 USaVMnOMozz1GjyyUCwVsPQtGTix3y_YJIwNLffYZke6OIn7TfQo7LRnl7vmpt4H3hDuwmB7Nh7d
 8hLr6JTZs622boL51pL.8qQrnWDsBqMCUlh7OdYjRHUjukPvhJTnWunvGeDUG8v9m7E7lQ1.BWU5
 hx39zzG4ivYUNTXPaylgYd..meJ1OatUZ6zORLUFbWGaHvxiLDm83Ce2sOa8Je.POhbrYlk_NJiw
 3AoTEzm67R_UA0ULyVc23VqAaW5rqB01Pdjn4xgjd0JjaD.ms8sDEdXNSzaoYfoE7ysVdOjXwAY.
 XupxIoJ0BeZo_xFAy1_393W.hy1CPfcrQAjcUnIQCYbHiuUzTAyqXJFuATBYuxewsF0UjSHLQMqB
 k7XREY9ghrkdFeH29yzYiKFZ5m4bUk963ah03djhdknndcaXqVT_y0jKkRtO3qKKm8UU.8LgxBe5
 q0JqNcCx8.Sl.5LxN6v6dIrucpNEPq8dnpacPX.L5ssFAX5iv8PC9zGvh70mPQt9i8BRaPfr4HFe
 Swob0TTXfOW4Ddn_zGL9kyOclohbxub.sDhOOgWMOanvR7yO6X8VpfsZHl4hILfJb8UVVnRPc8Z9
 DeFG.7DcQ8e4EQajd.TtDI3RimPKS6IwJiHV7xdL___CZsZxm56s5Pgyf7E94PSZY1_lS4luMqXi
 8a2423nk6nIc_KSIVxDJIlBISbcO63nXWv52NdFiqWP0CGUh4He4i_.YJz5FgFqzrp8D2Cuv6CbN
 qtkEkhQBHtYdHDQ.l3VOK4FclnKWRP_t1zPDtFIt8w4_livy1qHPDPCImTMVFW0FYQi7yEeS.rz1
 QjYv8S9ijavmt8jcUaiKR6epMX_4qd9y9o3TJjlmsxxTvNbBCRgODgaUdx4483UWXNenvTEjfmpB
 w.O38eIyYWAYxS_JwttE9SZWzXBAc3DIYn0HKN81R9OYf_gGkOu2REhPaR.u7P4K.zsT1R5nrrrJ
 3qaXq9DTzftKJnH9PPS5d4tjwD69bnqKoLEFoElgmzhx2pfVFXHSIUwh0LmUAOVXBxltBtXpGoCu
 zEMeCmWMpaXOK4JkQ7L8IpKJmpZRs6XGqGM8re_Xe61Ls_T5f0wRdu7pKhR54Td04fF7TUVl7vkI
 rvjAQZdypj0fmyHavDACzIS0hju0zXRJHQQM6kKqYz_zI12EHual7c1DlvrzdsGfxgYgGf2WnGIi
 oFtqQnTMBvs_op2Xyx6xfTVP4VkNrpwSWMw1w.6CU6c45Xb344OBbdzPS2k2XXzuuDFAuN6OH91x
 ib8Pq4wQc3jTHg3M1mTVeDZEJYsJxFcNv6hSoVlvBDWERmb8_PbM4R97KnBFiaOc5Pv9cxmLGuxu
 fpLvviRQUb9lSNE6pFyYrHVbLXdYhyhsnnfLa2uClm88N_WTeL71y_GLQjeEtwbudHgWqvaSfUim
 iiy7UK_F5UiJ81UqyhoXcmlMwRm6P_tw7KTN8s3Fka7H9XfuC45MoQCUs59lU47JWKz.1znp93mU
 NVPf5sdcpMPsPzetwZTKpNt4YxCmIJibzyylS1KDg_4rWW1A6kpGsurLBQVVWMJDsimnc0d.RykR
 GjRLtljS5XKARiRkUkSxHLUmUD2Kgi8swi.HzsQ8mrcmeMcT_taxky2IGA3mqY61IV6gd3FDkx6Z
 kIMFC7vciH0x7UQd6BAyfN7AsxsjW.vsW3pDRir6VhjC_0O4TWXK7MgujuYh_Ws1JUNcrqryQ.JE
 fvjFAmH4puTrIqQTbCpD3X4KgYUWoc0qiHetEFg331gu6eQuw844-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 9fd38aaa-07ea-4e2f-9782-cb0cc645751f
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 16:23:50 +0000
Received: by hermes--production-ir2-7c4859dc89-55s69 (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 3906a41762a8087b71ee3c3c9f732ea4;
          Sun, 13 Dec 2026 16:23:45 +0000 (UTC)
Message-ID: <9160eca9-fdda-4e9b-858a-6b0672e83554@yahoo.com>
Date: Sun, 13 Dec 2026 17:23:39 +0100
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
Subject: [PATCH net-next v25 07/15] net: dsa: realtek: rtl8365mb: add VLAN
 4k/IVL for family D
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
Tested-by: Gustavo Foletto Mora <gusfmora@gmail.com>
---
 drivers/net/dsa/realtek/realtek.h        |  13 ++
 drivers/net/dsa/realtek/rtl8365mb_main.c |  27 ++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 263 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   7 +
 drivers/net/dsa/realtek/rtl83xx.c        |  39 +++-
 drivers/net/dsa/realtek/rtl83xx.h        |   1 +
 6 files changed, 339 insertions(+), 11 deletions(-)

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
index ad42c05..c9ffcfc 100644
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
@@ -546,23 +546,48 @@ EXPORT_SYMBOL_NS_GPL(rtl83xx_port_bridge_leave, "REALTEK_DSA");
  * @port.
  *
  * Context: Can sleep.
- * Return: Nothing.
+ * Return: 0 on success, -EOPNOTSUPP if priv->ops->l2_flush is not defined,
+ * or another negative error code on failure.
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
+/**
+ * rtl83xx_port_fast_age() - flush dynamic FDB entries learned on a port
+ * @ds: DSA switch instance
+ * @port: port index
+ *
+ * Wrapper around rtl83xx_port_fast_age_checked() that only logs errors.
+ *
+ * Context: Can sleep.
+ * Return: Nothing.
+ */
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

