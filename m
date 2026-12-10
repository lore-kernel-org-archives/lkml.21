Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796920032;
	b=Ym+eBfqNgZbt5lvyulW0bRXEVUVc+26EL85BBaBCe/p/B1OoTar0WYVY8ZH09qVs/Bs8
	 KQgV0lP0h2h+a/J10EOvyjBcjU10dYbVPfFSVCMVOp0MLdEN7JmTXqGXRd7WkC6opHQUZ
	 965s2/Uhv0NfnERwYLp62VDLh0UYDDEeybLZ16mSwFd18xHa1W5wqMk6Wb+vyl5iiVQPW
	 BEuFbMlYEoI9+wZQ3gM+YSDBap90hLK9umVUdIcFOnSmHsjfUGL9MZ42Rmpb5hDX91VV1
	 xt9eLkPR/SDz+20PWggMK9OMNHmJcvdGx+uvEMRC5othq4m5muITSYNKtL7HFr+uSdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920032;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o48LWsaOR5MpCORhaHl9c3T40fSXrJ8zyoqg/hnRd3E=;
	b=wdb5aBGLUW/JNReuWT+dT8TQwLx9zWiJKpiXMZCygpz/ZTCDKYquqy+t6yDtLc/qCTbq
	 XpIdVFh7ipPc2O5fwTxIUFXlF21hahijAxXeIIjRKCZq+LgMQkns8KPklqMQ38k4t/sVg
	 9MeGOlr/Y76N3Xspa2FpOsAOqy2z7hmCYL3kZznSOIlPkHPGJb7Twv1eAY0i49q+f6FJ6
	 nJ9Rmr7F4oXxDk6RXo9P+Ljrz+E/5wlsD/pngas4o1CMxHb91PrpbfDd8cJk1qQ6rpU40
	 Pq33/QLfohqwWdMuUyHfSknSUsqpEzChiqhmd0DlLEPi3VqdlUS8wpfKreD0revVhqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnBpQdm4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EE4A60A260C;
	Thu, 10 Dec 2026 16:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnBpQdm4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796920031;
	b=sa9dPMirmwg9e4uqXoRVajMnmxM2bvFTzy92kSFUlf+l7TalSy1nIxOv9ek6AaoXDvKo
	 ITXdETZAlwhCjF9S0zhbX43bToTPzfedQhKpCzDrR+f/xhxaGCHtiBcT0Bi+hLeHP2o0k
	 ulGACGH8GEqrbCUijKF4MeTrSHn6T1lkSiXNsr3qWA8MnhX7Mk56+U9TvctTcvT9DzBkB
	 CaG205EDC8T6fvlF6pbPIhucTFaQI+5woFETVPao7A9wTamti7EIT5/jS5MekuiG5bq2Z
	 1EBZCWdosvWR443hAMCZawyg5WV+i07mrhnnmlajED44c3yRjeOc2K26uiyG8sQ1Otg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920031;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o48LWsaOR5MpCORhaHl9c3T40fSXrJ8zyoqg/hnRd3E=;
	b=FrbohT8tEij4iwyzKbWXiigDs7VFW0JYsUVY2w62DY8JFnf6bCPEAhPTzHf6vPRaA+/D
	 Bogaeu6IVW1YcPGaNL9aVOTdXMaR9zzvoEw6S1K1pP1RBmz6pNrBNDhVi6yn/IFCZHiok
	 ezIuiR2LjC652/ZJo8Esi8TXfSnku1gJm0yEeeL33JCoRvmgwK0Nb1ZnYIgAPsHh23cJz
	 4O9YSqKTi1rDO3DTIX7GcJjMRB44nNhKmkoo+bonEccRs8c5P5+qImgW2z5PUjZpTkYRc
	 Rszr8akpNop1uRnG7Pa45hz2zw5pyr3Sp+Mbb77B1ehlnRLN6H4taWp+7yvpKFDBB0Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41D291F00A1E;
	Thu, 10 Dec 2026 16:27:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920031;
	bh=o48LWsaOR5MpCORhaHl9c3T40fSXrJ8zyoqg/hnRd3E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=MnBpQdm4QRU+WQECbnJdvQt8LTzF7/4rw5zk94xpc/0SPmR7IujDSds/ov8/b2V2b
	 VNBMjCdZWGzYnzAHN3qbSmHP1K7A8uiksmyBaUNDLz3xUdamogdYK0VchcCgDrDJi4
	 P6bzSayatGZVLPLO7PxYKXSgIO8eDNcYW81hAaFCkPiMIX4Nr8wRUVynG4VkPPhg5D
	 eJbfeMbyYqPc/QKHV8KPna4eE0jqVjOIGxfHCNPf6ZOrRyrcXdA0K5Rlf9MrxT1E7R
	 45PBtMPuJ7QQpsbho6aNflqMwBPfZnJLPSfz2ksGMOk4dZYmixItTba6gs0yUW+q7t
	 wlsn709bhso0Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C4BE1521A4;
	Thu, 10 Dec 2026 16:27:09 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 16:27:08 +0000
Subject: [PATCH RFC net-next v2 2/8] net: dsa: add a tagger for MediaTek
 DMA descriptor metadata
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
Message-Id: <20261210-mt7620-dsa-rfc-draft-20261208-v2-2-18fc0c79bd05@gmail.com>
References: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
In-Reply-To: <20261210-mt7620-dsa-rfc-draft-20261208-v2-0-18fc0c79bd05@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Daniel Golle <daniel@makrotopia.org>, Qingfang Deng <dqfext@gmail.com>, 
 SkyLake Huang <SkyLake.Huang@mediatek.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vladimir Oltean <olteanv@gmail.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 "Chester A. Unal" <chester.a.unal@arinc9.com>, Felix Fietkau <nbd@nbd.name>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 =?utf-8?q?Ar=C4=B1n=C3=A7_=C3=9CNAL?= <arinc.unal@arinc9.com>, 
 Landen Chao <Landen.Chao@mediatek.com>, Sean Wang <sean.wang@mediatek.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 devicetree@vger.kernel.org, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796920027; l=6618;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=HBjYvVUtWvkXOlvjW5bTma5iDFzzIqX44TzEam01SO0=;
 b=4anlLBe7LR8AyiFJxYI+V+CFxZ5rHKXNU/Q3MGQ5x7p9sPgzIyWjHqAypvTqhlDY3PQITuIoC
 2jYpqq66E+xDvP/rJFuKsDTdCrH/L97aPesA8HTvH8+Q3McPIrcAKaC
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

The MT7620 frame engine does not carry the switch port in the frame.
The destination port map is written to the TX DMA descriptor and the
source port is reported in the RX descriptor.

Represent this as a tag protocol without an in-band header and without
frame size overhead. On transmit the tagger attaches a per-port
METADATA_HW_PORT_MUX destination, which the conduit driver translates
into the descriptor field. On receive the conduit attaches the same
kind of metadata and the DSA core dispatches on it before the tagger
is consulted, so the tagger's receive hook only sees frames that
arrived without metadata and drops them.

Only the user port number crosses this interface. The DSA receive path
resolves it on switch 0. Another conduit can translate different DMA
descriptors to the same metadata if it uses the same port numbering and
needs no additional tag information.

The per-port destinations are allocated when the tagger is connected
to a switch and released when it is disconnected. Each transmitted skb
holds a reference, because netpoll can keep an skb beyond the RCU
section it was tagged in.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 MAINTAINERS           |  1 +
 include/net/dsa.h     |  2 ++
 net/dsa/Kconfig       | 11 ++++++
 net/dsa/Makefile      |  1 +
 net/dsa/tag_mtk_oob.c | 96 +++++++++++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 111 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index c139a1100dee..7f5e1033f336 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17244,6 +17244,7 @@ F:	drivers/net/dsa/mt7530-mdio.c
 F:	drivers/net/dsa/mt7530-mmio.c
 F:	drivers/net/dsa/mt7530.*
 F:	net/dsa/tag_mtk.c
+F:	net/dsa/tag_mtk_oob.c
 
 MEDIATEK T7XX 5G WWAN MODEM DRIVER
 M:	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
diff --git a/include/net/dsa.h b/include/net/dsa.h
index 09f3043d57f0..edf44a6b73a6 100644
--- a/include/net/dsa.h
+++ b/include/net/dsa.h
@@ -63,6 +63,7 @@ struct tc_action;
 #define DSA_TAG_PROTO_MT7628_VALUE		35
 #define DSA_TAG_PROTO_KS8995_VALUE		36
 #define DSA_TAG_PROTO_LAN9645X_VALUE		37
+#define DSA_TAG_PROTO_MTK_OOB_VALUE		38
 
 enum dsa_tag_protocol {
 	DSA_TAG_PROTO_NONE		= DSA_TAG_PROTO_NONE_VALUE,
@@ -103,6 +104,7 @@ enum dsa_tag_protocol {
 	DSA_TAG_PROTO_MT7628		= DSA_TAG_PROTO_MT7628_VALUE,
 	DSA_TAG_PROTO_KS8995		= DSA_TAG_PROTO_KS8995_VALUE,
 	DSA_TAG_PROTO_LAN9645X		= DSA_TAG_PROTO_LAN9645X_VALUE,
+	DSA_TAG_PROTO_MTK_OOB		= DSA_TAG_PROTO_MTK_OOB_VALUE,
 };
 
 struct dsa_switch;
diff --git a/net/dsa/Kconfig b/net/dsa/Kconfig
index bdeb60af764b..fd5108dddf23 100644
--- a/net/dsa/Kconfig
+++ b/net/dsa/Kconfig
@@ -185,6 +185,17 @@ config NET_DSA_TAG_QCA
 	  Say Y or M if you want to enable support for tagging frames for
 	  the Qualcomm Atheros QCA8K switches.
 
+config NET_DSA_TAG_MTK_OOB
+	tristate "Tag driver for MediaTek descriptor metadata"
+	help
+	  Say Y or M if you want to enable support for MediaTek switches
+	  whose frame engine selects the destination port in the transmit
+	  descriptor and reports the source port in the receive descriptor.
+
+	  The Ethernet conduit driver must exchange DSA hardware-port
+	  metadata with the DMA descriptors in both directions. The metadata
+	  identifies a user port on switch 0 and carries no switch index.
+
 config NET_DSA_TAG_RTL4_A
 	tristate "Tag driver for Realtek 4 byte protocol A tags"
 	help
diff --git a/net/dsa/Makefile b/net/dsa/Makefile
index 3cd53124448d..2ffd41adc937 100644
--- a/net/dsa/Makefile
+++ b/net/dsa/Makefile
@@ -31,6 +31,7 @@ obj-$(CONFIG_NET_DSA_TAG_LAN9303) += tag_lan9303.o
 obj-$(CONFIG_NET_DSA_TAG_LAN9645X) += tag_lan9645x.o
 obj-$(CONFIG_NET_DSA_TAG_MT7628) += tag_mt7628.o
 obj-$(CONFIG_NET_DSA_TAG_MTK) += tag_mtk.o
+obj-$(CONFIG_NET_DSA_TAG_MTK_OOB) += tag_mtk_oob.o
 obj-$(CONFIG_NET_DSA_TAG_MXL_862XX) += tag_mxl862xx.o
 obj-$(CONFIG_NET_DSA_TAG_MXL_GSW1XX) += tag_mxl-gsw1xx.o
 obj-$(CONFIG_NET_DSA_TAG_NETC) += tag_netc.o
diff --git a/net/dsa/tag_mtk_oob.c b/net/dsa/tag_mtk_oob.c
new file mode 100644
index 000000000000..93d8f3ad3a01
--- /dev/null
+++ b/net/dsa/tag_mtk_oob.c
@@ -0,0 +1,96 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/* MediaTek DMA descriptor metadata DSA tag support */
+
+#include <net/dst_metadata.h>
+
+#include "tag.h"
+
+#define MTK_OOB_NAME	"mtk-oob"
+
+struct mtk_oob_tagger_data {
+	unsigned int num_ports;
+	struct metadata_dst *meta[];
+};
+
+static struct sk_buff *mtk_oob_xmit(struct sk_buff *skb,
+				    struct net_device *dev)
+{
+	struct dsa_port *dp = dsa_user_to_port(dev);
+	struct mtk_oob_tagger_data *data = dp->ds->tagger_data;
+
+	skb_dst_drop(skb);
+	/* Take a reference: netpoll may hold the skb beyond the RCU section. */
+	dst_hold(&data->meta[dp->index]->dst);
+	skb_dst_set(skb, &data->meta[dp->index]->dst);
+
+	return skb;
+}
+
+static struct sk_buff *mtk_oob_rcv(struct sk_buff *skb,
+				   struct net_device *dev)
+{
+	dev_err_ratelimited(&dev->dev,
+			    "RX frame arrived without hardware-port metadata\n");
+	kfree_skb(skb);
+	return NULL;
+}
+
+static int mtk_oob_connect(struct dsa_switch *ds)
+{
+	struct mtk_oob_tagger_data *data;
+	struct metadata_dst *md_dst;
+	int port;
+
+	data = kzalloc(struct_size(data, meta, ds->num_ports), GFP_KERNEL);
+	if (!data)
+		return -ENOMEM;
+
+	data->num_ports = ds->num_ports;
+	for (port = 0; port < ds->num_ports; port++) {
+		md_dst = metadata_dst_alloc(0, METADATA_HW_PORT_MUX,
+					    GFP_KERNEL);
+		if (!md_dst)
+			goto err_free;
+
+		md_dst->u.port_info.port_id = port;
+		data->meta[port] = md_dst;
+	}
+
+	ds->tagger_data = data;
+
+	return 0;
+
+err_free:
+	while (port--)
+		dst_release(&data->meta[port]->dst);
+	kfree(data);
+
+	return -ENOMEM;
+}
+
+static void mtk_oob_disconnect(struct dsa_switch *ds)
+{
+	struct mtk_oob_tagger_data *data = ds->tagger_data;
+	int port;
+
+	for (port = 0; port < data->num_ports; port++)
+		dst_release(&data->meta[port]->dst);
+
+	kfree(data);
+	ds->tagger_data = NULL;
+}
+
+static const struct dsa_device_ops mtk_oob_ops = {
+	.name		= MTK_OOB_NAME,
+	.proto		= DSA_TAG_PROTO_MTK_OOB,
+	.connect	= mtk_oob_connect,
+	.disconnect	= mtk_oob_disconnect,
+	.xmit		= mtk_oob_xmit,
+	.rcv		= mtk_oob_rcv,
+};
+
+MODULE_DESCRIPTION("MediaTek DMA descriptor metadata DSA tag driver");
+MODULE_LICENSE("GPL");
+MODULE_ALIAS_DSA_TAG_DRIVER(DSA_TAG_PROTO_MTK_OOB, MTK_OOB_NAME);
+
+module_dsa_tag_driver(mtk_oob_ops);

-- 
2.53.0


