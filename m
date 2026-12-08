Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762368;
	b=ATxQ54peDW0lloMWgAF+wia6pZU3T+FuBXbtfa2glQ01Q2AVLprjHv+GP+L7HJ9PW0tC
	 E00G2dYIhC9twCPl7Tqr9/FYd4ejlxTSnD23pguiLhW273NKWpvmJZCiM7IPXFCtbHfAM
	 mH3o1ukLvRGwaPswskRz6cAQiI73g7wYSSIigZ3tBExX4iUJK3wFk9X7+52tDGAWvQAlL
	 rDODQh1BvnrfXyeCkQgz9almlFxZe67tongAofeECU6CIgsGEZjXhBwlonet09Ai8VQas
	 BPdlihWRAEdqridqaWTEZ8q2AF9df8tP7oUbxO6KkU6facC6NDgBut44uTAg8nMwKeA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762368;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WmMCxy3Q9MXssdrmlR87utZ7YD0Okokxr+B2iP8Zb+A=;
	b=e2LkfZH5Mdr6jKAo4WKgNcNHA9zZ4+cTdCRudDN2JpMOhu1INBh/M3Nnxi8hAPeOsI9l
	 rDUYNc41UjQuAiCuGjJJiodn2YUs7Dq21unufz2saM7c80u64R1QCNq781GIUqMjBjo/m
	 hNML8OO+BqYH06BMiPgYpItgEPIUx26oXv5zzLTaxxsCKknLMIYf8VOOeJi/LFN+1Q8Gx
	 rueXsFdjrCfqzicJYPGV58VRwgy8OxtYOof6wrPwGsV2Lc05GsRaZbShOpuwjPG0vvoQB
	 3psnzdJIJXKJXtMo17midvQS1gbb8HJ83+vwo7tIZtjGqNavJAHBOjGCA1l+iRId6nA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIgHpjBW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0F1606A688;
	Tue,  8 Dec 2026 20:39:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CIgHpjBW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796762368;
	b=IncDCq1XfEb3h7qvMBBC90GFrZv8HoIPrXpQQC0WCTzXFwS1skogb5quVwCS6PXURuq3
	 BxLtQDtaBwT2f0oEjtHchYbJX+jV7R4oYaeGBQN3/z77aWJmuGF3EPqQsq+5Lyy3kDeRh
	 vgq7K9Jo1m+KVmffJs5PsBznVJY48hzBGdhWwe4/wnRG5HVo/21pSud31oSEAotcOGauo
	 3Yy/SVDi/gQQxRTl4WClU6s7XfJfUX4Uh2AsU4H5FY/iouL7gBn2VXxXlhdt3WOcdGgys
	 TQyn7AuoX7HNixNK3EmXVq7w6qfb3HtokS/Hu0QH0oR3EfDiQ1IeGFRhiUpk9T9LSuQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796762368;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WmMCxy3Q9MXssdrmlR87utZ7YD0Okokxr+B2iP8Zb+A=;
	b=tLLJGIYJhOaWNyebBlq7AVa2BeHAn7gD63CEmjRAxk13ShYxzyk/NH5abBFZ9g/GagDJ
	 47ni+jX0gQl+ezhwaeOUYZD/m/1pyJ91leylKAKrd8FYh4criV2TQPBP3FRtNxr30frfE
	 6Daqjg/1l4lJszKkgpgJ97ScjZhwiXofoUHvNyuKEkGEovcFAuMlS6al9394vPq9S4oKl
	 JytL87XIbSevwk8k2rfE+Mg6tKT0tLJLlPbbA4oOiRJ8f/RRZcQihD9CdXpO2sKAnaPrT
	 80ycK8nClLSY7QxPA1DzS64x5PpvacM5BDIPcpLcB3GtlNdWF7p5cDkxXoe6yDCCWFw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 62F961F00A04;
	Tue,  8 Dec 2026 20:39:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762368;
	bh=WmMCxy3Q9MXssdrmlR87utZ7YD0Okokxr+B2iP8Zb+A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CIgHpjBWF3RNr+ZW9u9gh24TObhyQsFvR79GT9vUWYbBmR2pl4ti+HxDt3xRhTSDd
	 6ZNKj1L3j170TqNMly/p8v6eVwIIVX/FepgeAHErtk+BJtXbWxVV0L8QwFRdf09l1t
	 362K+4g3j1xrBokazGFMqKfbwxmpOPqwqylOnUd/3tQHElrt9a/KmYIrIBIS2WlqcB
	 p/FfRRLjrcken87B+2asXaWs/O/DGNUI/QB0AWCexthv9mKBquiggufrTao+fKyYhv
	 ZYjrgNXv1Fti+V1MkIfful/238N7ChEubmndABnU0Rx4fmpkArVF/xcaDNrCdIkdRV
	 5GIT6Mc/LaWmQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E492E5159C;
	Tue,  8 Dec 2026 20:39:25 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 20:33:27 +0000
Subject: [PATCH RFC net-next 2/8] net: dsa: add a tagger for MediaTek DMA
 descriptor metadata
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
Message-Id: <20261208-mt7620-dsa-rfc-draft-20261208-v1-2-e0ae0c27901b@gmail.com>
References: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
In-Reply-To: <20261208-mt7620-dsa-rfc-draft-20261208-v1-0-e0ae0c27901b@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796762364; l=6281;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=WIZQXJ/LeKNcmmXohmLdweQGUpBuKypJFEyU+GSnLek=;
 b=g2eSXtvMOwmuVYaBMWTJkp2ukdwZkkbToVrX7kJOTQs50s69nEjU+QVetvMldTRzDE8RptIZI
 /8t9hiD6sSgAFCKmfb+npJGM8b/I4nk8bQPyY0FnSMhEg1gqBUb7s55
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

The per-port destinations are allocated when the tagger is connected
to a switch and released when it is disconnected. Each transmitted skb
holds a reference, because netpoll can keep an skb beyond the RCU
section it was tagged in.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 MAINTAINERS           |  1 +
 include/net/dsa.h     |  2 ++
 net/dsa/Kconfig       | 10 ++++++
 net/dsa/Makefile      |  1 +
 net/dsa/tag_mtk_oob.c | 96 +++++++++++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 110 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index be89e141c5c8..c25d19dd90b8 100644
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
index bdeb60af764b..b89b1a8dbc7c 100644
--- a/net/dsa/Kconfig
+++ b/net/dsa/Kconfig
@@ -185,6 +185,16 @@ config NET_DSA_TAG_QCA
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
+	  metadata with the DMA descriptors in both directions.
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


