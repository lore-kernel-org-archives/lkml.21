Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628492;
	b=32wdJxA7VUbYjh3MeqQQyn4Rx0PHw5ctb+bVCT1wwNoYklnpHEFX1dlvkFgWkY8pb/92
	 BM0asWDUV+clYLWINprfxEP6dYhj26ELWUdVIHJsnQf7SXa/eXVUDFgelI9b+a0QN949e
	 zc51wcQHtYQUUR23LlH9pA9Z4tln5epD5njNXcKC7TQMOPHyxKdzzpKq6gWZt6pT+aEYP
	 9eCfYICDmvltLyln/r41BG0bodlA6QLGBJqidSjxwXtql51Suv5SXFJptlaMI0Zc50OPf
	 r011wJvzvLdSovZX3bo09muptP2FpyIkMXT5sLbErj3fyb23ax1svcGxj7EXco7s4Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dddj6CFiPLkTRQvz+rL5PPgWrjk7Z6G4Dd59cytJi+Q=;
	b=p7ijtk2WpJvcxeVHXquenm4ELZKRMqkBNU8spDHGKyhNMU9OGi/mf5de2u2lY/NnqO4a
	 xBNvINdUthwDPjM6vo4jkCqDzjPUh77zCJvmBXdzWVjjxNoYrXGrB4Sv+jsUmnHwuWqp3
	 gvq4ISQ2IGvor/lrFWOjsJyEYd8rTHEFgGWwb7M1HyU5bZ7FCRST+2KgY5qKqun4AlHV6
	 2mPDAk32QvaSSLfsE40CIHlV8G75/J4eeyyAjStuaMfsJ6YGoYpcA5bTXqyPfkJ3iWShk
	 0lUTplptzgrtQvM3imxN7A4HL+O5oXEjaVaEYDzFf85GJ/SR4m4mLZGAiAcCga5nehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Yn3popoT;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7772860A260D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:28:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7772860A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Yn3popoT
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5545be03b2so188196066b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:28:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628491; x=1797233291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dddj6CFiPLkTRQvz+rL5PPgWrjk7Z6G4Dd59cytJi+Q=;
        b=Yn3popoTSgIWRSne7kZlk66kVp85mAPckKZr7UZtmOjYRT0Tb+Oyy3INIsmDand/4O
         9YxQO3/4JHphdF3/3SqcNQwgH3roMo5kzH5lwlPsg6zxrWfNQT3QAdXO7uWG/U9nCnZK
         3vm3qkZsgYuxAvwsUMUamiu5+zbFnIhBafdr1HYeJGVZJIoZIokx17IsuEF7QC6exC7J
         YSfX6hOfAv/B2mh+8BqHfeonUYpFd08YbJ2HASOngLif30B5SOSAt6ftGRx3bO8sJe56
         YaT95CETDp+fztNGxzwLZwo8P/TM5Pvr89KprHLI7214pTp4n46W3EbSlryUcSdUzi6V
         fg3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628491; x=1797233291;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dddj6CFiPLkTRQvz+rL5PPgWrjk7Z6G4Dd59cytJi+Q=;
        b=zr5BkiSWK1amEFVHiiu68vZmv9zT6S1z4lh6YFQHEZ1e2FdjKqNeaisqm3fe64krRq
         51466eq77lUJ/EcqbMv32hQ3yuzNUCdyhg/SDygWFjPMkAOlTYRwhCXTRVVOPTw0ZN2V
         zG6V/9vZhcWSkoC3GLrAV8giMTKv7p70dQL8pjYYybttRlOhaPWRzBG4TmOjZvHr4ZJN
         oR9Ae00x1lUpCJIrHMDDvVLioodewkznSgDTdEXCgZcENcPAyt6kFlDuX7W9gPcN2698
         BxcbHHqLhzGDioyLRVLS8SQfBDlmpdX6osacBejVD1YrzlZLkSWDbGDi9gJuRLk+LsdX
         DOpQ==
X-Forwarded-Encrypted: i=1; AL+hErFIfF40Cy++/WkUpWjFmmYTUjHcfkwfbOntS0c7RYs/D9t67Ctn5pni9SToMWuf1aw2i9mQ5al6tC4qe/o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFU8iAqu59ZvGdJIpHLGPEWK8zgRDUtPoDUYqmZymwnaPhbsK5U
	H6Y93oFF6FVp1SBXjFzxEuAUvgoRPKFn3H+ODM0ozKOl8o1cybw7MDhEZlucmGfsBQ==
X-Gm-Gg: AZFdTZePNtwtfNbvHm44cwJfkH+8WWd7S4GQwXdh9zm9bvSppdL5BPr4plaFWRe9XSS
	2SXXljhG5TqpAZtefCVrv7ZxXZp0otrMQm0mA3h2J68gjXYgVtyO2z6n7Khw0D/MK4rpl3C/v8R
	w3Y1xcoi5jGHifR4cP52tHgjOqrFCa2vETMgkWgB49YdTWi81FBMhMLzp6ATPcQ9aEkaaZKw8qs
	WkIysBmvtxc9pcpAoLalKqsnjgHKdKvpdVh1QlqLJlcW84l5lgxmVUsnHf1237oByj0z28h5mBN
	/gYuZGRLU1PzejBIsAnK5QGXlVGnB50kVX6w678nipr79CaN9c4aTMd7C2bd7O4NeH5XBCGWl+z
	T2H5p2n1bpfgnPQhqxH76xnGMxEct6ANhkfUinJ+MFXZjN0StCFvMOFnJJ9viZ4J6gYTzYEcTpg
	NJkn+j6PwyUBH+vhzQLvIxwhrqtgJnJVYjo2csXCuKlqszgHpuO7MyXVPuEX6CosSg5jViBOnyb
	tVTGFz9PEPVq5QGi2hVka0x3ZX+VqvqrU+FoCtcxi1vhlP0L8DASKjDWWn658jSrxmhC3qa7d0P
	5uZS34GISj8luRhpDu7UhehheWAhnrTxSQy8FL28adDZTAyzrpbErmH3QwyEWIW2Ie4MWXjmZsu
	yfuzIm4TaKz+TnZBBF9p8hRXBTW6cfeRvUPqLmkSlZMdeq8rEJypuUiApbLh0xtxOz/+4IIUEyA
	wfnUtlkpy+aKO9/KUF3TEKcq2N7uOtJq211jcWo8dTOrgLHvcPpg8+ntFlZjh9b/XvtKS4J8Pc7
	gL+ZmZF/5daAz7sYAhq9sjbU5aRijR1sfCBLmds+++RsXsj1GpM4L2eYXLR3Z6YWT5yTmC//XCS
	8wuKCkKy9YUW2GL1bYm8sMXS/VxeAjnpxzB+kMDcA+A=
X-Received: by 2002:a17:907:1c93:b0:c55:410f:73a8 with SMTP id a640c23a62f3a-c55410f77cfmr271025866b.13.1796628491001;
        Sun, 06 Dec 2026 23:28:11 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.28.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:28:10 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 10/10] wifi: ath11k: give the refill buffers their ids a chunk at a time
Date: Mon,  7 Dec 2026 08:27:51 +0100
Message-ID: <20261207072751.1536114-11-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207072751.1536114-1-julius@bairaktaris.de>
References: <20261207072751.1536114-1-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The refill takes the buffer table lock of the refill ring once per
buffer, and the cache line of the lock moves between the CPUs of the REO
rings, whose reaps take it for every frame: in a profile of bridged
uplink at 850 Mbit/s (IPQ8074, one run) the compare-and-swap of that
spin_lock() in ath11k_dp_rxbufs_replenish() takes 0.84 % of all samples.

Allocate the buffers of a chunk of up to 16 first, outside the lock, and
give them their ids under one hold of it. A buffer that gets no id or no
ring entry goes back and ends the refill with what is on the ring, as an
allocation failure does. The reaps still hold the lock for one table
entry at a time, so they wait at most for 16 id operations.

Tested-on: IPQ8074 hw2.0 AHB WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1

Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
v2: no change.

 drivers/net/wireless/ath/ath11k/dp_rx.c | 142 +++++++++++++++---------
 1 file changed, 92 insertions(+), 50 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index b00c902819227..ffdd0bd43c403 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -442,12 +442,65 @@ static struct sk_buff *ath11k_dp_rx_pp_alloc_skb(struct dp_rxdma_ring *rx_ring)
 	return skb;
 }
 
+/*
+ * The refill takes buffer ids for this many buffers under one hold of the
+ * buffer table lock, which the reaps of every REO ring take too.
+ */
+#define ATH11K_DP_RX_REFILL_CHUNK	16
+
+/* A buffer for the refill of @rx_ring and the address the device writes it at */
+static struct sk_buff *ath11k_dp_rx_refill_alloc(struct ath11k_base *ab,
+						 struct dp_rxdma_ring *rx_ring,
+						 dma_addr_t *paddr)
+{
+	struct sk_buff *skb;
+
+	if (rx_ring->page_pool) {
+		skb = ath11k_dp_rx_pp_alloc_skb(rx_ring);
+		if (skb)
+			*paddr = ath11k_dp_rx_pp_dma_addr(skb);
+		return skb;
+	}
+
+	skb = dev_alloc_skb(DP_RX_BUFFER_SIZE + DP_RX_BUFFER_ALIGN_SIZE);
+	if (!skb)
+		return NULL;
+
+	if (!IS_ALIGNED((unsigned long)skb->data, DP_RX_BUFFER_ALIGN_SIZE))
+		skb_pull(skb, PTR_ALIGN(skb->data, DP_RX_BUFFER_ALIGN_SIZE) -
+			      skb->data);
+
+	*paddr = dma_map_single(ab->dev, skb->data,
+				skb->len + skb_tailroom(skb), DMA_FROM_DEVICE);
+	if (dma_mapping_error(ab->dev, *paddr)) {
+		dev_kfree_skb_any(skb);
+		return NULL;
+	}
+
+	return skb;
+}
+
+/* Frees a buffer ath11k_dp_rx_refill_alloc() gave that is not on the ring */
+static void ath11k_dp_rx_refill_free(struct ath11k_base *ab,
+				     struct dp_rxdma_ring *rx_ring,
+				     struct sk_buff *skb, dma_addr_t paddr)
+{
+	if (!rx_ring->page_pool)
+		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
+				 DMA_FROM_DEVICE);
+	dev_kfree_skb_any(skb);
+}
+
 /* Returns number of Rx buffers replenished */
 int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 			       struct dp_rxdma_ring *rx_ring,
 			       int req_entries,
 			       enum hal_rx_buf_return_buf_manager mgr)
 {
+	struct sk_buff *skbs[ATH11K_DP_RX_REFILL_CHUNK];
+	dma_addr_t paddrs[ATH11K_DP_RX_REFILL_CHUNK];
+	int ids[ATH11K_DP_RX_REFILL_CHUNK];
+	int n, got, ided, i, j;
 	struct hal_srng *srng;
 	u32 *desc;
 	struct sk_buff *skb;
@@ -473,70 +526,59 @@ int ath11k_dp_rxbufs_replenish(struct ath11k_base *ab, int mac_id,
 	num_remain = req_entries;
 
 	while (num_remain > 0) {
-		if (rx_ring->page_pool) {
-			skb = ath11k_dp_rx_pp_alloc_skb(rx_ring);
-			if (!skb)
-				break;
-
-			paddr = ath11k_dp_rx_pp_dma_addr(skb);
-		} else {
-			skb = dev_alloc_skb(DP_RX_BUFFER_SIZE +
-					    DP_RX_BUFFER_ALIGN_SIZE);
+		n = min(num_remain, ATH11K_DP_RX_REFILL_CHUNK);
+		for (got = 0; got < n; got++) {
+			skb = ath11k_dp_rx_refill_alloc(ab, rx_ring, &paddr);
 			if (!skb)
 				break;
-
-			if (!IS_ALIGNED((unsigned long)skb->data,
-					DP_RX_BUFFER_ALIGN_SIZE)) {
-				skb_pull(skb,
-					 PTR_ALIGN(skb->data,
-						   DP_RX_BUFFER_ALIGN_SIZE) -
-					 skb->data);
-			}
-
-			paddr = dma_map_single(ab->dev, skb->data,
-					       skb->len + skb_tailroom(skb),
-					       DMA_FROM_DEVICE);
-			if (dma_mapping_error(ab->dev, paddr))
-				goto fail_free_skb;
+			skbs[got] = skb;
+			paddrs[got] = paddr;
 		}
 
 		/* bottom halves are off with the ring lock */
 		spin_lock(&rx_ring->bufs_lock);
-		buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skb);
+		for (ided = 0; ided < got; ided++) {
+			buf_id = ath11k_dp_rx_buf_get_id(rx_ring, skbs[ided]);
+			if (buf_id <= 0)
+				break;
+			ids[ided] = buf_id;
+		}
 		spin_unlock(&rx_ring->bufs_lock);
-		if (buf_id <= 0)
-			goto fail_dma_unmap;
-
-		desc = ath11k_hal_srng_src_get_next_entry(ab, srng);
-		if (!desc)
-			goto fail_idr_remove;
-
-		ATH11K_SKB_RXCB(skb)->paddr = paddr;
 
-		cookie = FIELD_PREP(DP_RXDMA_BUF_COOKIE_PDEV_ID, mac_id) |
-			 FIELD_PREP(DP_RXDMA_BUF_COOKIE_BUF_ID, buf_id);
+		for (i = 0; i < ided; i++) {
+			desc = ath11k_hal_srng_src_get_next_entry(ab, srng);
+			if (!desc)
+				break;
 
-		num_remain--;
+			ATH11K_SKB_RXCB(skbs[i])->paddr = paddrs[i];
 
-		ath11k_hal_rx_buf_addr_info_set(desc, paddr, cookie, mgr);
-	}
+			cookie = FIELD_PREP(DP_RXDMA_BUF_COOKIE_PDEV_ID, mac_id) |
+				 FIELD_PREP(DP_RXDMA_BUF_COOKIE_BUF_ID, ids[i]);
 
-	ath11k_hal_srng_access_end(ab, srng);
+			num_remain--;
 
-	spin_unlock_bh(&srng->lock);
+			ath11k_hal_rx_buf_addr_info_set(desc, paddrs[i], cookie,
+							mgr);
+		}
 
-	return req_entries - num_remain;
+		/*
+		 * A buffer that got no id or no ring entry goes back, and the
+		 * refill ends with what is on the ring.
+		 */
+		if (i < got) {
+			spin_lock(&rx_ring->bufs_lock);
+			for (j = i; j < ided; j++)
+				ath11k_dp_rx_buf_put_id(rx_ring, ids[j]);
+			spin_unlock(&rx_ring->bufs_lock);
+			for (j = i; j < got; j++)
+				ath11k_dp_rx_refill_free(ab, rx_ring, skbs[j],
+							 paddrs[j]);
+			break;
+		}
 
-fail_idr_remove:
-	spin_lock(&rx_ring->bufs_lock);
-	ath11k_dp_rx_buf_put_id(rx_ring, buf_id);
-	spin_unlock(&rx_ring->bufs_lock);
-fail_dma_unmap:
-	if (!rx_ring->page_pool)
-		dma_unmap_single(ab->dev, paddr, skb->len + skb_tailroom(skb),
-				 DMA_FROM_DEVICE);
-fail_free_skb:
-	dev_kfree_skb_any(skb);
+		if (got < n)
+			break;
+	}
 
 	ath11k_hal_srng_access_end(ab, srng);
 
-- 
2.53.0

