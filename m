Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121088;
	b=mhCuVrGOWvSLqAsrct6yiulkt/FmaouhbEUawgyF8jppg8jt7Iyzu5HcuTcnO/u8icXr
	 GLx2tN/7NyUT2t4tTDveH8tKU7lL2N0r+twpwE9qTuB7zt8CorNuNWJPJ3rUKiCiIO4wM
	 8v91dp7ZCMCLwzy5tz1xvQ5RKXW4AyrvAcVYmCHYka2sWMHJm7CNkJV+A3MVNwV17h44y
	 egOOlXI8AMITDeUMOw6lYQGqWnIZd4xF6XnMXc2wHJ7/0OefpYIigRTkrOpR0Hj3XFMmK
	 wm3puiS1xSvmC+Pq6XjsxcrSTJD7iH7PhAcBoZKLvv3aMQAY6karQgcg9bQ+oLF7hIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121088;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K08R8N+4Ws6JWG3oqGSge3VZvHh2v4Y06yLu7UbRAmA=;
	b=UKqpWX62mYBVM7vk8xnG67w2cHryKL8/yesVYWUuTJhqBkikLWY5sqmKsDh6N0S6O3V+
	 Wodea9q1ed3I03SUTu2ye1Dyhgx4GvaVcvAwIv3jcdjNP4wlxzFyZJhwn/EzEqlblhfPW
	 YhnN/6JXg+HRlh+ymNzj2b6FYNagVZoMYJdPTcVIO5raM09LtGvWImY+trYDX2pPL/jgw
	 Ivn66G6ZfiEjnApdd/DjABy66HKxXYZPQSrSveEBJW62/f0Z46mzBm8J3EdGmzHh0z+Bd
	 3stXGdbU9raW61tn8hQn+LBN2r8yzuLszEMey+d1KCUxpJKUW2tAVZx1+xLJKHUWHVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h8r//k80";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D02606A31D;
	Sun, 13 Dec 2026 00:18:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h8r//k80
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797121088;
	b=EYNudigAvBnODYnWgm36LnFkZOBup3pPbVA0d0L4YxgiIa2HlAKW3SuuaimIg9Dju6L6
	 44R17NyBGOiyry6JUD0teqKSKjKneDdd7xqMCgiP256SjAddMdOVd51coh3xw9UOOzSXn
	 9j596ibhrM9xF7OcQyxlkqapm8dLi6gJlmh67V86Qbwu0v9iehLdyNnvm1dIQ7zTJ6v43
	 C4eIMUcY3q07LNw0A02MxZ/j3IAQtv4GzG5wXYQiof47NOCCr9+IEp4UjdBHpgH+jhe8b
	 15Y0Qeakx/cUHH8eG/9oQ6SlZHrfgv+AF8JY4Wst0bZN9BU52hqaIbsoDFSjaZR4S7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797121088;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K08R8N+4Ws6JWG3oqGSge3VZvHh2v4Y06yLu7UbRAmA=;
	b=CMbX1NbGLgbWj1WXmlRyAVr7DHIu7Kova/GRKwhuWhc4lJz2ksD1MUuLF9ZtfcF9pivC
	 zDK2dKQ1mnBCa6HUlinTBahUg8OEt+glD9dmBf//zKTm85j+V+17i/3pZ/uHOCq7xjKBw
	 AyfU1xRLlHnav8Es1a4ymdk+lQ2AKxRElmuu+0+qD1oq+aeomseVFDUJwTd7PZ1nDPjji
	 Al/SZP36VSeowr7Tpsk3Z8+dCNji+tMOVJk5QKF9mnFKv1yqG9gci+cQOkgacne22vpbB
	 2YqMnWQ8/wcOYc25m8uzhOHQeschmMrKJ2GhMr4iOfmlNZ+eFlF6s8DJhXahHK2uF0A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6144D1F01563;
	Sun, 13 Dec 2026 00:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797121088;
	bh=K08R8N+4Ws6JWG3oqGSge3VZvHh2v4Y06yLu7UbRAmA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=h8r//k80P9DH0lXkHHsGmGTyF4s5JxAqbd6foSqvweF3QIrKIREEwf3+Vgt9YxKt2
	 ub08Hw5/T/S0VWKG2T6YDzisR9xNgnqeZzSyaxckJVccA/NZem9zU18OjCmOFBUUKS
	 hiQp5cnLXH1g03T25vuICOkTgjaaXczMWSv7c6HZrXwm3e9iWeX1yLmEebUjEZgZ2j
	 q43FZF1PrW5PHxT1/ld71VC4eRvxFPnOm0SlB4+gl/eL6k0ktP6kBtJV0cFrYDJAhn
	 4jmGJWkr+AciwpnsKWiU4hKGngSrCZ0U4uyArbPm7VGxeoztmknUywVdqa5A25Wcll
	 v9x0N8GR+bmaQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD80653143;
	Sun, 13 Dec 2026 00:18:06 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 00:17:57 +0000
Subject: [PATCH RFC net-next v5 1/6] net: ethernet: mtk_eth_soc: honour the
 RX checksum feature flag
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
Message-Id: <20261213-mt7620-ethernet-rfc-20261208-v5-1-a301d5ab45d2@gmail.com>
References: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
In-Reply-To: <20261213-mt7620-ethernet-rfc-20261208-v5-0-a301d5ab45d2@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Russell King <linux@armlinux.org.uk>, Sean Wang <sean.wang@mediatek.com>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, 
 Nelson Chang <nelson.chang@mediatek.com>, Ho Jie Feng <hjf3108@gmail.com>, 
 Alex Guo <alexguo1023@gmail.com>, Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797121085; l=3284;
 i=dormancygrace@gmail.com; s=netdev; h=from:subject:message-id;
 bh=Cyv5cxsP3V0tSs9JrMh4voXtbcH+IUIvYPjPgmxaxFw=;
 b=isXX7Mk53aGp4zUEcrCAZh8cYBJiGOomMKywgh7DFehxWDlVP+tTHeXB4sHpBjvQtMgr+q2S9
 nEbgsrlmhzrApO81gePJiaJZwM1AYoqmsDT/jRrNbMjDaoxotgl0CZ3
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=A9dcnfxBrYDlj5dPQTucdRt6lwNSvfpq1s18faLUrSk=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/netdev with
 auth_id=1799
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

mtk_poll_rx() marks a frame CHECKSUM_UNNECESSARY whenever the receive
descriptor reports a valid L4 checksum, including after the user has
cleared NETIF_F_RXCSUM. NETIF_F_RXCSUM is part of hw_features on every
supported SoC, so it can be toggled, but turning it off has no effect.

Only trust the descriptor bit while the feature is enabled. HW LRO
relies on the transport checksum result for aggregated frames. Keep
both features enabled while a flow is programmed. Otherwise clear LRO
when RX checksumming is disabled and only accept new rules when LRO
is active. Deleting a rule remains possible.

The checksum issue was found by code inspection with OpenAI Codex.
Sashiko pointed out the LRO dependency. A host test exercised the
extracted feature and rule callbacks with and without active rules.
On a ZBT WE826-T2 (MT7620A) with the rest of the series and DSA, I
toggled RX checksumming with ethtool. In each mode a UDP socket
received three valid IPv4 datagrams and none of three with a bad
checksum.

In a separate instrumented build on the same board I sampled eight
descriptors with the L4-valid bit set per mode before GRO. All eight
frames had CHECKSUM_UNNECESSARY with RX checksumming on and none
had it with RX checksumming off. No pre-fix packet loss was
reproduced. No HW LRO or kernel selftest was run.

Fixes: ee40681037c0 ("net: ethernet: mediatek: add HW LRO functions of PDMA RX rings")
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index ba0ba0e89309..37c68311a7f4 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2387,7 +2387,8 @@ static int mtk_poll_rx(struct napi_struct *napi, int budget,
 			rxdcsum = &trxd.rxd4;
 		}
 
-		if (*rxdcsum & eth->soc->rx.dma_l4_valid)
+		if ((READ_ONCE(netdev->features) & NETIF_F_RXCSUM) &&
+		    (*rxdcsum & eth->soc->rx.dma_l4_valid))
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
 		else
 			skb_checksum_none_assert(skb);
@@ -3227,16 +3228,14 @@ static int mtk_hwlro_get_fdir_all(struct net_device *dev,
 static netdev_features_t mtk_fix_features(struct net_device *dev,
 					  netdev_features_t features)
 {
-	if (!(features & NETIF_F_LRO)) {
-		struct mtk_mac *mac = netdev_priv(dev);
-		int ip_cnt = mtk_hwlro_get_ip_cnt(mac);
+	struct mtk_mac *mac = netdev_priv(dev);
 
-		if (ip_cnt) {
-			netdev_info(dev, "RX flow is programmed, LRO should keep on\n");
+	/* Aggregated frames rely on the hardware checksum result. */
+	if (mac->hwlro_ip_cnt)
+		return features | NETIF_F_LRO | NETIF_F_RXCSUM;
 
-			features |= NETIF_F_LRO;
-		}
-	}
+	if (!(features & NETIF_F_RXCSUM))
+		features &= ~NETIF_F_LRO;
 
 	return features;
 }
@@ -4750,7 +4749,7 @@ static int mtk_set_rxnfc(struct net_device *dev, struct ethtool_rxnfc *cmd)
 
 	switch (cmd->cmd) {
 	case ETHTOOL_SRXCLSRLINS:
-		if (dev->hw_features & NETIF_F_LRO)
+		if (dev->features & NETIF_F_LRO)
 			ret = mtk_hwlro_add_ipaddr(dev, cmd);
 		break;
 	case ETHTOOL_SRXCLSRLDEL:

-- 
2.53.0


