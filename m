Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229123;
	b=uueKV9ZspqzSohhxArrWv79A+5x2RgmtEJqsnjXGxAfjntQAdfpCuyeFiUYTw5PLgwer
	 dHdHtPZngElKZC+SMlw3xwFVaqLeQ1DgVyM7NwmrKQUTEGuFaoC3P8oBlYj4AMV96bDRE
	 TuNUXtP39ubZViLid6hYLkz0Jq0XN3r7nfkjPwy9JIg1M4Spd/0PpmW0+jv47qnvFv34y
	 OYFRcrKxYp1QZpacrbkRfykZWrraJ0Qc/ySaS7+DsWBHxbev/fb/1G/Nsuoxkjr+GKIpw
	 u1+GQP0ghwAEv0f66N2fKZg3+vrb1aZpxAb1ZL4u1mXzfq9FFd4OSX3/fH6UZ3ZslKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229123;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=YDt0milL8n//ISQEzZ1eyubK9JSbqXn2GywQig2yKYw=;
	b=W3HDMaeFrfqNGUz+LA1MKtIYb03pnSE3fWk8SEAmSMDCjVNtnuV8Q9ioYQkw9Ywy48HA
	 SSmkVL5QH6Ra9Zgm2N+9/FzDCxRRYoQh2cjR6GxqToCamqy0rGZyPEnOG823v7QRW4oTi
	 sao5PTlYGY60cN3ctb6TBrZ59IpRkGSvO6XkY3El2VhehYaNEvCtBPmSJKD0Fq63Jn2Kv
	 kf+ihf82vVuH6+sZ00lXYrd84TR/7H2k0MRV9BfYa+rydcgjL1APu7oJMNy6O4+kMaxkG
	 KnEfxFjk+iAkAbNem/Ncn8Sk2KrqtNerWR+p/xNFKgaDmWzWx6GcdsUMcYgOnRDc4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Pd34jT12;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E77606A327;
	Mon, 14 Dec 2026 06:18:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E77606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Pd34jT12
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3e2xK424448;
	Sun, 13 Dec 2026 22:18:17 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=Y
	Dt0milL8n//ISQEzZ1eyubK9JSbqXn2GywQig2yKYw=; b=Pd34jT12csIURpDNz
	tZMO8jVKO1iK2cOQuwh6aM34XV3A2qOn/B5nu5pm/2+vaME3UHLYXt7d+GiNU+By
	neCfCbohXecS+PHkI5odNM6oN+kGfX+cHPq6Xt4FAURUaDdFra1E6YyzJukvr7yt
	f1TrqhQNhqoU8JQ+tui68AA9OkdGLYrQN71hPN8k3s1ylY59vrKCzzJuT8ZmRuu2
	mPIbIjHDtLNq8yEHOaW1y4mpZZzW/uYP7lu32VchaT9ilx7ck6K4bbYQjJfAT3Rz
	irc3grwozchiLg3N7XA41I2GLLmzbjILUiTAbAxjFWDrKw37DwiCuZCOPFUP7xvv
	yLPiA==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jhudcsy72-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 22:18:17 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 13 Dec 2026 22:18:16 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 13 Dec 2026 22:18:16 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id D3F8E3F7055;
	Sun, 13 Dec 2026 22:18:10 -0800 (PST)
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
        Stanislav Fomichev <sdf@fomichev.me>
Subject: [PATCH net-next 1/2] octeontx2-pf: add helper to check AF_XDP zero-copy on a queue
Date: Tue, 15 Dec 2026 05:46:48 +0530
Message-ID: <20261215001650.323570-2-nshettyj@marvell.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215001650.323570-1-nshettyj@marvell.com>
References: <20261215001650.323570-1-nshettyj@marvell.com>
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
X-Authority-Analysis: v=2.4 cv=Dp/Da2/+ c=1 sm=1 tr=0 ts=6b1f8a29 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=APRXMlon3OJkulxKLEwA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-ORIG-GUID: aHPtlQS9KZAgCh03yF9zWt24YWY0B4pW
X-Proofpoint-GUID: aHPtlQS9KZAgCh03yF9zWt24YWY0B4pW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfX8SrthcujjUvm
 0hS4wzKWtpFyKuvNYgVHQQx2d4yTpLkhpZKIZyB3Nyq5D/gWyIzrxZ4Z1adruhur6MR3S4gxyaD
 zovoOFM0TDmidtPUMcx8B17nqTqqlc0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyNCBTYWx0ZWRfXzim7sOO/vn9R
 ZrVQtYEosz/dunAy0F496ysw77JPo0CuCu/pVV3E2IN9BTLWWQHcu++OWLtPrc+L2kxaW07HVNC
 9y2UfkW+EkAu9cCR/V3Dxs9KsNMMhKSOMvcDcp9LoyNAUUwDNJkY0eAECa9FK4fLjjRQbow0/X9
 +gvygYJPrgC3F9UJm4szTMtigdt5ft4SLNwzDvbotczjI4YDxHhWX6TMg2MFGtNA34Hak9cW5am
 33+aNXwQkZGR6eFk29qYfNMUvSmX7H7l3/0qNofSfq5jMuwaiEkv/UxOb1D/Yms7yA0b1/p6P9s
 gCMX6FZNRAvyaxFET2LXlXSGQWgN3hmUDIgl9q/c6gn/FMNZS1wgF06xywxuF2HboXmFWmaZsEq
 jqHTZF5m+1bycD6DV6W+cX9hjO7Pn6FDSDvldNtGUSiAGpv7a5iA5X6uMPXRsHo7+TKafcamlGL
 n+ra8yuVseyvSihKKeA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01

From: Nitin Shetty J <nshettyj@marvell.com>

Add otx2_xsk_zc_active() and use it in place of the open-coded
af_xdp_zc_qidx bitmap checks. No functional change intended.

Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c  | 6 ++----
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h  | 6 ++++++
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_ethtool.c | 3 +--
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c     | 3 +--
 4 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
index b476c8679265..4286fe275b57 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
@@ -333,8 +333,7 @@ int otx2_set_rss_table(struct otx2_nic *pfvf, int ctx_id, const u32 *ind_tbl)
 	/* Get memory to put this msg */
 	for (idx = 0; idx < rss->rss_size; idx++) {
 		/* Ignore the queue if AF_XDP zero copy is enabled */
-		if (pfvf->af_xdp_zc_qidx &&
-		    test_bit(ind_tbl[idx], pfvf->af_xdp_zc_qidx))
+		if (otx2_xsk_zc_active(pfvf, ind_tbl[idx]))
 			continue;
 
 		aq = otx2_mbox_alloc_msg_nix_aq_enq(mbox);
@@ -1514,8 +1513,7 @@ int otx2_pool_aq_init(struct otx2_nic *pfvf, u16 pool_id,
 	if (type != AURA_NIX_RQ)
 		return 0;
 
-	if (!pfvf->af_xdp_zc_qidx ||
-	    !test_bit(pool_id, pfvf->af_xdp_zc_qidx)) {
+	if (!otx2_xsk_zc_active(pfvf, pool_id)) {
 		pp_params.order = get_order(buf_size);
 		pp_params.flags = PP_FLAG_DMA_MAP;
 		pp_params.pool_size = min(OTX2_PAGE_POOL_SZ, numptrs);
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h
index 8417af94a02a..2a7add07d7e2 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.h
@@ -593,6 +593,12 @@ struct otx2_nic {
 	unsigned long		*af_xdp_zc_qidx;
 };
 
+static inline bool otx2_xsk_zc_active(struct otx2_nic *pfvf, u32 qidx)
+{
+	return pfvf->af_xdp_zc_qidx &&
+	       test_bit(qidx, pfvf->af_xdp_zc_qidx);
+}
+
 static inline bool is_otx2_lbkvf(struct pci_dev *pdev)
 {
 	return (pdev->device == PCI_DEVID_OCTEONTX2_RVU_AFVF) ||
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_ethtool.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_ethtool.c
index a05dee0085a3..71295c6ab1bc 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_ethtool.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_ethtool.c
@@ -939,8 +939,7 @@ static int otx2_get_rxfh(struct net_device *dev,
 
 	for (idx = 0; idx < rss->rss_size; idx++) {
 		/* Ignore if the rx queue is AF_XDP zero copy enabled */
-		if (pfvf->af_xdp_zc_qidx &&
-		    test_bit(rss->ind_tbl[idx], pfvf->af_xdp_zc_qidx))
+		if (otx2_xsk_zc_active(pfvf, rss->ind_tbl[idx]))
 			continue;
 		indir[idx] = rss->ind_tbl[idx];
 	}
diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c
index 0e8a6a6486c4..ba1048052322 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_xsk.c
@@ -193,8 +193,7 @@ int otx2_xsk_wakeup(struct net_device *dev, u32 queue_id, u32 flags)
 
 void otx2_attach_xsk_buff(struct otx2_nic *pfvf, struct otx2_snd_queue *sq, int qidx)
 {
-	if (pfvf->af_xdp_zc_qidx &&
-	    test_bit(qidx, pfvf->af_xdp_zc_qidx))
+	if (otx2_xsk_zc_active(pfvf, qidx))
 		sq->xsk_pool = xsk_get_pool_from_qid(pfvf->netdev, qidx);
 }
 
-- 
2.53.0

