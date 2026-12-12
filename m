Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797111505;
	b=ZURZi25uQJp40RtISlOquujL1kNN56EXXCseln9ktGHz0xoedoBdI49kL+Na3LtKf/aB
	 8AbuKnc57wbK7LhPeOVAHN5rpO30/u6WMiKJmNZPYy7W70egESMxmNoz0/yB1zfTANbN4
	 otFLeR0B6fuHXG8IQeIoZMyNuUvWtT9spMP6JM55Rv6M3hwmLYRnPCWlVVpPdXnO48ho/
	 ELJ6iP2rt2qb9Na85b3A/AtvkyVH5VkqSOumMWnha8miiBKtWsKKtJGtVGrL1s7iYaCRe
	 Eu3JLuB55U+97ifjKFjQ6jmjxGVnHFvr5FemFekB8jkaMiscCmQgUCtB+NGruT8iPvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111505;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ndjxfNydM2Cr3l7sk7aqp6jccKV/USHK34Q1GhJJdcw=;
	b=TgIKD0I8O9PRIlcTUur6mPqUvkgBsXJ1+Ika+55YEdzOnrBmcYoDW8oZSdWzLLJPNBUQ
	 hm5RcvOdRyH7EdkflXrrEZBGWdwfthyTVQSCVf4ymXXiMBtwUMUepjC5zgj6RJY/aSu2Q
	 WSUVkhwFwf+AE4tK4q+fricgEpmMRKaoXDNt5yVGM5D0TFSijhe/ADzJK6Y3jgxJ85IzJ
	 iPC/dMCYmgkZ59/+Ivwmp8MydY8aGMnQb7flj6uVPu0GJiJPYnbo1/IHc+UM2T1qXe1k7
	 YgleYtr3hZlO/3lQ5gyEg4VJq2tOU9giDBQSBKnsHDO8DxyLYo9tcTxALJptc74uVgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXiuKRMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB3A606A335;
	Sat, 12 Dec 2026 21:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mXiuKRMs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797111505;
	b=CDqCBlNIuYM6n6rru3zOWtl/8i62i+VuTlcRJBx3BcifX3ecupWM3I/95F666QQ6lo2N
	 uemC+/8djcv0lWS7+Z/cP8J1Vsuu4SMiH7G6S9JoGcg4i2cwjWPKJrtHGD7wyAQBiRaVU
	 2hkx9WRQy4gPuq84jzlJFwwOPh8ZCJ3DH471Qvz0WlQ3waRq8nweVbhKWFTbCEUAFrOOv
	 sJVf5U/bryvyziMd6Faob/1eER+mX/d08cb6Bq9WZNdu5RkP8Dra3a0M+KIN9enHOsHtx
	 RGeUZCjaA9kVN36jti3twY3BsLGCVsVKQV+iavJwZTg/nd1ODicTc9fdSAskmNqxB4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797111505;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ndjxfNydM2Cr3l7sk7aqp6jccKV/USHK34Q1GhJJdcw=;
	b=NOYBlINAnzWVw+8+M8xyIdi/glnqByer61IP7g3QvkX2A2AspKTKDRCL2IkbafGuj/Hl
	 Vtm9kZUtgAchU5sv4KBXYYI+xFGwQPEykPxBZEkVfB9PQA6owV/wZls1Xt8zXyJjHrnA7
	 3KRsSNUU6+W7/qtW3EUUFt6r60ftd2DNOnihf1yQOSv9vyJW5wgT9l/mvBDoubtgJ7sBq
	 +/eVfGtJpQ5wR8/7nK4RGAMjwEclJFAkdw5KE+T3/IDc1PHoVTNzVOgrGGa0xUYUVg0/I
	 k3Uonyvkj7KAGKBJZZ2WRd3ZVmQgenMw8wQKc4sPC2yJYu5g3TLv6+MCRstBYTUlodQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C3A261F01564;
	Sat, 12 Dec 2026 21:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797111505;
	bh=ndjxfNydM2Cr3l7sk7aqp6jccKV/USHK34Q1GhJJdcw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mXiuKRMsH1RSD2wQ85U5e0FN4P577QwfbOYFCaI5JPk5wQ5CaN6PRG+ExdFLf8lsM
	 hQnOGOI4CeQS58RszUslQ3KFUfWFUnwgSiad1m25Jfp1m2aguWoj2+pJKOuIEcEhR3
	 cVUAS3oB03dMLlQaGpfYbZERYsw78ZhNaMBeaO6xO7/gw1qnJa9vqjdDQPL8+H7zqC
	 wBWns2oMOfo1DNwED0WfgsJgp5CNjnokr5YO6IE8cDI5J3D2o6FTONjceRzGxM7+9h
	 pRo9+aTMj5jsivrfBeogtFQW812RSB8KuKTTktCdmT6ViY+2N2CSkZD0kMiclt5F51
	 yVHYZ48KwJnSw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 50EAA530CA;
	Sat, 12 Dec 2026 21:38:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 21:38:19 +0000
Subject: [PATCH RFC net-next v4 2/8] net: dsa: add a tagger for MediaTek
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
Message-Id: <20261212-mt7620-dsa-rfc-draft-20261208-v4-2-a2e0513944e9@gmail.com>
References: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
In-Reply-To: <20261212-mt7620-dsa-rfc-draft-20261208-v4-0-a2e0513944e9@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797111502; l=6632;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=09iibcC+qo1BeRzGfPvVAcIlEZhIqueRLyIkmmsJYks=;
 b=i2eIXUWNE5kvYF24pnLOn8OAMyZjV+qvks1fKHAS2E80+uVTLwiMRqeRI9V/+6G7g0FJ4kSxM
 ECcge4VxPQyD47YCmAlyQ1bdRWR5RwonKUaFztuwLx8NESs2fG1GWQT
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


