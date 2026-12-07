Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.163.184.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676236;
	b=CsLXuZ0xUMsADsXflRSKPFb7Vomil8QKmYwNEPyClTXgAsbxOrD7LGM8FqckA0FUFLiK
	 vEsQP5X+NQ1J4ggoSpWuuYvbHTL876oiqlgm97g+WMQ85JRRoHHA5f2tfAOI8n9QzWSWZ
	 u+E0weC07IfNLCE0qbGijRpj5c3+uvdr5psxf8bF1GlMhjyG0gWqxc6w8nI0YGBOVkdaZ
	 d7+OSGJ+WoaTwG25JxgJlcxgWL7dfOrPz+kPG8uc6v+hMThh4egzwcnIo2Nhs52ePib4p
	 Zku4EylT/+Miea/wwDHjLvqqZi7OGPEF+NpR2vqT92i4TOhFmEzl8AObw4NL1VueYuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676236;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:In-Reply-To:From:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=WcE/ZDkM8T8nxIgPQrhZIvo4VpdOEFOh4N707rRpmow=;
	b=y74O1msUck5Vpi2la42vXzlXkNGXnxQ8/JJd71r2xIGolQPMWeSLfvicTaKR7hrVLgf0
	 iboVu4pli7sv+I83zbsqxUt15mA98VWp4sHW6L79dcpxP5gizb77RbzeLvFg3dUF5uaLX
	 lEU3otQBgqWOi+AspRWu9iSdynXwNjuer2H143ZqQGCwfEu1PxoQcSDPdZWp73aryB9ji
	 +WeRKbWKa5oaFHYMeYAII4Uq/Z6Ye0KZwpLs9TxqXdca6vEjrGc+CLQDJxLauabGtuVmB
	 J2Y1iz4tkeGSXEeJ5C2CPWgtaGWRvvMNAS6Vgu6A5ckF4Ud4kl0ZYaIzyBdRdRWNBjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Doo41KHt;
	arc=none smtp.remote-ip=66.163.184.147
Received: from sonic309-21.consmr.mail.ne1.yahoo.com (sonic309-21.consmr.mail.ne1.yahoo.com [66.163.184.147])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2670606A681
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:43:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2670606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=Doo41KHt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676235; bh=WcE/ZDkM8T8nxIgPQrhZIvo4VpdOEFOh4N707rRpmow=;
 h=Date:Subject:To:References:In-Reply-To:From:Content-Type:From:Subject:Reply-To:Content-Type;
 b=Doo41KHt8foOAxlfBiQzP9t2llzZOmOzshKusC8imNFKADTTvILRZr9ofRY+XdC/4Yo9rYloRMh
 JLvyd+7I3NuI32NrqvDi2cCQRkqmGK0uaD/B2PDJUCMPhPmhMr4riCTUusXYpZibZNxXDYZTOv68O
 2C6hIBqD/PNIzGxvqRjYIp9JoOefUP9CeKIDICFnLxdaZtwwtSTPlXGp9z7x6OjGTI2jAihDmWrIF
 HE9DDmTfPSYV8GbA6RLSRPRL9yGZEk56xldAnGukDt3SZXUIJX7I3Fxw8IsOiliRSzmh25O4+r5Kj
 7W1P8xReBCk4l2LLshvPcv9i+LVAVP/f/YZA==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796676235; bh=xHpTgd96H5OkyOuDuxkJSwY5Y3dnqwYZ6K99fpOat83=;
 h=X-Sonic-MF:Date:Subject:To:From:From:Subject; b=HUauj57F8i4oVO1aWaoQbxMCs8p
 OaA4NvK03z4YBjyWRM60cBbmslYYhFy9VqUiydjaLtEwt5y8k4zaE394qhk4CFXME98qIgn9F2AGj
 EH9ZL4hn8Ax10hGrdhAfmAbgNLoM4o+qdH16YxNXiBqiw+OYbkeQeyNeyx+60BVvbEsyCIQMj6j1e
 9ICPRZrGpfL69gjE/sV68YReIFeAfyBJwwmhEbmIYxkIpuy7MFP9jhWcdxvZksmGiDbHOvBbBszR/
 asEEmTk4VwEDGdpgrvCJ9NoWgZnyGL2awauugNsYHbsNvS3YzR0YzbwOy4e75haI+VQRKELFjDq9m
 twFhfPw==
X-YMail-OSG: IaWnfjcVM1lIZ.BERG3yQlF2ixm3qSirgKUEqqzXb.iYB1pzep_3z3_5JE5sOjc
 2zBFFF925..jTMTuzPHx1eLecNPoh9sjyowytvSpsFUr9Ru_i6.00CuvXKvRIHHQhZx26wHv9lVs
 gOXWoaNKs2VFg_fjuAefHN76pOFeOW7nyaCUv5c.OLXErw6R6c5.UDpz2YRnjCceyp544xeAFL6R
 WW7UiSdND4j3zU_hYhohU2N5kecobumxTQUBv7.zZqXElp5hbmbmvy1XdA1xJi11siQ00SgsmfaS
 6Q6c0EJxiebqYY0TF.549ab07zXZzR9n0ar9Y2B9sZ6Geben7Re4RnYplxd9TWLJJpjg1ARWlikR
 uC8ZbmQkCQ879RH2Q5MVp4qaOh3a4tOq83bCCdg.UmW7g2FSPX_kVEOlGsMhCc.oHVb8hFles9wj
 6IYJV67_FNQH2D906AB7AZnBjZaaHIU4mSwI3cLg58fZOSS9f8sck0fzCXFvp0ks.W4Rg56B_Lv.
 D0Rh46qu5SubepGWn0zroIv9X_JZaWXtM1hOdLc2wGwnRiZb_d88.lgJZ45xym_rBMBeyRivEK7S
 5cWRbHMn05TuLa847tvTSIV093QywLBNXz.jvz3U6vFY8UF6Ly3wx9FDZFrPIH5uuxyO9BB82jIa
 iIzXEXDsu3jUeV70pbcCXhQ7jsEBEJ_T0HKAJRE8bhiHKSC6THRVj_oS5_ZVohiaZvmru9KvX_Ku
 oz5P5akqdYkaAcnBT8gyFYqYpnwfkphvDMZXqiIedXZcd3HIb9fKC7bwJ_eHUP5j.Pf58RaA2pn9
 RpkEEwgAdgiSpwbiZx.3JUpqX_VfKO19tGaokNlwEWY.95Sh4vZevIkeT2jddP7Y3cASzo_TBnqZ
 rwF6djpo33Fce5uKCTdCS1rcWoNTt.AvtpnmxHanJjgf4aEoVzWLKMdW4cQqKcSCjSwy6w6.uEwM
 3TQZVy1CiShdagZXOUxcXO.jB_R3QJAc1Ra1fG87qZNaFbqPgDmkCi1W5DpHQ98dHmiOrN0QJ1Dr
 kmimHbn1z6VKD7xhPKJYEYpLtBpVsY0aZiHyJA39wWj0Gfm.ntNIf571pgfqPs23BCQi2NyfIYsI
 4sxXwmHmCN2umeajVu2TR7yqu90St5AevZFtoVCpm9jTLc8Yrlfgx95UDxhHn1rLQfKk2p3YqOCD
 QZ57j3Cn6KriE0VX7Zvo0gD0ntqDCEbSPxNnp.kILQLAoOPd5nPODC7bHZ_d_wWap8ablt68OWLy
 Z04WPaY9qZQ8N1AwjLN47mBiWBgXFR4y5Hb4Bk_gltlFOVmSHrEoux.w9V1p_gI2e.je6ZVcvjaL
 B6gZwpU8j7kd4q0UNlru1TCEJz9d8a8wFj1PcxGyMBqItkGKeJOW_lCsLYRHiwSAtKws6NBhme.S
 I_9yXBSAvN5GWqYWxFAe9Ei1HpnxCzAJ2tD76tFWhf446Drbgo9HlscOO4IzEfhG0AxLjgbyPyVy
 lXnV2txrVzsQDfMIEGmxkFkBMvWv5zQLDiuephzvivFStk0nxT7StqzqRccVB4_NKFng2Ct5GC3Z
 Gk.Cg8o0qcnywz1ZFAYoOEyYqxI64XVpRUbCpxZ82uWm7dW7EsSH3RQxNuk6qj63sNBvhq6FLq4Z
 lX9YUb1TrdSzM8ZWXeeMJKuG32U7DjMSLK3.PWG3ouDnPEAYCMaRmw9PtGeMwH4dA4kXC3j2r3SH
 j7D6c3mluQuWIXuxw9TeSztuTCGznegkA_GzcFZ7ljjx5WBqEdjf_TShNk5gJFB4Pv0eRQYXkGK8
 Rkxn_g2IwvyvOs8EaKLOji253kkPyZNCsr9KFz_Fkw3jb_Ay2x_TedX40Eip35a6sqr3T1ic_GcF
 3VdX93IXcmLCYt73wCFiCfkeXipm8Um5Ck1uTcz_HNdBUjZeY.AcwjQZJB7Alfk43IDeNEM50M44
 LVTYtVMhoULoem.5RPe9JImm3f44fPtIQUwcCUbMRBVuvY41DS_5sfuL9u7kTmJ.goniJgEtxdVQ
 SuI0kh7_AtjooqVEu1VLfmDgCc1I_6Lne0XeR7WjafL6_LdCVczi1JLiBv0C_2Xqo3IKMzLRK79I
 HA7XDy53nK4uqBkENQqp7HfQjnOq1puWhlBWKcVFyqeLU7m6FmoZXNGMkFnwxCg55MENrGgSk7wV
 kXfgA1LfiLuzqYgEaxyiWxx4diX7AohCgPc3eToLDBrOnRPLaihECF0LqiJcsbB_Ow40TXthfsdV
 M8F16jpCOJt.xbXG_J2Z_C3D_ADbWBgxFVzJAm9hOD1KXwY_LUDTYM.sF7BBxHbosTKYYrOdlWWB
 zj3zENZDF6U07pxD8gN4h5n8Lav4QXYgNffMC8eMLKCz3HtQ-
X-Sonic-MF: <namiltd@yahoo.com>
X-Sonic-ID: 1b13da08-8349-4d43-8a18-ac1cc4c0c8fa
Received: from sonic.gate.mail.ne1.yahoo.com by sonic309.consmr.mail.ne1.yahoo.com with HTTP; Mon, 7 Dec 2026 20:43:55 +0000
Received: by hermes--production-ir2-7c4859dc89-vw2vb (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID bd42447250855d9c7c2471cd5e879042;
          Mon, 07 Dec 2026 20:43:49 +0000 (UTC)
Message-ID: <176f28e4-c7a2-44b3-ac53-f0085eb29597@yahoo.com>
Date: Mon, 7 Dec 2026 21:43:47 +0100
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
Subject: [PATCH net-next v21 07/15] net: dsa: realtek: rtl8365mb: add VLAN
 4k/IVL for family D
To: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org,
 davem@davemloft.net, edumazet@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, luizluca@gmail.com, maxime.chevallier@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 alvin.sipraga@analog.com, gusfmora@gmail.com, kuncy7@gmail.com,
 fabianotassotti@gmail.com, gabonpivovich@gmail.com, contact@c127.dev,
 o.rempel@pengutronix.de
References: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
Content-Language: pl
In-Reply-To: <7e21a9eb-14f5-40b1-ab9b-c88434d294e9@yahoo.com>
From: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Mailer: WebService/1.1.27159 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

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
state avoids scans that would not change it. If a best-effort rollback
cannot restore every entry, invalidate the state so the next filtering
operation scans all used VIDs again.

After a successful switch-wide IVL_EN change, flush the dynamically
learned L2 entries on every user port, so that none learned with the
previous SVL/IVL key remains, whatever the chip does on its own. Such
entries must not occupy LUT slots or become visible again after a later
toggle. Static entries are intentionally retained: their lookup key is
derived from the VID, so VID 0 stays in SVL/FID 1 and non-zero VIDs stay
in IVL.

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
previous IVL_EN values if a read or write fails part way through, without
flushing L2 entries, and logs any entry it could not restore. If that
rollback is incomplete, the cached state is invalidated and a later
filtering operation retries the complete scan.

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

Signed-off-by: Mieczyslaw Nalewaj <namiltd@yahoo.com>
---
 drivers/net/dsa/realtek/realtek.h        |  13 ++
 drivers/net/dsa/realtek/rtl8365mb_main.c |  22 +++
 drivers/net/dsa/realtek/rtl8365mb_vlan.c | 225 ++++++++++++++++++++++-
 drivers/net/dsa/realtek/rtl8365mb_vlan.h |   7 +
 4 files changed, 265 insertions(+), 2 deletions(-)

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
index 2e35452..61ab324 100644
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
@@ -2467,6 +2480,15 @@ static int rtl8365mb_vlan_setup(struct dsa_switch *ds)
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
index 566c6bc..897a13b 100644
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
@@ -277,6 +325,161 @@ int rtl8365mb_c_vlan_4k_write(struct realtek_priv *priv,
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
+	bool rollback_failed = false;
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
+	/* Dynamic entries were learned with the previous IVL/SVL key and must
+	 * be discarded. Static entries are intentionally kept: their key is
+	 * derived from the VID, so VID 0 stays in SVL/FID 1 and a non-zero VID
+	 * stays in IVL.
+	 */
+	dsa_switch_for_each_user_port(dp, ds)
+		rtl83xx_port_fast_age(ds, dp->index);
+
+	return 0;
+
+rollback:
+	if (!can_rollback)
+		return ret;
+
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
+			rollback_failed = true;
+			dev_warn(priv->dev, "VID %u: IVL_EN rollback read failed\n",
+				 vid);
+			continue;
+		}
+		if (!vlan4k.member || vlan4k.ivl_en != want_ivl)
+			continue;
+		vlan4k.ivl_en = !want_ivl;
+		if (fi->vlan_4k_write(priv, &vlan4k)) {
+			rollback_failed = true;
+			dev_warn(priv->dev, "VID %u: IVL_EN rollback failed\n",
+				 vid);
+		}
+	}
+	if (rollback_failed)
+		priv->vlan_4k_ivl_valid = false;
+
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
@@ -314,7 +517,22 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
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
+	/* The write may reach the chip even if an error is reported, so mark
+	 * a populated entry as used before writing it.
+	 */
+	if (rtl8365mb_is_d(priv) && vlan4k.member)
+		set_bit(vlan->vid, priv->vlan_4k_used);
 
 	ret = fi->vlan_4k_write(priv, &vlan4k);
 	if (ret) {
@@ -322,6 +540,9 @@ rtl8365mb_vlan_4k_port_set(struct dsa_switch *ds, int port,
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

