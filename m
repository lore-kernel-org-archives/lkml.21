Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.38.221.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080640;
	b=Xqy3rLNKhODBEZ+RnzvDQDy626LS+ktCTW7QbhvRgSQXLpE1MKI8+diwXb+AqstEa4kJ
	 1P7DCrp5f38SmrJ9A4p9vpY3JZVEevKqE0eHym0/Oo7B1IAop1ytKULkNTeWGkciMj1Jw
	 e8zbl3ozv6uT4a1ejBJWd52KRl2qlGi8Z8W1nTZu1hIp6I7+j0V9NjYozWATh01EEB5Xd
	 JARa42rPCzgIxd6f5o9FxodIpn2LMIMRpmxt2gX+Sn0nE9UoqCErF2iB62llTBSeCbuCX
	 vhch/q4i3Mb9YYKVOz1zmOIStqHW+/6c4QwiC7WBK4XSVWvz431Vwfy93UD2zx5z/Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080640;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=u9IZE1HfdIXBqXpXQZet+2TR0xQlZBUS6GQs6WTknBc=;
	b=Edw42ojsQc9ioSE58ehFnHJGyUNbkDOCxegyAopqpxcbxkQCHj9WfRu9gWZEWy6ZGVin
	 G08byknkxud427GpHPrexY/0CwkqBeRp3zlLrYtllfNoVKwSxBTVGDJcUqCdtfvO0DK5D
	 oyP5CqVWOjNkb5esikVO93tB52HCIiCRYi3gB9uZwhSDfgrwyjnWllSGL+S/dihCgowox
	 6pqW+BnJ6mV1jxNNY7NDePH3ysyxJIrKlDF/dBOA24txIfAfR1BvBaMLcJvCM9nw2RfOI
	 RBhJIU/qR0G9woSkCe9Da5TsthxJSdhlouNO0IJkT8tX1kk0KFQ8CYh+l0n6r+3nWzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=loljews.com;
	spf=pass smtp.mailfrom=loljews.com;
	dkim=pass header.d=loljews.com header.i=@loljews.com header.a=rsa-sha256 header.s=mail header.b=h3K+D4Gv;
	arc=none smtp.remote-ip=54.38.221.178
Received: from mnc015mcc432.ss7-reroute.local (unknown [54.38.221.178])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCACC606A31A;
	Mon, 30 Nov 2026 23:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCACC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=loljews.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loljews.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=loljews.com header.i=@loljews.com header.a=rsa-sha256 header.s=mail header.b=h3K+D4Gv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=loljews.com; s=mail;
	t=1796080628; bh=u9IZE1HfdIXBqXpXQZet+2TR0xQlZBUS6GQs6WTknBc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h3K+D4GvwoCyavAg/iUVzOsJQiOvkSX/wdiY+duC2mhMaoDec2toXS4kIlIfgBGxq
	 s8Vzcz0qhLk4/9dhzsUEH7+jbaN2f/Lspjo2oiJ6G+bMAwhtjqainbKx5MOIzRrZXB
	 roF1fHMIv559BACSmeSED6tZzg92XXwZUA7Pu6namBqCESeZQfPcCqI8h4EuDFOfp1
	 C0UUigGch0Vhlis07HbTn41vJ3HmXmWN8iTAfm1JuUFPLkenujNW9HiGjcmrxnVyvc
	 R0fgqSNrk/OSyUaU3ltrlOLrzsC1vyiGWWMxNRY56OfF6OW1LhzRj500FaWbcnOqNU
	 rkrcblt7sPyUw==
Received: from loljews.com (localhost [127.0.0.1])
	by postfix (Postfix) with ESMTP id 1D41D27A35BF;
	Tue, 01 Dec 2026 01:17:08 +0200 (EET)
From: Sandeep Haemoon <sandeeph@loljews.com>
To: netdev@vger.kernel.org
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, David S. Miller <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Russell King <linux@armlinux.org.uk>, Daniel Golle <daniel@makrotopia.org>, Mason Chang <mason-cw.chang@mediatek.com>, Frank Wunderlich <frank-w@public-files.de>, linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v9 1/2] net: ethernet: mtk_eth_soc: skip page_pool
Date: Tue, 01 Dec 2026 01:16:10 +0200
Message-Id: <patch-86959d0a53ae13189569eea9d79eed88@loljews.com>
In-Reply-To: <patch-957a473dc4caca415acb95d2d6cfa1ab@loljews.com>
References: <patch-957a473dc4caca415acb95d2d6cfa1ab@loljews.com>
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
index 21abeccfe0..cb05a8e43e 100644
--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2818,7 +2818,13 @@ static int mtk_rx_alloc(struct mtk_eth *eth, int ring_no, int rx_flag)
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

