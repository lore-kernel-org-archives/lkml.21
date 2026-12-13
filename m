Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797205495;
	b=d1Kl2xd1Y2zBa0x1PRbA79wd9igeJWh7aQFnKILBRz7pEK1+Eb1A1Y4gzIZFNkFB87Sf
	 xkFVpTugtIyqevC8gqI8QOkohvckeeV/ByLDSDGyKerIlx4+lz6zzKvZbDseO/j5EXYvV
	 oUXzQEMwBnCfGAjfWmdsbfmyRnnCyy4ODxe1jGibe3gvxc3KGhXPngeUBpR7/HWzNOv3N
	 CZRW0Ij0gswOncqDrvPP2tfF+KwWMdMW8mGMouR7mQR0OKNGQJ4Og4waAOMmn9+G4MvMp
	 5YVl84y5pG+UtTmPv70fgU673Bzlxozx5aDtCBuGcz1Ok0WwQ4u+HMFeQAkjisq9ELQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205495;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7qAY6E4I7p0mScnql4JwaIoXj032fxkJtItxiwFiJjU=;
	b=z5dcMdoKZTLYA1WyZvXjF2tIIta+hqNDswiitIXH+UPTf0SI4k5yFMoQtRjgN/jSLTc7
	 qBykxsGZdNiR5fddwSS+L75AedQu9Sm3VJronbVyBEFIxzpzfCRP1nAj7WJqM1tVwaRPB
	 +xeYm9b8vZIz3FjFv3KYXTkSMcBKhBlipCcvhYDsoA7UOLX7i7andpm/+qPLY5BmFIJ7r
	 hNc16nAaXrAi4qXdWzichJgME17XADFIAghbhj3wjQdp0sUgJbbpXyPz67ocgcaNbeK7A
	 gq0xkBMBrERbKkEdHx13WPAXPwoyicHMkAA2fYk0dexfnmtVJi35ciFVRC85ALvcyUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+gRisUN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7487B606A686;
	Sun, 13 Dec 2026 23:44:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+gRisUN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797205495;
	b=V9rh1II2ILYHdBTTust1s0jgMWVfhr97JKDsbekot+wQavg8IBk9mvffX1TRN01Iqmq5
	 D8cXzeoI45xO6LpptrMKIXqnSjS76wylgilamDgx55wx7D5HZwbwAO5b0JAYLPj4XCSXK
	 m3L8YOFqVAZ2MSF350DvmWOMnDcbLpyxfShXGnjXyH0JLQGnd0ST4AiHfYcEmjrbeeRnc
	 dQW0+LIFYN5YLXeiPBWjDl71ktLiUtQdD2gMIWZe/ONDCoN6Bd0UnKoOiVYOJ+OhCKzXc
	 c+XX5zjEXIW3rpSa1hZXwfqAx67UP9vFUwp2yrgRurk2dGugkk0PddYeIQHmisILeOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797205495;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7qAY6E4I7p0mScnql4JwaIoXj032fxkJtItxiwFiJjU=;
	b=S3r0Sjuhnjm0L6sIHGBxJyklfSrF7UcAwF1pOiEgPDxIVvCgt8vFS1C18g1AU8LEXn+f
	 yurBToQuxq52S91ZOJ76sbYKQ1PRKia/+HzKPgL5yXnngM/lHHYuEKk4ZoHmyMXdDxDEN
	 aWIKxldI+xtP+GUlw+6MgzNJMa7WwbJc/PgSbpus0NKVrINKNKbq8SuOKZ54wXvC88e0i
	 mifB3ao3WUx1eekuj0+p67JtnBIk0wYz2yJq0KeVSsQqyNJNyMYwDW7Ij43kw5l69b5AU
	 iYIUpVls4m+Wf9vuhUSgWmSB1EdTqYu6cBLndTJIsZo79KpGfTHK3m//qjnaN63WyXg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A2DAB1F00936;
	Sun, 13 Dec 2026 23:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205495;
	bh=7qAY6E4I7p0mScnql4JwaIoXj032fxkJtItxiwFiJjU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=i+gRisUNXb0T3kWOcpWYQbbzJ/xt7bv4c5APMCBZAIbfDoXxDjWq8j4EJ/cylAGFe
	 LxBL8MS4Mvm1XQ6HxHcwr16QOrpQlxc6RuuJmWTxH5iWnSyCpJ2icZGF2NEfn4Qa+Q
	 rSj25ShgF6INB84K8xhWT+ZBE9h/FI5fvJ96bi17LpBBjlKf/Te5ZkAeKmGjJcpxds
	 C1vhTOI5jsnYbqUMtZ69nMoRdEDPV+jpHZFkafNG9FrUEJQ5jaZH8eCEucSdmCIEGB
	 fITYUCp3a+Kqxot87XNnxYMbTgY8/rig4O0xjUCk9qsk2jWekGp4G3qwCnwnZ/7O/S
	 gkZ6WTsEvJX9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2EACE5378A;
	Sun, 13 Dec 2026 23:44:53 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 23:44:51 +0000
Subject: [PATCH RFC net-next v5 2/8] net: dsa: add a tagger for MediaTek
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
Message-Id: <20261213-mt7620-dsa-rfc-draft-20261208-v5-2-04f79bebed10@gmail.com>
References: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
In-Reply-To: <20261213-mt7620-dsa-rfc-draft-20261208-v5-0-04f79bebed10@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797205491; l=6890;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=pDtdPOhFsd+ph/f9eouBx8mPbigFyGX5eSb48JedrPQ=;
 b=meePYd7ubTnUHDXz5k7KEdVM2Oe0rRbvpUkKMcbanBieP23PJN+9YlvD4e7TmVP2zj4RRDfGN
 lRu7VRuMXsHBYXc8SmCnE9S2GHNj87moa4BbSK6FWNeQHHarfL09fzo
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

On TX, record the fixed conduit alongside the port index and unshare
the skb header before replacing its destination. On RX, the DSA core
resolves the port on switch 0.

The per-port destinations are allocated when the tagger is connected
to a switch and released when it is disconnected. Each transmitted skb
holds a reference, because netpoll can keep an skb beyond the RCU
section it was tagged in.

OpenAI Codex (GPT-6) assisted with the implementation, tests and
changelog in response to Sashiko review.

Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 MAINTAINERS           |   1 +
 include/net/dsa.h     |   2 +
 net/dsa/Kconfig       |  11 ++++++
 net/dsa/Makefile      |   1 +
 net/dsa/tag_mtk_oob.c | 105 ++++++++++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 120 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 1ac12680208d..29df6178c644 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17246,6 +17246,7 @@ F:	drivers/net/dsa/mt7530-mdio.c
 F:	drivers/net/dsa/mt7530-mmio.c
 F:	drivers/net/dsa/mt7530.*
 F:	net/dsa/tag_mtk.c
+F:	net/dsa/tag_mtk_oob.c
 
 MEDIATEK T7XX 5G WWAN MODEM DRIVER
 M:	Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
diff --git a/include/net/dsa.h b/include/net/dsa.h
index a81fe7ae4d18..f24dd2eed2d1 100644
--- a/include/net/dsa.h
+++ b/include/net/dsa.h
@@ -64,6 +64,7 @@ struct tc_action;
 #define DSA_TAG_PROTO_KS8995_VALUE		36
 #define DSA_TAG_PROTO_LAN9645X_VALUE		37
 #define DSA_TAG_PROTO_RZT2H_ETHSW_VALUE		38
+#define DSA_TAG_PROTO_MTK_OOB_VALUE		39
 
 enum dsa_tag_protocol {
 	DSA_TAG_PROTO_NONE		= DSA_TAG_PROTO_NONE_VALUE,
@@ -105,6 +106,7 @@ enum dsa_tag_protocol {
 	DSA_TAG_PROTO_KS8995		= DSA_TAG_PROTO_KS8995_VALUE,
 	DSA_TAG_PROTO_LAN9645X		= DSA_TAG_PROTO_LAN9645X_VALUE,
 	DSA_TAG_PROTO_RZT2H_ETHSW	= DSA_TAG_PROTO_RZT2H_ETHSW_VALUE,
+	DSA_TAG_PROTO_MTK_OOB		= DSA_TAG_PROTO_MTK_OOB_VALUE,
 };
 
 struct dsa_switch;
diff --git a/net/dsa/Kconfig b/net/dsa/Kconfig
index 3c18314aee95..41a87ceb876c 100644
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
index 000000000000..8e18c3e840a4
--- /dev/null
+++ b/net/dsa/tag_mtk_oob.c
@@ -0,0 +1,105 @@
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
+	skb = skb_share_check(skb, GFP_ATOMIC);
+	if (!skb)
+		return NULL;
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
+	struct dsa_port *dp;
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
+	dsa_switch_for_each_user_port(dp, ds)
+		data->meta[dp->index]->u.port_info.lower_dev =
+			dsa_port_to_conduit(dp);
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


