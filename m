Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.38.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797562360;
	b=nT9N+OtCC3Ugy4Yk/Le1yAyPgdCFT3icSdkscVzxmB/JCSR+aVAazn+HDA74yASknriP
	 FZzJ3Od/0GJ26Np/CVDvGJJK+B8no/Loq+ApnZuj53KFCCgFLFg2u5Zk4xN0Z8AXjYMqH
	 WS+qEgfOYH2QSOEEgvsQWItGyo5IgUdr0xVZoQ9IACZ1qzbZduo+XMhwmLAKQGcbnVeOY
	 7tQXIKUwtIyHw2EH0+OcF8ROgfHqqmg6M1JBGl6bSIniFjfnoMO3Cg+D9Fz/R5kSXxZR8
	 cf5NUn4NjJrhm4SA7VjaMfWj4Ll61295RuUoSVh4DoHmfayTAG6Ouaq19Qe3HUK3YZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797562360;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OJchDeTjKsy1KF9+3pOeplIYVZaoJn+HKAoQwYzGieI=;
	b=cR2wn3U9eVAwTOCQIa317RfNh3JM5UkU2RdyEEAVz89QDSFbn0I1xD9TrksE3i0pSyrM
	 2awlnHquuDG06ZIcnGxMiYnLxFzCLXfe20huScqSjQGnAoiEajJEwnpPJ4HBtn39Jathz
	 iGRvz6LFQmv0j3G7YEVXOe9tdfWBdQIjfe3zVst3F7r10WBLo58ghmCR8kc23pvHgrXbB
	 xPFHvKqcmcvoG+bjbIBDFMLQeHLyhHuHGrpGBpeyCvbVF5n1MZJM4iiXNDF7NMYxRPwSs
	 c0i/RPl+KO1VJkauZtwWrH7RGTp11VpCIN6yh2CSuxjwQmbtrpQg8IpviVK8xwlih+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=loljews.com;
	spf=pass smtp.mailfrom=loljews.com;
	dkim=pass header.d=loljews.com header.i=@loljews.com header.a=rsa-sha256 header.s=mail header.b=m8QFQq0a;
	arc=none smtp.remote-ip=54.38.221.178
Received: from mnc015mcc432.ss7-reroute.local (hss.epc.mnc015.mcc432.3gppnetwork.pp.ua [54.38.221.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE25606A32C;
	Fri, 18 Dec 2026 02:52:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE25606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=loljews.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loljews.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=loljews.com header.i=@loljews.com header.a=rsa-sha256 header.s=mail header.b=m8QFQq0a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=loljews.com; s=mail;
	t=1797562348; bh=OJchDeTjKsy1KF9+3pOeplIYVZaoJn+HKAoQwYzGieI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m8QFQq0aIQsgkKeYpIm9DmmooRjVTvTOAehWNDziTwGm39BMJxJR+0JttPOqu/tqV
	 nWqNxUpB301Vi9AQWy/BTICAFjmRIHndcj32F9E2mInbqjDhX1yviO5h95Vst0mKJ+
	 T2t97W0f1syJQ1JOCsEpgpBtauoGhg0J5FXYu8CkO5FRhJ9A1G6hv06YxwE7cXMUkl
	 UvdLQe+42Q2qcrfhwHo9XuYUWKYWbAJIr9tDoeyNbGUMOWRYnvgqXX/Qh9DBzs5OkK
	 Si0AVlDKIvzAjaLhV7P874r2JuLRBbkVrkSJWASeqgsV0JXddX0BZ1SMWZ8SblVnhG
	 1W6cu9Xg9ya1A==
Received: from loljews.com (localhost [127.0.0.1])
	by postfix (Postfix) with ESMTP id D67B327A6C38;
	Fri, 18 Dec 2026 04:52:28 +0200 (EET)
From: Sandeep Haemoon <sandeeph@loljews.com>
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Russell King <linux@armlinux.org.uk>, Daniel Golle <daniel@makrotopia.org>, Mason Chang <mason-cw.chang@mediatek.com>, Frank Wunderlich <frank-w@public-files.de>, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v10 1/2] net: ethernet: mtk_eth_soc: skip page_pool
Date: Fri, 18 Dec 2026 04:52:24 +0200
Message-Id: <patch-9b7210778ac5499368ba933c257d0f9d@loljews.com>
In-Reply-To: <patch-c389a2c7359fa031d97b153db89af4c8@loljews.com>
References: <patch-c389a2c7359fa031d97b153db89af4c8@loljews.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

The page_pool is created with order-0 pages and MTK_PP_MAX_BUF_SIZE as
the maximum DMA length, so it can only back a ring whose descriptor
length fits in that.

Gate the pool on ring->buf_size <= MTK_PP_MAX_BUF_SIZE and let larger
rings use the netdev_alloc_frag()/mtk_max_lro_buf_alloc() path that already
exists.  ring->frag_size cannot serve as the limit: it follows the
netdev_alloc_frag() layout, whose headroom and skb_shared_info footprint
differ from the pool's, so a ring can have frag_size <= PAGE_SIZE while
its descriptor length is already larger than the pool can map.

With the current MTU limits every ring fits and the gate always passes;
it becomes active with the 9K jumbo support that follows, when the
shared rings grow past the limit.

Link: https://github.com/mediatek/mtk-openwrt-feeds
Signed-off-by: Sandeep Haemoon <sandeeph@loljews.com>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_eth_soc.c b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
index 2acadebb036e..878e08742028 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2843,7 +2843,13 @@ static int mtk_rx_alloc(struct mtk_eth *eth, int ring_no, int rx_flag)
 	if (!ring->data)
 		return -ENOMEM;
 
-	if (mtk_page_pool_enabled(eth)) {
+	/* A page_pool hands out order-0 pages and is created with
+	 * MTK_PP_MAX_BUF_SIZE, so it can only back a ring whose descriptor
+	 * length fits.  Larger rings use the netdev_alloc_frag()/
+	 * mtk_max_lro_buf_alloc() path below instead.
+	 */
+	if (mtk_page_pool_enabled(eth) &&
+	    ring->buf_size <= MTK_PP_MAX_BUF_SIZE) {
 		struct page_pool *pp;
 
 		pp = mtk_create_page_pool(eth, &ring->xdp_q, ring_no,
-- 
2.53.0

