Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380755;
	b=R/fW1MvKyosuJfZ2ar4+6xTDk18Z8a1UQj861e2ylLJYMoRFQDjw16QLTtE+4JDBBwjV
	 3Id5VPv7pm3F6WbIZEghj30Dyxn8I0JqtQ6ncTZTp5u5kHx3wQJ9vVFEBF1z47oqUxtrb
	 Ng/tPhEt+MvBjhlwhPFvVyAMexZCHW9zi0/omJW4xcsE+enTWyoLGrwhjIsFzdrMVDV03
	 vNsax1QAxLBHQL+tKI6EV5J1MiZy9BV+IRq3sIp+kNl0iFsedGY76ZBWYmVqVw8bPyKuT
	 UgjACkwmHnGSOPJyey6I47V7vniu+sEydCsQl4/rAahP5c1L0Gq2l+mz/Kb74nypp1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380755;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=RKyKFJnNhoQy0Q4LmnDwjk7o3sxuZUtKj+rCuYHm5zI=;
	b=IjNBdmpovHlXm+nFPzur2Oa7X3PCxnKP/7f9ILM//kqPMQb3ehZ6ksT4owwrDV/3zwlO
	 +5mrfBv5lcNOj3cDn9EuaTmDPn74MK7M0hB1P0Sa/ceZC8ODWIHP65fzlwDdxJ5Z6xNrK
	 jWhKDK7P1kP9Yk7kECltlMT2oVWhe9xeQeK4SoJ2DkYorlXmsWcPRp4alDJcS989CvFal
	 Rk3o3maYKxsGkfmhhkoW68zvxr277Qcb12g0HIJhoh80L7Q2WAssjs1bWITX2HUwh6Sh3
	 PiQI8gln2sXaUo7q5GANaBRLjFMm4ml3BJvwLbfw0hE0xLQ8PHCVeS4YLPEDwgrn47Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEWtADfb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52376606A331;
	Wed, 16 Dec 2026 00:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PEWtADfb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5292C1F01562;
	Wed, 16 Dec 2026 00:25:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797380754;
	bh=RKyKFJnNhoQy0Q4LmnDwjk7o3sxuZUtKj+rCuYHm5zI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=PEWtADfb98diMqC+ES5x2HA8IFr7rUzZazmOpBTCkuUx8D7vMT5fW1H+4WR51Ev6o
	 dXJvsNREFWxeb5ZPCMm6owo5ng/lrYYthWdUEBFqtxvcgSBRRPYB9KOSxZNp0cjhgB
	 KB0IrOK6uQ2LUE0HVPCYDREVHcxeIPG2NKynZ91gOB4+hViiUI87MfywcyYirZJIQ5
	 9/+eqHDndzh+7bujybL/x9V2HHH26a69pNsjbnegFYmAqeUYwLJXSqpR79jmRi4PaC
	 eWmSiAGicOKvgmbqPgQLWlQ0h5QluOfhsBjkD9VwCv1E8q956OYA+XRhzSj8ubB1ou
	 +VtmZWm/JyVHg==
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 01:25:38 +0100
Subject: [PATCH net-next 3/3] net: dsa: realtek: rtl8366rb: add QoS
 classification and DCB APP support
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
Message-Id: <20261216-rtl8366rb-dcb-v1-3-fe0f9044c4cd@kernel.org>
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

Implement the realtek_ops QoS callbacks.

Reuse the common traffic-type conversion, default-priority, APP and
apptrust code.

Initialize four strict-priority egress queues with hardware IDs 0, 1, 2
and 5. Program the literal queue count and its count-minus-one mapping
table, using the IEEE 802.1Q helper to map traffic types to four classes.

On the DIR-685's revision-3 chip, requests for more queues still select
the four-queue table: changing the six-queue table has no effect, whereas
changing the four-queue table reverses traffic preference. A diagnostic
override directing traffic to Q4 stalls forwarding. Select the verified
vendor layout without claiming a universal four-queue hardware limit.

Keep the port scheduler enabled while selecting strict priority with
the per-queue type bits. Disabling the port's WFQ capability also prevents
strict-priority arbitration on this chip. Disable only average and peak
rate limiting, initialize vendor buffer thresholds and disable remarking.
Enable QoS and reset the queues while ports are blocked during setup.

The shared callbacks use IEEE traffic types; hardware priorities use PCP
numbering. Convert in the PCP/DSCP setters and priority getters and index
the queue map by hardware priority.

Newly inserted VLAN tags carry the classified priority, including
trusted DSCP results, so this conversion avoids swapping Best Effort
and Background on the wire. Existing VLAN PCP and DSCP fields remain
intact with remarking disabled.

PCP and DSCP remap tables are global. DSCP entries occupy a continuous
192-bit register array, with eight entries straddling register boundaries.

Hold map_lock across both accesses and attempt to restore the first
register if updating the second fails. This serializes software access;
it does not make a split update atomic to the packet classifier.

Apptrust is also switch-wide, including the CPU port. The single decision
register uses one-hot weights: DSCP=4, PCP=2 and fallback port=1. Start
with only the port source enabled, leave ACL disabled and report the same
trust state on every port. A change on one port affects the entire chip.

Expose DCB default-priority and DSCP APP operations, setting DSA's global
mapping flag so software APP tables are replicated across user ports.

The completed source tree was tested on DIR-685 hardware from a fresh
boot. All three class boundaries give approximately 18/80 Mbit/s under
congestion, reversed priorities give 80/18 and shared classes give about
49/49. Trust controls select DSCP, PCP or port defaults as configured.
Fifteen final wire runs cover these cases, PCP insertion/preservation,
VLAN and port cycling, and high VIDs. APP fallback and CPU-path TCP smoke
tests also pass.

Link: https://lore.kernel.org/netdev/03a94190-47c1-44a9-9f56-9e2082d181a0@yahoo.com/
Link: https://lore.kernel.org/netdev/56864ec2-9fd4-4175-a290-52621d163116@yahoo.com/
Signed-off-by: Linus Walleij <linusw@kernel.org>
---
 drivers/net/dsa/realtek/Makefile        |   2 +-
 drivers/net/dsa/realtek/rtl8366rb-qos.c | 402 ++++++++++++++++++++++++++++++++
 drivers/net/dsa/realtek/rtl8366rb-qos.h |  10 +
 drivers/net/dsa/realtek/rtl8366rb.c     |  21 +-
 drivers/net/dsa/realtek/rtl8366rb.h     |   3 +
 5 files changed, 435 insertions(+), 3 deletions(-)

diff --git a/drivers/net/dsa/realtek/Makefile b/drivers/net/dsa/realtek/Makefile
index 600a20911c1d..90b7294cc278 100644
--- a/drivers/net/dsa/realtek/Makefile
+++ b/drivers/net/dsa/realtek/Makefile
@@ -5,7 +5,7 @@ realtek_dsa-$(CONFIG_NET_DSA_REALTEK_MDIO)	+= realtek-mdio.o
 realtek_dsa-$(CONFIG_NET_DSA_REALTEK_SMI)	+= realtek-smi.o
 
 obj-$(CONFIG_NET_DSA_REALTEK_RTL8366RB) += rtl8366.o
-rtl8366-y				:= rtl8366-core.o rtl8366rb.o
+rtl8366-y				:= rtl8366-core.o rtl8366rb.o rtl8366rb-qos.o
 rtl8366-$(CONFIG_NET_DSA_REALTEK_RTL8366RB_LEDS) += rtl8366rb-leds.o
 
 obj-$(CONFIG_NET_DSA_REALTEK_RTL8365MB) += rtl8365mb.o
diff --git a/drivers/net/dsa/realtek/rtl8366rb-qos.c b/drivers/net/dsa/realtek/rtl8366rb-qos.c
new file mode 100644
index 000000000000..4d63d9ed9ee4
--- /dev/null
+++ b/drivers/net/dsa/realtek/rtl8366rb-qos.c
@@ -0,0 +1,402 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/* RTL8366RB QoS register access.
+ *
+ * Register layout from rtl8366rb_api.c and rtl8368s_asicdrv.c in the vendor
+ * source. This is not the RTL8366S register layout. The shared rtl83xx QoS
+ * helpers use 802.1Q traffic types. Translate these to PCP values for hardware:
+ * with QoS enabled, newly inserted VLAN tags carry the classified priority.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/regmap.h>
+#include <net/ieee8021q.h>
+
+#include "realtek.h"
+#include "rtl83xx.h"
+#include "rtl83xx-qos.h"
+#include "rtl8366rb.h"
+#include "rtl8366rb-qos.h"
+
+#define RTL8366RB_QOS_DSCP_BASE			0x020e
+#define RTL8366RB_QOS_PCP_REG(pcp)		(0x021a + (pcp) / 4)
+#define RTL8366RB_QOS_PRIDEC_REG			0x021c
+#define RTL8366RB_QOS_PRIDEC_DSCP_MASK		GENMASK(7, 4)
+#define RTL8366RB_QOS_PRIDEC_PCP_MASK		GENMASK(11, 8)
+#define RTL8366RB_QOS_PRIDEC_PORT_MASK		GENMASK(15, 12)
+#define RTL8366RB_QOS_QNUM_REG(port)		(0x021d + (port) / 5)
+#define RTL8366RB_QOS_QMAP_BASE			0x0220
+#define RTL8366RB_QOS_REMARK_REG			0x022a
+#define RTL8366RB_QOS_REMARK_MASK			GENMASK(1, 0)
+#define RTL8366RB_QOS_NUM_QUEUES			4
+#define RTL8366RB_QOS_INGRESS_BW_REG(port)		(0x0200 + (port))
+#define RTL8366RB_QOS_EGRESS_BW_REG(port)		(0x02d1 + (port))
+#define RTL8366RB_QOS_BW_MASK			GENMASK(13, 0)
+#define RTL8366RB_QOS_WFQ_REG(port)		(0x02d9 + (port) / 2)
+#define RTL8366RB_QOS_SCHED_REG(port)		(0x02f7 + (port) / 5)
+#define RTL8366RB_QOS_SCHED_DISABLE		GENMASK(2, 0)
+#define RTL8366RB_QOS_SCHED_RATE_DISABLE		GENMASK(1, 0)
+#define RTL8366RB_QOS_QDESC_REG(port, group)	(0x0231 + 3 * (port) + (group))
+#define RTL8366RB_QOS_QPKT_REG(port, group)	(0x0249 + 3 * (port) + (group))
+#define RTL8366RB_QOS_PORT_FCOFF_REG(port)		(0x0261 + 2 * (port))
+#define RTL8366RB_QOS_PORT_FCON_REG(port)		(0x0262 + 2 * (port))
+#define RTL8366RB_QOS_BUFFER_DROP_REG		0x0080
+#define RTL8366RB_QOS_SHARED_FCOFF_REG		0x0081
+#define RTL8366RB_QOS_SHARED_FCON_REG		0x0082
+#define RTL8366RB_QOS_SYSTEM_FCOFF_REG		0x0083
+#define RTL8366RB_QOS_SYSTEM_FCON_REG		0x0084
+#define RTL8366RB_QOS_PACKET_PAGES_REG		0x0087
+#define RTL8366RB_QOS_QUEUE_GAP_REG		0x02f5
+#define RTL8366RB_QOS_RESET_REG			0x0100
+#define RTL8366RB_QOS_RESET_QUEUES		BIT(2)
+
+/**
+ * rtl8366rb_qos_get_port_prio() - read a port's internal default priority
+ * @priv: Realtek switch instance
+ * @port: Physical ingress port number, from 0 to 5
+ *
+ * Context: Process context. May sleep.
+ * Return: Internal priority as an IEEE 802.1Q traffic type, or a negative
+ * error number.
+ */
+int rtl8366rb_qos_get_port_prio(struct realtek_priv *priv, int port)
+{
+	u32 val;
+	int ret;
+
+	ret = regmap_read(priv->map, RTL8366RB_QOS_PORT_PRIO_REG(port), &val);
+	if (ret)
+		return ret;
+
+	return ieee8021q_pcp_to_tt((val >> RTL8366RB_QOS_PORT_PRIO_SHIFT(port)) & 7);
+}
+
+/**
+ * rtl8366rb_qos_set_pcp_prio() - set a global PCP-to-priority mapping
+ * @priv: Realtek switch instance
+ * @pcp: Ingress IEEE 802.1p priority, from 0 to 7
+ * @iprio: Internal priority as an IEEE 802.1Q traffic type, from 0 to 7
+ *
+ * The mapping applies to every port that trusts PCP classification.
+ *
+ * Context: Process context. May sleep.
+ * Return: Zero on success or a negative error number.
+ */
+int rtl8366rb_qos_set_pcp_prio(struct realtek_priv *priv, u8 pcp, u8 iprio)
+{
+	unsigned int shift = 3 * (pcp % 4);
+	int prio = ieee8021q_tt_to_pcp(iprio);
+
+	if (prio < 0)
+		return prio;
+
+	return regmap_update_bits(priv->map, RTL8366RB_QOS_PCP_REG(pcp),
+				 7 << shift, prio << shift);
+}
+
+/**
+ * rtl8366rb_qos_get_dscp_prio() - read a global DSCP-to-priority mapping
+ * @priv: Realtek switch instance
+ * @dscp: Differentiated Services Code Point, from 0 to 63
+ *
+ * Serialize reads of entries spanning two registers with other map users.
+ *
+ * Context: Process context. Takes priv->map_lock.
+ * Return: Internal priority as an IEEE 802.1Q traffic type, or a negative
+ * error number.
+ */
+int rtl8366rb_qos_get_dscp_prio(struct realtek_priv *priv, u8 dscp)
+{
+	unsigned int reg = RTL8366RB_QOS_DSCP_BASE + (3 * dscp) / 16;
+	unsigned int shift = (3 * dscp) % 16;
+	u32 lo, hi;
+	int ret;
+
+	/* Unlike PCP, DSCP fields are packed without padding. Eight of the
+	 * 64 entries straddle a register boundary. Serialize both accesses.
+	 */
+	rtl83xx_lock(priv);
+	ret = regmap_read(priv->map_nolock, reg, &lo);
+	if (ret)
+		goto out;
+	if (shift > 13) {
+		ret = regmap_read(priv->map_nolock, reg + 1, &hi);
+		if (ret)
+			goto out;
+		lo |= hi << 16;
+	}
+	ret = ieee8021q_pcp_to_tt((lo >> shift) & 7);
+out:
+	rtl83xx_unlock(priv);
+	return ret;
+}
+
+/**
+ * rtl8366rb_qos_set_dscp_prio() - set a global DSCP-to-priority mapping
+ * @priv: Realtek switch instance
+ * @dscp: Differentiated Services Code Point, from 0 to 63
+ * @iprio: Internal priority as an IEEE 802.1Q traffic type, from 0 to 7
+ *
+ * Serialize updates of entries spanning two registers. If the second write
+ * fails, attempt to restore the first register. The lock does not make the
+ * two writes atomic to packet classification in hardware.
+ *
+ * Context: Process context. Takes priv->map_lock.
+ * Return: Zero on success or a negative error number.
+ */
+int rtl8366rb_qos_set_dscp_prio(struct realtek_priv *priv, u8 dscp, u8 iprio)
+{
+	unsigned int reg = RTL8366RB_QOS_DSCP_BASE + (3 * dscp) / 16;
+	unsigned int shift = (3 * dscp) % 16;
+	u32 mask = 7 << shift, val;
+	u32 old;
+	int ret;
+
+	ret = ieee8021q_tt_to_pcp(iprio);
+	if (ret < 0)
+		return ret;
+	val = ret << shift;
+
+	rtl83xx_lock(priv);
+	ret = regmap_read(priv->map_nolock, reg, &old);
+	if (ret)
+		goto out;
+	ret = regmap_update_bits(priv->map_nolock, reg, mask & 0xffff,
+				 val & 0xffff);
+	if (ret || shift <= 13)
+		goto out;
+	ret = regmap_update_bits(priv->map_nolock, reg + 1, mask >> 16,
+				 val >> 16);
+	if (ret && regmap_write(priv->map_nolock, reg, old))
+		dev_err(priv->dev, "failed to restore DSCP priority\n");
+out:
+	rtl83xx_unlock(priv);
+	return ret;
+}
+
+/**
+ * rtl8366rb_qos_set_apptrust() - set switch-wide classification trust
+ * @priv: Realtek switch instance
+ * @port: Requested port; the setting affects all ports, including the CPU
+ * @trust: Enabled sources indexed by enum rtl83xx_apptrust_slot
+ * @n: Number of elements in @trust; must equal RTL83XX_APPTRUST_COUNT
+ *
+ * Apply fixed precedence DSCP, then PCP, then the port default. Disable
+ * untrusted sources and ACL priority selection in the same register write.
+ *
+ * Context: Process context. May sleep.
+ * Return: Zero on success or a negative error number.
+ */
+int rtl8366rb_qos_set_apptrust(struct realtek_priv *priv, int port,
+			       const bool *trust, unsigned int n)
+{
+	u32 val = FIELD_PREP(RTL8366RB_QOS_PRIDEC_PORT_MASK, 1);
+
+	if (n != RTL83XX_APPTRUST_COUNT)
+		return -EINVAL;
+
+	/* One global decision register, including the CPU port. Ranks are
+	 * one-hot: DSCP (4) > PCP (2) > port (1). Zero disables a source.
+	 * ACL remains disabled. Write all sources together.
+	 */
+	if (trust[RTL83XX_APPTRUST_DSCP])
+		val |= FIELD_PREP(RTL8366RB_QOS_PRIDEC_DSCP_MASK, 4);
+	if (trust[RTL83XX_APPTRUST_PCP])
+		val |= FIELD_PREP(RTL8366RB_QOS_PRIDEC_PCP_MASK, 2);
+
+	return regmap_write(priv->map, RTL8366RB_QOS_PRIDEC_REG, val);
+}
+
+/**
+ * rtl8366rb_qos_get_apptrust() - read switch-wide classification trust
+ * @priv: Realtek switch instance
+ * @port: Requested port; the hardware setting is shared by all ports
+ * @trust: Output array indexed by enum rtl83xx_apptrust_slot
+ * @n: Number of elements in @trust; must equal RTL83XX_APPTRUST_COUNT
+ *
+ * Context: Process context. May sleep.
+ * Return: Zero on success or a negative error number.
+ */
+int rtl8366rb_qos_get_apptrust(struct realtek_priv *priv, int port, bool *trust,
+			       unsigned int n)
+{
+	u32 val;
+	int ret;
+
+	if (n != RTL83XX_APPTRUST_COUNT)
+		return -EINVAL;
+	ret = regmap_read(priv->map, RTL8366RB_QOS_PRIDEC_REG, &val);
+	if (ret)
+		return ret;
+
+	trust[RTL83XX_APPTRUST_DSCP] = !!(val & RTL8366RB_QOS_PRIDEC_DSCP_MASK);
+	trust[RTL83XX_APPTRUST_PCP] = !!(val & RTL8366RB_QOS_PRIDEC_PCP_MASK);
+	return 0;
+}
+
+/**
+ * rtl8366rb_qos_init_port() - initialize a port's QoS baseline
+ * @priv: Realtek switch instance
+ * @port: Available physical port number, from 0 to 5
+ *
+ * Select four strict-priority queues, disable rate limiting, program buffer
+ * thresholds and initialize the default internal priority and untagged PCP.
+ *
+ * Context: Process context during switch setup. May sleep.
+ * Return: Zero on success or a negative error number.
+ */
+static int rtl8366rb_qos_init_port(struct realtek_priv *priv, int port)
+{
+	unsigned int shift = 3 * (port % 5);
+	int group, ret;
+
+	/* The queue count is literal, not the table index. Four selects the
+	 * table at (4 - 1) * 8 and uses hardware QIDs 0, 1, 2 and 5.
+	 */
+	ret = regmap_update_bits(priv->map, RTL8366RB_QOS_QNUM_REG(port),
+				 7 << shift, RTL8366RB_QOS_NUM_QUEUES << shift);
+	if (ret)
+		return ret;
+	/* Keep the port scheduler enabled even when all queues are strict.
+	 * Disable only average/peak rate limiting; select queue types below.
+	 */
+	ret = regmap_update_bits(priv->map, RTL8366RB_QOS_SCHED_REG(port),
+				 RTL8366RB_QOS_SCHED_DISABLE << shift,
+				 RTL8366RB_QOS_SCHED_RATE_DISABLE << shift);
+	if (ret)
+		return ret;
+	ret = regmap_update_bits(priv->map, RTL8366RB_QOS_WFQ_REG(port),
+				 0x3f << (6 * (port % 2)), 0);
+	if (ret)
+		return ret;
+	ret = regmap_update_bits(priv->map, RTL8366RB_QOS_INGRESS_BW_REG(port),
+				 RTL8366RB_QOS_BW_MASK, RTL8366RB_QOS_BW_MASK);
+	if (ret)
+		return ret;
+	ret = regmap_update_bits(priv->map, RTL8366RB_QOS_EGRESS_BW_REG(port),
+				 RTL8366RB_QOS_BW_MASK, RTL8366RB_QOS_BW_MASK);
+	if (ret)
+		return ret;
+
+	/* Vendor four-queue buffer thresholds. Descriptor units are two
+	 * descriptors; packet units are four packets. Groups are Q0, Q1..4,
+	 * and Q5. This is ordinary buffer flow control, not PFC.
+	 */
+	for (group = 0; group < 3; group++) {
+		ret = regmap_write(priv->map, RTL8366RB_QOS_QDESC_REG(port, group),
+				   (32 << 9) | 36);
+		if (ret)
+			return ret;
+		ret = regmap_update_bits(priv->map,
+					 RTL8366RB_QOS_QPKT_REG(port, group),
+					 GENMASK(9, 0), (5 << 6) | 6);
+		if (ret)
+			return ret;
+	}
+	ret = regmap_write(priv->map, RTL8366RB_QOS_PORT_FCOFF_REG(port),
+			   (276 << 6) | 0x3f);
+	if (ret)
+		return ret;
+	ret = regmap_update_bits(priv->map, RTL8366RB_QOS_PORT_FCON_REG(port),
+				 GENMASK(9, 0), 288);
+	if (ret)
+		return ret;
+	return rtl83xx_qos_init_port(&priv->ds, port);
+}
+
+/**
+ * rtl8366rb_qos_init() - initialize QoS classification and scheduling
+ * @priv: Realtek switch instance
+ *
+ * Initialize the global PCP and DSCP mappings and four-queue traffic-type
+ * mapping. Configure available ports, disable remarking, enable QoS and
+ * reset the queues. Initially only the port default priority is trusted.
+ * On success, advertise four transmit queues and global DSCP mappings to DSA.
+ *
+ * Context: Process context during switch setup, while ports are blocked.
+ * Return: Zero on success or a negative error number.
+ */
+int rtl8366rb_qos_init(struct realtek_priv *priv)
+{
+	/* The vendor four-queue layout uses Q0, Q1, Q2 and Q5. On DIR-685
+	 * (revision 3), requesting six queues still selects this table;
+	 * directing traffic to the inactive Q3/Q4 can stall forwarding.
+	 */
+	static const u8 queue_ids[RTL8366RB_QOS_NUM_QUEUES] = { 0, 1, 2, 5 };
+	static const struct {
+		u16 reg;
+		u16 mask;
+		u16 val;
+	} thresholds[] = {
+		{ RTL8366RB_QOS_BUFFER_DROP_REG, GENMASK(9, 0), 1000 },
+		{ RTL8366RB_QOS_SHARED_FCOFF_REG, GENMASK(9, 0), 360 },
+		{ RTL8366RB_QOS_SHARED_FCON_REG, GENMASK(9, 0), 384 },
+		{ RTL8366RB_QOS_SYSTEM_FCOFF_REG, GENMASK(9, 0), 526 },
+		{ RTL8366RB_QOS_SYSTEM_FCON_REG, GENMASK(9, 0), 562 },
+		{ RTL8366RB_QOS_PACKET_PAGES_REG, BIT(15) | GENMASK(8, 0), 0x60 },
+		{ RTL8366RB_QOS_QUEUE_GAP_REG, GENMASK(8, 0), 72 },
+	};
+	bool trust[RTL83XX_APPTRUST_COUNT] = { };
+	struct dsa_switch *ds = &priv->ds;
+	struct dsa_port *dp;
+	int i, ret;
+	u32 val;
+
+	ret = regmap_update_bits(priv->map, RTL8366RB_SGCR,
+				 RTL8366RB_SGCR_QOS_EN, 0);
+	if (ret)
+		return ret;
+	ret = rtl8366rb_qos_set_apptrust(priv, 0, trust, ARRAY_SIZE(trust));
+	if (ret)
+		return ret;
+	ret = rtl83xx_qos_init(ds);
+	if (ret)
+		return ret;
+	for (i = 0; i < IEEE8021Q_TT_MAX; i++) {
+		unsigned int entry = (RTL8366RB_QOS_NUM_QUEUES - 1) * 8 + i;
+		unsigned int shift = 3 * (entry % 5);
+		int tt = ieee8021q_pcp_to_tt(i);
+		int tc = ieee8021q_tt_to_tc(tt, RTL8366RB_QOS_NUM_QUEUES);
+
+		/* Hardware priorities use PCP encoding, where 1 is below 0. */
+		if (tc < 0)
+			return tc;
+		ret = regmap_update_bits(priv->map,
+					 RTL8366RB_QOS_QMAP_BASE + entry / 5,
+					 7 << shift, queue_ids[tc] << shift);
+		if (ret)
+			return ret;
+	}
+	for (i = 0; i < ARRAY_SIZE(thresholds); i++) {
+		ret = regmap_update_bits(priv->map, thresholds[i].reg,
+					 thresholds[i].mask, thresholds[i].val);
+		if (ret)
+			return ret;
+	}
+	dsa_switch_for_each_available_port(dp, ds) {
+		ret = rtl8366rb_qos_init_port(priv, dp->index);
+		if (ret)
+			return ret;
+	}
+	/* Classify without rewriting the packet's PCP or DSCP. */
+	ret = regmap_update_bits(priv->map, RTL8366RB_QOS_REMARK_REG,
+				 RTL8366RB_QOS_REMARK_MASK, 0);
+	if (ret)
+		return ret;
+	ret = regmap_update_bits(priv->map, RTL8366RB_SGCR,
+				 RTL8366RB_SGCR_QOS_EN, RTL8366RB_SGCR_QOS_EN);
+	if (ret)
+		return ret;
+	ret = regmap_update_bits(priv->map, RTL8366RB_QOS_RESET_REG,
+				 RTL8366RB_QOS_RESET_QUEUES, RTL8366RB_QOS_RESET_QUEUES);
+	if (ret)
+		return ret;
+	ret = regmap_read_poll_timeout(priv->map, RTL8366RB_QOS_RESET_REG, val,
+				       !(val & RTL8366RB_QOS_RESET_QUEUES),
+				       1000, 100000);
+	if (ret)
+		return ret;
+
+	ds->num_tx_queues = RTL8366RB_QOS_NUM_QUEUES;
+	ds->dscp_prio_mapping_is_global = true;
+	return 0;
+}
diff --git a/drivers/net/dsa/realtek/rtl8366rb-qos.h b/drivers/net/dsa/realtek/rtl8366rb-qos.h
index 1d98b0b84b9b..5ed6faf59380 100644
--- a/drivers/net/dsa/realtek/rtl8366rb-qos.h
+++ b/drivers/net/dsa/realtek/rtl8366rb-qos.h
@@ -10,4 +10,14 @@
 int rtl8366rb_qos_set_port_prio(struct realtek_priv *priv, int port, u8 iprio,
 				u8 untag_pcp);
 
+int rtl8366rb_qos_init(struct realtek_priv *priv);
+int rtl8366rb_qos_get_port_prio(struct realtek_priv *priv, int port);
+int rtl8366rb_qos_set_pcp_prio(struct realtek_priv *priv, u8 pcp, u8 iprio);
+int rtl8366rb_qos_get_dscp_prio(struct realtek_priv *priv, u8 dscp);
+int rtl8366rb_qos_set_dscp_prio(struct realtek_priv *priv, u8 dscp, u8 iprio);
+int rtl8366rb_qos_set_apptrust(struct realtek_priv *priv, int port,
+			       const bool *trust, unsigned int n);
+int rtl8366rb_qos_get_apptrust(struct realtek_priv *priv, int port, bool *trust,
+			       unsigned int n);
+
 #endif
diff --git a/drivers/net/dsa/realtek/rtl8366rb.c b/drivers/net/dsa/realtek/rtl8366rb.c
index 3729fcae25db..41ad3369b652 100644
--- a/drivers/net/dsa/realtek/rtl8366rb.c
+++ b/drivers/net/dsa/realtek/rtl8366rb.c
@@ -28,11 +28,11 @@
 #include "realtek-smi.h"
 #include "realtek-mdio.h"
 #include "rtl83xx.h"
+#include "rtl83xx-qos.h"
 #include "rtl8366rb.h"
 #include "rtl8366rb-qos.h"
 
 /* Switch Global Configuration register */
-#define RTL8366RB_SGCR				0x0000
 #define RTL8366RB_SGCR_EN_BC_STORM_CTRL		BIT(0)
 #define RTL8366RB_SGCR_MAX_LENGTH(a)		((a) << 4)
 #define RTL8366RB_SGCR_MAX_LENGTH_MASK		RTL8366RB_SGCR_MAX_LENGTH(0x3)
@@ -275,7 +275,6 @@
 #define RTL8366RB_BDTH_REG_DEFAULT	16383
 
 /* QOS */
-#define RTL8366RB_QOS			BIT(15)
 /* Include/Exclude Preamble and IFG (20 bytes). 0:Exclude, 1:Include. */
 #define RTL8366RB_QOS_DEFAULT_PREIFG	1
 
@@ -1118,6 +1117,10 @@ static int rtl8366rb_setup(struct dsa_switch *ds)
 	if (ret)
 		return ret;
 
+	ret = rtl8366rb_qos_init(priv);
+	if (ret)
+		return ret;
+
 	ret = rtl8366rb_setup_cascaded_irq(priv);
 	if (ret)
 		dev_info(priv->dev, "no interrupt support\n");
@@ -2234,6 +2237,13 @@ static const struct dsa_switch_ops rtl8366rb_switch_ops = {
 	.port_fast_age = rtl8366rb_port_fast_age,
 	.port_change_mtu = rtl8366rb_change_mtu,
 	.port_max_mtu = rtl8366rb_max_mtu,
+	.port_get_default_prio = rtl83xx_port_get_default_prio,
+	.port_set_default_prio = rtl83xx_port_set_default_prio,
+	.port_get_apptrust = rtl83xx_port_get_apptrust,
+	.port_set_apptrust = rtl83xx_port_set_apptrust,
+	.port_get_dscp_prio = rtl83xx_port_get_dscp_prio,
+	.port_add_dscp_prio = rtl83xx_port_add_dscp_prio,
+	.port_del_dscp_prio = rtl83xx_port_del_dscp_prio,
 	.port_hsr_join = dsa_port_simple_hsr_join,
 	.port_hsr_leave = dsa_port_simple_hsr_leave,
 };
@@ -2244,6 +2254,13 @@ static const struct realtek_ops rtl8366rb_ops = {
 	.port_add_isolation = rtl8366rb_port_add_isolation,
 	.port_remove_isolation = rtl8366rb_port_remove_isolation,
 	.port_set_learning = rtl8366rb_port_set_learning,
+	.qos_get_port_prio = rtl8366rb_qos_get_port_prio,
+	.qos_set_port_prio = rtl8366rb_qos_set_port_prio,
+	.qos_set_pcp_prio = rtl8366rb_qos_set_pcp_prio,
+	.qos_get_dscp_prio = rtl8366rb_qos_get_dscp_prio,
+	.qos_set_dscp_prio = rtl8366rb_qos_set_dscp_prio,
+	.qos_set_apptrust = rtl8366rb_qos_set_apptrust,
+	.qos_get_apptrust = rtl8366rb_qos_get_apptrust,
 	.phy_read	= rtl8366rb_phy_read,
 	.phy_write	= rtl8366rb_phy_write,
 };
diff --git a/drivers/net/dsa/realtek/rtl8366rb.h b/drivers/net/dsa/realtek/rtl8366rb.h
index 2d7637029dca..bb580abcc58b 100644
--- a/drivers/net/dsa/realtek/rtl8366rb.h
+++ b/drivers/net/dsa/realtek/rtl8366rb.h
@@ -11,6 +11,9 @@
 #define RTL8366RB_NUM_LEDGROUPS		4
 #define RTL8366RB_PHY_ADDR_MAX		31
 
+#define RTL8366RB_SGCR			0x0000
+#define RTL8366RB_SGCR_QOS_EN		BIT(15)
+
 /* LED control registers */
 /* The LED blink rate is global; it is used by all triggers in all groups. */
 #define RTL8366RB_LED_BLINKRATE_REG		0x0430

-- 
2.56.1

