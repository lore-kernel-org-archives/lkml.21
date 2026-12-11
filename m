Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797025026;
	b=f9aL5L40QFv9EerbPXtCgVz5UQs6JJU6kuWjc/S9bpJxK2Qg4AqE7076uxCCxgqCrkrx
	 1Oox7X+yUvWGlHM37xEhHdF9ocL7eJGUqHatJmoVyPwXcetGX2tUo1j2XCPueaBPgxLc9
	 TrwTaQIZ2Szdi4+8yUFy1FNnf74KsxJSCQMnm7yIvS2mo8oFCD9Q8T2zKTkNdQot6Q7nl
	 gSyPQj0TgAiW79QknUZMAFy6HRkG0qaA6UHgpAexB7D0IXUZMil7I3N/RNQjei5k6pLfC
	 iXbDlMNezrGLiFLitXt7CuT5bYAJwe1cZ6IPAJrp6P1yRNNJatiCyl+m+jBLwt0ozeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025026;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o48LWsaOR5MpCORhaHl9c3T40fSXrJ8zyoqg/hnRd3E=;
	b=Lk3TVWNDgJ04T//d9RrP8KuGgFeEstJQKWTzjcq9UhfGYekamvGZNnO24JcsxFdSJ8NW
	 yfyyGNaVzuV2DeeI5VZS9mrM3ZWlbz115/sLtDjEkGGWNt7iZag5kmMxU0kJoJW3oPo3/
	 /TTqR5fG4m2XQ3kCVpoVrhiX7HApJPcf7QKze6KYsz46zpSuhjjRecdgeQNeu695ef62I
	 AYGGRFc/fplVfdlQFGj6pbge5eQadGkJqLtefaeC53yeefTzu71TGJyLvm7QJ74nxRiab
	 FBCg/Vu1HnQGIqrZhOet3cXycFbTCQwnQKuiinKr01ChKZjWkoEh9j5fZjDrOGEOSug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2fc9QvB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A52606A69E;
	Fri, 11 Dec 2026 21:37:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W2fc9QvB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797025026;
	b=EDcESOspZ6E7loNWAu+SeT49uvSPDggNH41wdff6wN4uO2sh4R17oVGQyFEM41W770GX
	 fExG2a0mhbV2nI9g0BRg6Xew3pEXQZf1Fu0/iFiSMgUiY4Jo8/IXmCD8o0K7AQIjj/3I7
	 57wCsCVlUFLqgsFoVaRG5A5M/AevcuV9eVIx8JalpOCKmAZDANamxZNoeNTt0lxOkfgh+
	 NVziJQpBpmK1Wx0tPhzHuYBXw1tIvEq2GZN5ApQ9N0AGon0rMBAxY7ykkRblrDfjz8cfP
	 NFiDS6/d3mQYMVdphK1O8fna6G8PQt4vOqUFvgU0DDjTFQajaJP7pnF92SuYLLNJL3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797025026;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=o48LWsaOR5MpCORhaHl9c3T40fSXrJ8zyoqg/hnRd3E=;
	b=ojh3hI3PzPputqZOjpbamvyUsuyBAFu8LSBjU5P1r62YXnctUoZugn1feVIWyJqaHAIp
	 V55vaIGwHWPBIO5IQm+yoTYplZ6fUaOaOK5DewDnUSRMCyiLWZ69p4vPDy7GOOYQKYvFk
	 gRQ/+Mk52vYepuCaOLUu0MmemcRfIvIRPVtDRChNYbmRAfDaLXH2cSe8mrPHf9J0qEd4H
	 +qm5lI3jdjrIFIzY3ZUIhAp6oA0xJ3r1D4RIS3ZYwJVpa6+gVsg3QUQ2n2FyPJ7Mn2VPp
	 flEn7yqbsoZ3MOZqsR+g4ol3J5ASi3vopNpBD6NftVTQnIHT4lUG04eV+UVxfTV5QrA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CEB421F01564;
	Fri, 11 Dec 2026 21:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797025026;
	bh=o48LWsaOR5MpCORhaHl9c3T40fSXrJ8zyoqg/hnRd3E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=W2fc9QvB8ASCEdqzQ5zYiOoJ4M+/jG7xdctlp4ITkxJeaZDeb+IDd1TnEtimyW1+r
	 UlwJUnD4UTZhqra4e+unGMFWTTgrbQGSdiwYvD/A02NYgqvggENptmz0retfALPLKg
	 w+HruOS8h5aRzBH5HlGuL9QLRwcnMCwZc16YU1MCCC6wBro+DnR8pE5Ny/beGoLiDg
	 TJMovlvweBY1/vqC7bTIHy8IDonSLSByIRXiDgkUa4CFB6IY5LNKjT8mxaoIGBPkz9
	 w/luojenKV2PVaM/OKLp2jEdLTmJL4prxIfuOe+cdiqmPdvZnNYxzHUkLnA0wG5Zv3
	 g2tq0cnofa8RQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5935152AC7;
	Fri, 11 Dec 2026 21:37:03 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 21:37:02 +0000
Subject: [PATCH RFC net-next v3 2/8] net: dsa: add a tagger for MediaTek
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
Message-Id: <20261211-mt7620-dsa-rfc-draft-20261208-v3-2-f01d00695875@gmail.com>
References: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
In-Reply-To: <20261211-mt7620-dsa-rfc-draft-20261208-v3-0-f01d00695875@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797025021; l=6618;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=HBjYvVUtWvkXOlvjW5bTma5iDFzzIqX44TzEam01SO0=;
 b=s/kHh6YtfNdL55+6wzDkE0W5wVxBbRiWVKxTNqRrSuDYEvB7aVs3s4UpxdxNeAzVpOhDryUeU
 2wa4YueG2c2Dpa1o3kXRZlDnkprqa7tLJNVNOz+jzCOgxbLmZJCvyPg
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


