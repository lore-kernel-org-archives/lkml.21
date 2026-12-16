Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380752;
	b=VAfCRxGB+SusuxKlyB/IbwECmnIC5yAUYYkxpXwJRhDISenjhZ398/9n1IJicrqlNUmm
	 wl9tk7QOUYzrFReadqGXoI6uLbIqwNaUjOXIDdEL/sPZcI0Iy7VdAMEuGj9JoFmQWSM24
	 HR+KZZox856l5KDB4nu79nkqFCUvhl/wGWmBaKAXOb5Mro03hybpov5h0W4YQ8NR5auID
	 36/IXwGsb6Q+ZvqHN+4p0mLcmPxMvHwT0E5PhdP/0SjOf/wEU5FPnpBM6Q+UeJj1/BKgw
	 y07wc1x+RkYX1vDEq3FH3N+e04x0XBcuG7pTrLIAtgTW4wv7HbMfizahISQRptlj+iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380752;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=d4cSgT3/HQd+PxhLfwB48XUeCcEbSAUIEBv8u79Cgt8=;
	b=Tan95EC0m8dpRwkptd9jWBZnsUX9NhrKaEdYyAltx5GzIVviWgGpewSN8v9UtNfxftGL
	 RZr8DLYcvIlhkJDIFe7bDu1BiD4TUzwdn/DqBsPFTFiGT3gmqP7MTWPzl9NB2Ycboq4To
	 oR9VFYpI61QGSQ65d6LE4Kr+8k0tcdfbr9ULAcoCXyvZDxg2jV1904Dt0+2AGrBVTg5id
	 pdElYfcnopHV0kdgrVWXyvMQJtuZlwKntTLBjdX121O4hCphHio+Tok8nyle01PgDXDI2
	 EsPocWWeLT+8dvYLEO7LA/e43ImIybriE29OQvxQCP7ivAd93FUvuVcfGcUWqJuMwMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHUJo+Di;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04438606A33F;
	Wed, 16 Dec 2026 00:25:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GHUJo+Di
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1701F00936;
	Wed, 16 Dec 2026 00:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380751;
	bh=d4cSgT3/HQd+PxhLfwB48XUeCcEbSAUIEBv8u79Cgt8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GHUJo+Diqlf5WbUan64AFU6J/5DVDuufQzFqsbEmG4uMiFrVKXwNtzPJGx5t8+ghh
	 QZ4vocdic0p6sDy2VbJnDEguRM52uxd4kQlg/BeBDiETWS81s6HYOhXXyy2WkfJWCa
	 jt0L/U9ZDJfi0Xmt+ajaLS0YwIDFWJYjBSnYNWKWQjHnmEY5yskstEEyFI2XoR3b+C
	 Pt7qepFQRrAZtNLsteo2Y85gC4DfbaFhQiujxfBsFF2FbhH1LdgelTkJKv+Ktz2Tco
	 dRZPHMWofSRvXVin2C2Hm3Qqrxr7XWGrMvxkSXg0EXmEYVSxu5fu7ndW+If5r0+g4g
	 IL+JXH0uDb6pw==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 01:25:37 +0100
Subject: [PATCH net-next 2/3] net: dsa: realtek: rtl8366rb: preserve
 per-port PCP in VLAN member entries
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-rtl8366rb-dcb-v1-2-fe0f9044c4cd@kernel.org>
References: <20261216-rtl8366rb-dcb-v1-0-fe0f9044c4cd@kernel.org>
In-Reply-To: <20261216-rtl8366rb-dcb-v1-0-fe0f9044c4cd@kernel.org>
To: Linus Walleij <linusw@kernel.org>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, 
 Luiz Angelo Daros de Luca <luizluca@gmail.com>, 
 =?utf-8?q?Alvin_=C5=A0ipraga?= <alvin.sipraga@analog.com>, 
 Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0

RTL8366RB stores the PCP assigned to untagged frames in the VLAN member
configuration selected by the ingress port. Ports sharing a PVID can
therefore share a PCP field. Updating that field in place
cannot implement the shared qos_set_port_prio() contract for independent
port defaults.

Key member configurations by VID and PCP, and allocate only entries which
no port selects. Prepare the new configuration before selecting it, and
preserve the existing PCP when changing PVID.

Track whether a PVID is enabled independently of the numerical
member table index, since a port without a PVID may now select a
nonzero entry to obtain its default PCP.

Keep all PCP variants synchronized with VLAN membership additions and
deletions. Update the 4K table on deletion too, since it supplies the
membership for newly allocated variants. Serialize these operations with
vlan_lock. Removing a PVID retains the port's default PCP.

Provide the port-priority backend operation for the following QoS patch.

If selecting the prepared member entry fails, restore the old internal
port priority. At most six entries can be selected by ports, leaving room
in the sixteen-entry table to prepare replacements.

Convert the shared callback's traffic type to PCP numbering before
writing the port-priority register. With QoS enabled, newly inserted
VLAN tags carry the classified priority, so storing the enum directly
would swap Best Effort and Background on the wire.

The completed series was validated on DIR-685 hardware, including
per-port defaults sharing a VID, PVID changes and untagged PCP 0/1/5
insertion. Preserve the kernel-doc for the member configuration helpers.

Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/rtl8366rb-qos.h |  13 ++
 drivers/net/dsa/realtek/rtl8366rb.c     | 301 ++++++++++++++++++--------------
 2 files changed, 184 insertions(+), 130 deletions(-)

diff --git a/drivers/net/dsa/realtek/rtl8366rb-qos.h b/drivers/net/dsa/realtek/rtl8366rb-qos.h
new file mode 100644
index 000000000000..1d98b0b84b9b
--- /dev/null
+++ b/drivers/net/dsa/realtek/rtl8366rb-qos.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+#ifndef _RTL8366RB_QOS_H
+#define _RTL8366RB_QOS_H
+
+#include "realtek.h"
+
+#define RTL8366RB_QOS_PORT_PRIO_REG(port)	(0x020c + (port) / 5)
+#define RTL8366RB_QOS_PORT_PRIO_SHIFT(port)	(3 * ((port) % 5))
+
+int rtl8366rb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
+				u8 untag_pcp);
+
+#endif
diff --git a/drivers/net/dsa/realtek/rtl8366rb.c b/drivers/net/dsa/realtek/rtl8366rb.c
index 51afe26b619d..3729fcae25db 100644
--- a/drivers/net/dsa/realtek/rtl8366rb.c
+++ b/drivers/net/dsa/realtek/rtl8366rb.c
@@ -22,12 +22,14 @@
 #include <linux/of_irq.h>
 #include <linux/regmap.h>
 #include <linux/string_choices.h>
+#include <net/ieee8021q.h>
 
 #include "realtek.h"
 #include "realtek-smi.h"
 #include "realtek-mdio.h"
 #include "rtl83xx.h"
 #include "rtl8366rb.h"
+#include "rtl8366rb-qos.h"
 
 /* Switch Global Configuration register */
 #define RTL8366RB_SGCR				0x0000
@@ -1598,15 +1600,27 @@ static int rtl8366rb_get_mc_index(struct realtek_priv *priv, int port, int *val)
 	return 0;
 }
 
-static int rtl8366rb_set_mc_index(struct realtek_priv *priv, int port, int index)
+/**
+ * rtl8366rb_set_mc_index() - select a port's VLAN member configuration
+ * @priv: Realtek switch instance
+ * @port: Physical ingress port number, from 0 to 5
+ * @index: Member configuration index, from 0 to 15
+ * @pvid_enabled: Whether the selected configuration supplies a PVID
+ *
+ * Track PVID enablement independently of the member index and update
+ * untagged-frame filtering when VLAN filtering is enabled on the port.
+ *
+ * Context: Process context. The caller must hold priv->vlan_lock.
+ * Return: Zero on success or a negative error number.
+ */
+static int rtl8366rb_set_mc_index(struct realtek_priv *priv, int port, int index,
+				  bool pvid_enabled)
 {
 	struct dsa_switch *ds = &priv->ds;
 	struct rtl8366rb *rb;
-	bool pvid_enabled;
 	int ret;
 
 	rb = priv->chip_data;
-	pvid_enabled = !!index;
 
 	if (port >= priv->num_ports || index >= RTL8366RB_NUM_VLANS)
 		return -EINVAL;
@@ -1685,99 +1699,115 @@ static int rtl8366rb_mc_is_used(struct realtek_priv *priv, int mc_index, int *us
 
 /**
  * rtl8366rb_obtain_mc() - retrieve or allocate a VLAN member configuration
- * @priv: the Realtek SMI device instance
- * @vid: the VLAN ID to look up or allocate
- * @vlanmc: member configuration populated on success
+ * @priv: Realtek switch instance
+ * @vid: VLAN ID to look up or allocate, or zero for no PVID
+ * @priority: Default PCP for untagged frames, from 0 to 7
+ * @vlanmc: Member configuration populated on success
  *
- * Return: member configuration index or a negative error number
+ * Entries may share a VID but have different PCPs for untagged frames.
+ * Never recycle an entry selected by a port, even when its VID is zero.
+ * Populate new entries for a nonzero VID from the 4K VLAN table.
+ *
+ * Context: Process context. The caller must hold priv->vlan_lock.
+ * Return: Member configuration index or a negative error number.
  */
-static int rtl8366rb_obtain_mc(struct realtek_priv *priv, int vid,
+static int rtl8366rb_obtain_mc(struct realtek_priv *priv, int vid, u8 priority,
 			       struct rtl8366rb_vlan_mc *vlanmc)
 {
-	struct rtl8366rb_vlan_4k vlan4k;
-	int ret;
-	int i;
+	struct rtl8366rb_vlan_4k vlan4k = { };
+	int free_mc = -1;
+	int i, ret, used;
 
-	/* Try to find an existing member config entry for this VID */
 	for (i = 0; i < RTL8366RB_NUM_VLANS; i++) {
 		ret = rtl8366rb_get_vlan_mc(priv, i, vlanmc);
-		if (ret) {
-			dev_err(priv->dev, "error searching for VLAN MC %d for VID %d\n",
-				i, vid);
+		if (ret)
 			return ret;
-		}
-
-		if (vid == vlanmc->vid)
+		if (vlanmc->vid == vid && vlanmc->priority == priority)
 			return i;
-	}
 
-	/* We have no MC entry for this VID, try to find an empty one */
-	for (i = 0; i < RTL8366RB_NUM_VLANS; i++) {
-		ret = rtl8366rb_get_vlan_mc(priv, i, vlanmc);
-		if (ret) {
-			dev_err(priv->dev, "error searching for VLAN MC %d for VID %d\n",
-				i, vid);
+		ret = rtl8366rb_mc_is_used(priv, i, &used);
+		if (ret)
 			return ret;
-		}
-
-		if (vlanmc->vid == 0 && vlanmc->member == 0) {
-			/* Update the entry from the 4K table */
-			ret = rtl8366rb_get_vlan_4k(priv, vid, &vlan4k);
-			if (ret) {
-				dev_err(priv->dev, "error looking for 4K VLAN MC %d for VID %d\n",
-					i, vid);
-				return ret;
-			}
-
-			vlanmc->vid = vid;
-			vlanmc->member = vlan4k.member;
-			vlanmc->untag = vlan4k.untag;
-			vlanmc->fid = vlan4k.fid;
-			ret = rtl8366rb_set_vlan_mc(priv, i, vlanmc);
-			if (ret) {
-				dev_err(priv->dev, "unable to set/update VLAN MC %d for VID %d\n",
-					i, vid);
-				return ret;
-			}
-
-			dev_dbg(priv->dev, "created new MC at index %d for VID %d\n",
-				i, vid);
-			return i;
-		}
+		if (!used && free_mc < 0)
+			free_mc = i;
 	}
+	if (free_mc < 0)
+		return -ENOSPC;
 
-	/* MC table is full, try to find an unused entry and replace it */
-	for (i = 0; i < RTL8366RB_NUM_VLANS; i++) {
-		int used;
-
-		ret = rtl8366rb_mc_is_used(priv, i, &used);
+	if (vid) {
+		ret = rtl8366rb_get_vlan_4k(priv, vid, &vlan4k);
 		if (ret)
 			return ret;
+	}
+	*vlanmc = (struct rtl8366rb_vlan_mc) {
+		.vid = vid,
+		.priority = priority,
+		.member = vlan4k.member,
+		.untag = vlan4k.untag,
+		.fid = vlan4k.fid,
+	};
+	ret = rtl8366rb_set_vlan_mc(priv, free_mc, vlanmc);
+	return ret ? ret : free_mc;
+}
 
-		if (!used) {
-			/* Update the entry from the 4K table */
-			ret = rtl8366rb_get_vlan_4k(priv, vid, &vlan4k);
-			if (ret)
-				return ret;
+/**
+ * rtl8366rb_qos_set_port_prio() - set port priority and default untagged PCP
+ * @priv: Realtek switch instance
+ * @port: Physical ingress port number, from 0 to 5
+ * @iprio: Internal priority as an IEEE 802.1Q traffic type, from 0 to 7
+ * @untag_pcp: PCP assigned to untagged frames, from 0 to 7
+ *
+ * Select a member configuration with the requested PCP without modifying
+ * entries selected by other ports. Preserve the port's PVID and whether
+ * it is enabled. If selecting the member entry fails, attempt to restore
+ * the old internal port priority.
+ *
+ * With QoS enabled, newly inserted VLAN tags use the classified priority.
+ * Store port priorities in PCP encoding so that the default also produces
+ * the expected PCP when no other classification source is trusted.
+ *
+ * Context: Process context. Takes priv->vlan_lock.
+ * Return: Zero on success or a negative error number.
+ */
+int rtl8366rb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
+				u8 untag_pcp)
+{
+	struct rtl8366rb_vlan_mc vlanmc;
+	u32 reg = RTL8366RB_QOS_PORT_PRIO_REG(port);
+	u32 shift = RTL8366RB_QOS_PORT_PRIO_SHIFT(port);
+	u32 old_prio;
+	int old_mc, mc, prio, ret;
 
-			vlanmc->vid = vid;
-			vlanmc->member = vlan4k.member;
-			vlanmc->untag = vlan4k.untag;
-			vlanmc->fid = vlan4k.fid;
-			ret = rtl8366rb_set_vlan_mc(priv, i, vlanmc);
-			if (ret) {
-				dev_err(priv->dev, "unable to set/update VLAN MC %d for VID %d\n",
-					i, vid);
-				return ret;
-			}
-			dev_dbg(priv->dev, "recycled MC at index %i for VID %d\n",
-				i, vid);
-			return i;
-		}
-	}
+	prio = ieee8021q_tt_to_pcp(iprio);
+	if (prio < 0)
+		return prio;
+
+	guard(mutex)(&priv->vlan_lock);
 
-	dev_err(priv->dev, "all VLAN member configurations are in use\n");
-	return -ENOSPC;
+	ret = rtl8366rb_get_mc_index(priv, port, &old_mc);
+	if (ret)
+		return ret;
+	ret = rtl8366rb_get_vlan_mc(priv, old_mc, &vlanmc);
+	if (ret)
+		return ret;
+	mc = rtl8366rb_obtain_mc(priv, vlanmc.vid, untag_pcp, &vlanmc);
+	if (mc < 0)
+		return mc;
+
+	ret = regmap_read(priv->map, reg, &old_prio);
+	if (ret)
+		return ret;
+	ret = regmap_update_bits(priv->map, reg, 7 << shift, prio << shift);
+	if (ret)
+		return ret;
+	/* This changes only PCP, not whether a PVID is configured. */
+	ret = regmap_update_bits(priv->map, RTL8366RB_PORT_VLAN_CTRL_REG(port),
+				 RTL8366RB_PORT_VLAN_CTRL_MASK <<
+				 RTL8366RB_PORT_VLAN_CTRL_SHIFT(port),
+				 mc << RTL8366RB_PORT_VLAN_CTRL_SHIFT(port));
+	if (ret && regmap_update_bits(priv->map, reg, 7 << shift, old_prio))
+		dev_err(priv->dev, "failed to restore port priority\n");
+	return ret;
 }
 
 static int rtl8366rb_set_vlan(struct realtek_priv *priv, int vid, u32 member,
@@ -1811,28 +1841,21 @@ static int rtl8366rb_set_vlan(struct realtek_priv *priv, int vid, u32 member,
 		"resulting VLAN%d 4k members: 0x%02x, untagged: 0x%02x\n",
 		vid, vlan4k.member, vlan4k.untag);
 
-	/* Find or allocate a member config for this VID */
-	ret = rtl8366rb_obtain_mc(priv, vid, &vlanmc);
-	if (ret < 0)
-		return ret;
-	mc = ret;
-
-	/* Update the MC entry */
-	vlanmc.member |= member;
-	vlanmc.untag |= untag;
-	vlanmc.fid = fid;
-
-	/* Commit updates to the MC entry */
-	ret = rtl8366rb_set_vlan_mc(priv, mc, &vlanmc);
-	if (ret)
-		dev_err(priv->dev, "failed to commit changes to VLAN MC index %d for VID %d\n",
-			mc, vid);
-	else
-		dev_dbg(priv->dev,
-			"resulting VLAN%d MC members: 0x%02x, untagged: 0x%02x\n",
-			vid, vlanmc.member, vlanmc.untag);
-
-	return ret;
+	/* Update every PCP variant of this VID, preserving its priority. */
+	for (mc = 0; mc < RTL8366RB_NUM_VLANS; mc++) {
+		ret = rtl8366rb_get_vlan_mc(priv, mc, &vlanmc);
+		if (ret)
+			return ret;
+		if (vlanmc.vid != vid)
+			continue;
+		vlanmc.member = vlan4k.member;
+		vlanmc.untag = vlan4k.untag;
+		vlanmc.fid = vlan4k.fid;
+		ret = rtl8366rb_set_vlan_mc(priv, mc, &vlanmc);
+		if (ret)
+			return ret;
+	}
+	return 0;
 }
 
 static int rtl8366rb_set_pvid(struct realtek_priv *priv, unsigned int port,
@@ -1845,13 +1868,19 @@ static int rtl8366rb_set_pvid(struct realtek_priv *priv, unsigned int port,
 	if (!rtl8366rb_is_vlan_valid(priv, vid))
 		return -EINVAL;
 
-	/* Find or allocate a member config for this VID */
-	ret = rtl8366rb_obtain_mc(priv, vid, &vlanmc);
+	/* Preserve the port's default PCP when changing its PVID. */
+	ret = rtl8366rb_get_mc_index(priv, port, &mc);
+	if (ret)
+		return ret;
+	ret = rtl8366rb_get_vlan_mc(priv, mc, &vlanmc);
+	if (ret)
+		return ret;
+	ret = rtl8366rb_obtain_mc(priv, vid, vlanmc.priority, &vlanmc);
 	if (ret < 0)
 		return ret;
 	mc = ret;
 
-	ret = rtl8366rb_set_mc_index(priv, port, mc);
+	ret = rtl8366rb_set_mc_index(priv, port, mc, !!vid);
 	if (ret) {
 		dev_err(priv->dev, "set PVID: failed to set MC index %d for port %d\n",
 			mc, port);
@@ -1943,6 +1972,8 @@ static int rtl8366rb_vlan_add(struct dsa_switch *ds, int port,
 	u32 untag = 0;
 	int ret;
 
+	guard(mutex)(&priv->vlan_lock);
+
 	/* The 4K table is enabled below, so accept its full VID range. */
 	if (vlan->vid >= RTL8366RB_NUM_VIDS) {
 		NL_SET_ERR_MSG_MOD(extack, "VLAN ID not valid");
@@ -1991,42 +2022,52 @@ static int rtl8366rb_vlan_del(struct dsa_switch *ds, int port,
 			      const struct switchdev_obj_port_vlan *vlan)
 {
 	struct realtek_priv *priv = ds->priv;
+	struct rtl8366rb_vlan_mc vlanmc;
+	struct rtl8366rb_vlan_4k vlan4k;
+	bool remove_pvid;
 	int ret, i;
 
-	dev_dbg(priv->dev, "del VLAN %d on port %d\n", vlan->vid, port);
+	guard(mutex)(&priv->vlan_lock);
 
-	for (i = 0; i < RTL8366RB_NUM_VLANS; i++) {
-		struct rtl8366rb_vlan_mc vlanmc;
+	ret = rtl8366rb_get_mc_index(priv, port, &i);
+	if (ret)
+		return ret;
+	ret = rtl8366rb_get_vlan_mc(priv, i, &vlanmc);
+	if (ret)
+		return ret;
+	remove_pvid = vlanmc.vid == vlan->vid;
+
+	/* New PCP variants are populated from the 4K table. Keep that source
+	 * consistent with every existing member configuration.
+	 */
+	ret = rtl8366rb_get_vlan_4k(priv, vlan->vid, &vlan4k);
+	if (ret)
+		return ret;
+	vlan4k.member &= ~BIT(port);
+	vlan4k.untag &= ~BIT(port);
+	ret = rtl8366rb_set_vlan_4k(priv, &vlan4k);
+	if (ret)
+		return ret;
 
+	for (i = 0; i < RTL8366RB_NUM_VLANS; i++) {
 		ret = rtl8366rb_get_vlan_mc(priv, i, &vlanmc);
 		if (ret)
 			return ret;
-
-		if (vlan->vid == vlanmc.vid) {
-			/* Remove this port from the VLAN */
-			vlanmc.member &= ~BIT(port);
-			vlanmc.untag &= ~BIT(port);
-			/*
-			 * If no ports are members of this VLAN
-			 * anymore then clear the whole member
-			 * config so it can be reused.
-			 */
-			if (!vlanmc.member) {
-				vlanmc.vid = 0;
-				vlanmc.priority = 0;
-				vlanmc.fid = 0;
-			}
-			ret = rtl8366rb_set_vlan_mc(priv, i, &vlanmc);
-			if (ret) {
-				dev_err(priv->dev,
-					"failed to remove VLAN %04x\n",
-					vlan->vid);
-				return ret;
-			}
-			break;
+		if (vlanmc.vid != vlan->vid)
+			continue;
+		vlanmc.member = vlan4k.member;
+		vlanmc.untag = vlan4k.untag;
+		/* Keep default PCP even after the last VLAN member leaves. */
+		if (!vlanmc.member) {
+			vlanmc.vid = 0;
+			vlanmc.fid = 0;
 		}
+		ret = rtl8366rb_set_vlan_mc(priv, i, &vlanmc);
+		if (ret)
+			return ret;
 	}
-
+	if (remove_pvid)
+		return rtl8366rb_set_pvid(priv, port, 0);
 	return 0;
 }
 

-- 
2.56.1

