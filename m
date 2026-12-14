Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226838;
	b=XUx/VdGVVBrIVdimHyJHAN3RMCucS4FAMFDHwioXZZMcX1jwbblyrMntFepxQugRtihs
	 CAt3swGkQzkur5RJ6tpoAMAsKQ17zsrnipRPjQ3hlZBtCh4PV6cjYu6yhMTuvcHAtnFGv
	 wuI54ftWVStvsg6KTjiCOgdXCMzXJnl5t1YNivuEFapv4B2pgzuiIiwAaG+BOsINTVlEk
	 IBVVDXC8KjNvXgNNGdMUkjyGuhpZZIy8zSs5skx7flDLCCt8zVxLVQavCzBIrFcz8AGX9
	 hSrnaDfUznN1ud+5Sn1fNJSHj7BKFSZtskHfTfJCXzBysvMzvpwLNHTOO6NU7x6DYcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226838;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=64STFeeFDH9+JCzKAHv0QcpooOV6bJqMDT2S5eNRafE=;
	b=CkjXoclKVysDYFjqALueGOUt7LZy7yddjpsnkwrLkdusgykzmWdO6FDmIrMWjrEKk9TQ
	 SODksWv8F96k5Da4RBJ90Rap1HvVXVkW2P7VGseSfVBKRV8+RzuaCXdoF9tG/knxRtIbi
	 n+sbVDDPW2Iwksdv3kJT/S7j/eDOyZHgJi58Rpxa9PLX3TnN4VYjhlbLmdZADavkJbX8m
	 G5K9ESoP1CN6iy4KxEtwywHytH4K9YA3sBbuAzYSKA3t5ewKZ3mg74GtQkNC3/ve4UGxP
	 /Z3Ds1lmhey/JMv63nPqpRCBS3T1PMMA82hf/yfwzO8PHBKQSWVF3fekl5wyvQBZJow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b="TksMBOw/";
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4843606A31D;
	Mon, 14 Dec 2026 05:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4843606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=TksMBOw/
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3eB3F1626307;
	Sun, 13 Dec 2026 21:40:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=6
	4STFeeFDH9+JCzKAHv0QcpooOV6bJqMDT2S5eNRafE=; b=TksMBOw/9ZeYbSHa7
	t4Wtod/3hIrZmhvOGHdQjvggXCrhSScU/5Lls90ptyUr2ufDgVU9V/jtzU3CUplT
	hibf+crSj6pD+zU4/O7/knmq56bOCmjnkZKAqmq6L83QfvCVl2fTcon34RtPVB/u
	VaPsLn2qsurEbtB6H13z+kMI/4fHFULsZJEJpXN9hQ+eIlfyLUQLmVQrAc9ky2hB
	ZXzJnMx3YTNbXJDw/oH7qvSpRZ7Wk2K544po8Tib2URHh/P/juXBIE0yOp5fXkQ0
	JgB5lL9C3WS6geqSS0dPFGt0myagIoGC6maEOf2dw0hRSo+RvLf0XYnJ8k2BGsVO
	aMgHw==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jh4gqmea9-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 21:40:11 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 13 Dec 2026 21:40:11 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 13 Dec 2026 21:40:11 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id AC3AA3F7054;
	Sun, 13 Dec 2026 21:40:05 -0800 (PST)
From: <nshettyj@marvell.com>
To: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: Nitin Shetty J <nshettyj@marvell.com>,
        Sunil Goutham
	<sgoutham@marvell.com>,
        Geetha sowjanya <gakula@marvell.com>,
        "Ratheesh
 Kannoth" <rkannoth@marvell.com>,
        Subbaraya Sundeep <sbhatta@marvell.com>,
        Bharat Bhushan <bbhushan2@marvell.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        "Alexei
 Starovoitov" <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        "Jesper Dangaard Brouer" <hawk@kernel.org>,
        John Fastabend
	<john.fastabend@gmail.com>,
        Stanislav Fomichev <sdf@fomichev.me>,
        Suman Ghosh
	<sumang@marvell.com>
Subject: [PATCH net 5/5] octeontx2-pf: unregister the RX queue XDP info only if it is registered
Date: Tue, 15 Dec 2026 05:08:08 +0530
Message-ID: <20261214233809.55946-6-nshettyj@marvell.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214233809.55946-1-nshettyj@marvell.com>
References: <20261214233809.55946-1-nshettyj@marvell.com>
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
Content-Type: text/plain
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfXxmUHAnxCqJ4m
 nr3fPfFPm5xH2AGHAAwH67CV7IUFrVGjXQE+RAf0sUIfBfV5CjY53a3Xdd2V1JDj+2rwsUC+R9X
 SZz9M+mN/eIkKl0x90Jn4qUZwDktibfKwrhQfHLtmRJqJ75ovLesi3J12VY+U39c7clBZ7H7nZ1
 BKXBWvCYHNYy36SggVb3XfWftZhvqoO1aXX6d3LvypsNCc/BLKvTvRGbyYQLaivBcv4KSS4z6TV
 yU6LtT5P5xJhWuVgPdqbJM07TLK0M5lCNnN03Szd3SdYYOcMpa2BKCSHtwDDrX6JhJWlLc+ejLP
 fYWa7tc7qQm3T3QOEHTwHb7bdN5rLJfqyN833OsCaRZ9tLejzZKLDNRt6uc5s+xEQcyOShD/fcN
 kT43FR0B7bkOpBW30JTQJW+OCplWU8Xj34kKJeH3s08MH4byOBM7aNwKGRiPaXaiZQVXipcPPya
 B4l6v/eZEt5LTR6dbOQ==
X-Proofpoint-ORIG-GUID: 9QGumhUnm1xlf6Axmj-d-TSWmH1J17LJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX+OyB2Cn+Pabi
 irBVWf9sCa1kRcVTTa5MJU8Ykx6fGgKujOSCzrrFbza5lAz5gID2tG99h7uhlpU2YNqgom9TVSx
 tMTeckd1jHKsKpd0kQ3fTkw/zzWNpPY=
X-Proofpoint-GUID: 9QGumhUnm1xlf6Axmj-d-TSWmH1J17LJ
X-Authority-Analysis: v=2.4 cv=IcwSymqa c=1 sm=1 tr=0 ts=6b1f813b cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=EAYMVhzMl8SCOHhVQcBL:22 a=M5GUcnROAAAA:8 a=o7nAlLfNqqMsT9q29DMA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01

From: Nitin Shetty J <nshettyj@marvell.com>

otx2_xsk_pool_enable() and otx2_xsk_pool_disable() call
otx2_clean_up_rq(), which runs otx2_cleanup_rx_cqes() on a live
queue. With an XDP program loaded, that function unregisters the
queue's xdp_rxq_info. When the interface is stopped later,
otx2_free_hw_resources() calls otx2_cleanup_rx_cqes() again and
xdp_rxq_info_unreg() runs on an already unregistered queue, which
hits the "Missing register, driver bug" WARN in
xdp_rxq_info_unreg_mem_model().

Unregister the queue only if it is registered. The separate
xdp_rxq_info_unreg_mem_model() call is not needed, as
xdp_rxq_info_unreg() already releases the memory model. Also remove
the unused xsk_zc_en field.

Fixes: efabce290151 ("octeontx2-pf: AF_XDP zero copy receive support")
Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c | 6 +-----
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.h | 1 -
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
index 144b7022937d..b6b94578f948 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
@@ -1293,12 +1293,8 @@ void otx2_cleanup_rx_cqes(struct otx2_nic *pfvf, struct otx2_cq_queue *cq, int q
 	pool_id = otx2_get_pool_idx(pfvf, AURA_NIX_RQ, qidx);
 	pool = &pfvf->qset.pool[pool_id];
 
-	if (pfvf->xdp_prog) {
-		if (pool->page_pool)
-			xdp_rxq_info_unreg_mem_model(&cq->xdp_rxq);
-
+	if (xdp_rxq_info_is_reg(&cq->xdp_rxq))
 		xdp_rxq_info_unreg(&cq->xdp_rxq);
-	}
 
 	if (otx2_nix_cq_op_status(pfvf, cq) || !cq->pend_cqe)
 		return;
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.h b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.h
index acf259d72008..a92e6a0f73f3 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.h
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.h
@@ -152,7 +152,6 @@ struct otx2_cq_queue {
 	void			*cqe_base;
 	struct qmem		*cqe;
 	struct otx2_pool	*rbpool;
-	bool			xsk_zc_en;
 	struct xdp_rxq_info xdp_rxq;
 } ____cacheline_aligned_in_smp;
 
-- 
2.53.0

