Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.186.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177566;
	b=w8ifHloU3Hb5lcOidTFnc6WzcEZMsIJR66Oos3zwQhcTy2YUOby8YoPMiT6a/Lxt19zW
	 FOyo6MUoFH1fkqdX6mh4a1+5mRlJ00gmmnk9y1ZyjPHZaKbSBwsAPchzLHkC+W/fZEBxO
	 gerLhpw4YIs/64+iJMccbXetqk7qDUkQAJpC7f5xCGhANrySBYuuqUASTCAk++hEnxdCy
	 6/Y6VrglJmCJHFDG/FKAOjETmCEhyxjhePeYR/mihV8dHUj2Qd5IrytoZHM5+AVYlqhxz
	 yU+pfC5n178aMpXa8C+nuiTI7jG1pgBhweTNMTPmii0U0lVwAdBXuCipCQFriO+cHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177566;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=0EssZeaySZ+9vj5RFf8kLXn4+oHTQj3iL5MhVV+p5gc=;
	b=yyx3y73z51zycT6FaYgoXmQ0YZwf9SLCugWU5sYCGdbPfZYCoFiycHk6yFG7LICMJcI6
	 ijkoe73JFxLCQnjta/QIwvyMW/nExI97uNg5CvKuo22FDPlI+bFjFFKxhX2mutouJyRl9
	 ppEgZG5UJQEuktrMVFDGj3Uzm+SpCXvc4fVKbXf6WLy5eSTtvqfxJMpYk5cFcYQvLrbMl
	 7Lde2SLFa8raW1LYna+O2SklJR6kj0Bxm5PHUuFsiUxALx4kzvy/gDgukW73x/1qBm0tm
	 AH3e2Ktc76Ng18AOqcMFptTduf+GwvnTw82lH2KsnxUvgpjXlGS0hEiZmJzrFrppAHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b="Au/I7cmv";
	arc=none smtp.remote-ip=66.163.186.147
Received: from sonic302-21.consmr.mail.ne1.yahoo.com (sonic302-21.consmr.mail.ne1.yahoo.com [66.163.186.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65157606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 15:59:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65157606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Au/I7cmv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177564; bh=0EssZeaySZ+9vj5RFf8kLXn4+oHTQj3iL5MhVV+p5gc=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Au/I7cmv04QmfPK+FN9+ZCkDbLZlpcwvM+mfr4HnS119nAbeEFr8RKx1iAVw1z7m7QZKK8reWRK
 LYcbl1PV5Wih7uhC6NXj3dtpXdDCIY7mc4Nc67TJfaQdguXITpBa/cGgosP1QUDiuyOv8IAC245Zn
 T+Ak69KVuhV/uCVM9KZ4N2CJ1zG8riiEM2TXt0znZhO+jYFkJOZm+ZcUxVu03OIoyebUtZs7H/p7c
 K0Rj1sCtcxNw+gzXO8mHeWTKJ57knw2HvRcgUorBwqlmndcdPAcItav3/AeGQrGI0CM8KierICDQI
 wpVhVu6o5O4uN8vmGtlmRbTm5BWMYssb8mVQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797177564; bh=cBipFq/9GtnV2NCKZl+C1mEDr9SN41+BMTcF3llRKRv=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=ZvqfEHwFBz6rg9yP17Oiv+JBZ9C
 A0ptKWYdZ95C/y0c7UdgpmGH/Kp65QxCpOlWyxfchoDp+z/qG6ZDoR8gvdKbdTO1Fe3raWQCcpneB
 y2t/sye9bWewvGZBzhl9/EMZUWAeWfT37P8r6pXubVoRJoqJW8MJJy8uMHe+GVGFCNF2v1Ps0QJgT
 XpoiCNZEqPqnj7cxMdvzFn8Bxl25/tdY4YsI01xRVOPIxFFl+3VZKAxH3ldCUN/hCy2tl7urLBZCX
 PYwBfN6GOTeseyX0FKL5S6geYeO7YKMB2/br9WLXm2HvUAo7T5CKA16F5bhvqhXAKLl3CveFLK4pO
 I932PIw==
X-YMail-OSG: 7dX0_XwVM1m8f.fSCDNqwwo3DtaEs0xQQNUuPqH3eG4dA86MpQ1xeCT24OtsXZ6
 sYxerX2QRZJnhS_Dhfi1FD4BRKoUaEkFNoCbqVBw8Hs.TqV6puT0GC3dHLkQtfx6Zz9LnzJUQsAO
 hA8fwe1KJzrJpVSjCmywS_FzIBnlMcnXnIV84I_m1Gg3BYzdnTpBsk49XGoHTQ.T0apIP9rcq2P9
 KFRyW_BdCWPRabg3Pd_wt2iovBGZHaKe6qsqjE5XEBUpUUX8dkG6b85MuWegJ2XavIsXJPbCf079
 1EacgT4Ij.JYtE9g589zTkwQQ6_M.fOYBuMoKwwbdTcHz3eUe1.zcxrHYcOPpcNLA4_Cc3QK6uVi
 xxdNDITFYIp3vsVBcGN6.6t6Nrueu4xLNRRjFKhKFVjmJMznSEBPyB.wRjJFPLkm0XzUT8vdScK6
 ZXoMmM1VKAW4HNN9MgzOmuqQ_ssD9NdnmOKwUnau2WNonOQIPFy8ByS2HYpuV5kveCL_tzw_Tvaa
 EekiR3Cm_AQJgw8N7OIHOfCRBdSY.M.uKNujFNh74PbFLoy7ObVK4n_f7_LRxkL14wFBmJI6kNCf
 6dll_8fWj.EwdY8TYQA5GWH5gbh0LWT80ty5LgYInet.mY4MDmVce2OUy65vgz4LbUXpGP1Qt8YF
 nBAbNE5xP81E8EDJcIM1vVbe6Dhp6m9d0sSywySNfD59BllS86PuSyWAYR1hxBS9arvBm6o9tFAU
 5YIKbeTREe81Uy9Hm8gJnXEVfZibGTqhTXgACm4ueZQ8_ZE_9t6hu_pqyMyBWk_ZhqtDVXPkxMnF
 eRIchcTBCUzGbYtApD5Zw.DGKSbFUcCIZXA5W6YzwAKG0QbwQjMAStKnlK8_sl3Q59GFYDxj8jfj
 E7cumQBIYaSHHkv22b4lRrdg1nb0JqJXxO1vdBMc5dR7Ds6ZkYewJvd2i1bWOYQGd7fGJt4eucul
 mOD62kGX468NhbOQVb9Lb5bCyyS4Er7e0c.zp1REcLLtM234.BPEdrx8gxN2WDSuaImqqZxg9lZP
 fhlsx17YzrDF0xzFi4hcvi0f2zrA31Le0owYrxdFUJKdUm98aX1XmhwfCzd6d1oj3IvFpLZIzpe.
 _ypKDLgixb0CEA4dr.ChlX_aRoa48IGWt0Fo0lrUSWqfnjeDEk0eM6BQdnB6aTimWXJV8LZwpdQ.
 ezk5yJLhbI1UN8EpT_6hvtAUVurCdNi8xHMW9h_72xAgfGkImR.rLGGKsQ15hSlla4KqzGUwMOgY
 jELlLMp_Tph8wYgZ7Jinwo5khV_fVij7uWDQQ1HSnk1mRwceoBN_rLnJdfxQAkLFGgmd1lisCCOD
 X.3Jd5g0VtARuEeSw7WX07d_7WjNt9D8.NUUcXJf1vrzd_0PTATa5gig0U9W74gPWfWungjna5An
 bDK8B0PTxFE02z4aAeWtjWBGLGuQO1aDQYGau.wQYEXhOV.hz9m4jpoB0d3hwBJ8qwH3J84Ey2hC
 zqGhoQSCevQg.LNvAmo2MWGAsGpiktuNy4Veh8fC3aI0dKvGF9VZRyzXRYoTuWUJGel.DQCNR1KC
 OwzceyYoV8jf4mxkjpV5fDA4nXILUgVXVM_jDXKo.e_aNzFH3cS8Pob6kV8pX_Rtf8N2w6XALz1C
 bQacDBQ7ILUPFE_5wGe0ALlXPGLmCIv3ED0LattyWISBcO23qxm.tHMw0fwdDsk2WaSKf6LhtReD
 lthxnr.AvYuhXDlQr29ESh8Utk8FW8Jt_rilEWvb1B_.IyBxGIOAU6ipxjM96217MzuzG_bxA56O
 QjTsmzGs8ZKfKbPBFx9g4gLzqLZGUMJWjR01UQH7QLF1P7Q7TBS8Ywrhwgp.F9.seZ8WQ2G23_WJ
 2hP.zadO.eZD9yCWpsdO9TP9TMaXFzszV7Xpa8o8IjX3jnopT6z6iCfedxCUtT82NXtOC10WATaJ
 t01Wapft.7lpqvFnqgFGvwE3JObIxOjnS.yreczX_AXykCdHEg9wuqvYRbAAAQqDHQ3XBNx2bD6G
 PMhvwZ76uyWSQMtvXP8ibpVvdkoxHZPwgyyBEEAnGaRj7uNTsVyvPCSkHU7AJqyKgwgj6_3sPoqI
 sYF_6SMhjflk5QBsB966iG8DQAQFDaUavpJ7TJqDDSlqiK85as7T8tWO4cqimeZhPJXHKVN8nNYd
 KNueg56sSVcA.433lVWeRvfv.S6fO5Nd45KlOGvVYKjGMMlILzSDlrbC5fXdsARX1npUTiqg00C9
 1UW5gbQyRT4n0kcwAOnzfmlrvhcCjBk4H7Rgdu3l9L3nrvmJaOpzv1d9KWsThU2cIB5cxnc.SIhB
 _MC_oZoLWfAmR6J0pSXRepIQOCN2MtS8vWLbxKm3F1jBKvww-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: d034abe5-f0dc-4fda-b4a0-a7fede9986a4
Received: from sonic.gate.mail.ne1.yahoo.com by sonic302.consmr.mail.ne1.yahoo.com with HTTP; Sun, 13 Dec 2026 15:59:24 +0000
Received: by hermes--production-ir2-7c4859dc89-w8xzb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 79cf6af66ed8f26da4990057dd38614f;
          Sun, 13 Dec 2026 15:59:18 +0000 (UTC)
Message-ID: <fde3ef01-36af-487b-9642-c56f84ec0e83@yahoo.com>
Date: Sun, 13 Dec 2026 16:59:14 +0100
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
Subject: [PATCH net-next v24 07/15] net: dsa: realtek: rtl8365mb: add VLAN
 4k/IVL for family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
Content-Language: pl
In-Reply-To: <23edaca7-ef50-498d-bb67-9636a867a578@yahoo.com>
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

