Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226817;
	b=sfezqkKK+1GyR92sAp1iwFRWh3GCWXFhASzrbKhJ1QyuYYN2tz5+oRqHz/9ww/aQpnch
	 YhTBglURqv6MQycn9rZ7DIsfFj9dZcPan4yGYUJruyvcx2rHyycMW1MrZU4I3tIEUh7nA
	 g/NqX7I52gZk8UaA1QE44YTUGjIJTXe7BevY2tBIAvPyqoHLO+Mixq4n/lltOuQLgEfyv
	 /sxszUW5REFAHeC+4CCqyBS1qevbZqO2cRsxgKD5BGIx+Y10B9x+0N+I00bjcuTbQCyzh
	 b0/PczJbxsnVH0lWuRs7HBpgIUn/84j4iRcKSljAbcGy2PYuRQuU4Rjq8jspEm6Az7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=vvYgOP5i+LQg6UCjOF/j3AysG+M+UE3OhBwijUBEBSw=;
	b=IU9kSqyveQA1BuQs7S0340hjjkJv1r04/NV39KfP2rKWCSBKMmzZBRtcFYVc7sAmGFbm
	 nsPjztMb8ndVdQSaRulu57QzpIida4SvqLh5sXDTh6yGPsZzG5W/0OldmDvFa4tQGx4IK
	 nWw1N02UXd77Hnc18wwFtusS8sINiLDOO/teIVxzq/MBnbRkjeFNpo0Qk7LjSq7qkHmqN
	 K5ksVljenKFmqUNmbIWp/12I15PEdfGNhfXhcJdSAu4mY+DlYmnf2KZttjlXwSPAIKUad
	 DQfzA6yQzgjV9m3UMX2govuw2pDBu5rNvQxBqfeW1Ugu8A64QNsaNh0eewqyTYEhjFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b="QZfJ/qAm";
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18528606A686;
	Mon, 14 Dec 2026 05:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18528606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=QZfJ/qAm
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3e5Jr1625664;
	Sun, 13 Dec 2026 21:39:51 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=v
	vYgOP5i+LQg6UCjOF/j3AysG+M+UE3OhBwijUBEBSw=; b=QZfJ/qAmK7mV8jMN3
	PYhvlyuk3ohefl+kYK3MI1pGJflc/vFcbqxF/pKNhGwBKXoDct9B4eZ7nQhT9ZpU
	2ObWfZ69ARJbw5ldiYZTe4RDlX8roMbjcLFrsShrQOwyoVuI4S6jtSfbkrueILqk
	l7yqFXJFOl1JcNpx2CglDwUJ3iBZx/CgYxJGePXJiZhAqAcBBYfeoAu7abo9U0bu
	Kf241gyfcdc9ayaUSp0rTQYt6N3ysQVi/mOGrd/4sCp9yJ+N4h7K8+zDpYeHoSXe
	4PYufZMd82RpAWaMQYLhZz1NwbYPgEFy0MtSvS0iyNs2C24tL2gbTFBMhgadTuqx
	CN5NQ==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jh4gqme9t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 21:39:51 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 13 Dec 2026 21:39:50 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 13 Dec 2026 21:39:50 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id CCF9A3F7054;
	Sun, 13 Dec 2026 21:39:45 -0800 (PST)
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
Subject: [PATCH net 2/5] octeontx2-pf: fix teardown of pending XDP TX completions
Date: Tue, 15 Dec 2026 05:08:05 +0530
Message-ID: <20261214233809.55946-3-nshettyj@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX+WQI3JtTpLkg
 g3Rv6z5ItcGRcI+QXxZlcH0lAkI/PiI/aWkYw4LySn9soaDFy3qH2IN/obKLsiry5D6Y2xT+6Dz
 58p/Yqev8ww203OE5OB+a5lXvusqidsXkpvF6YfzZ3y8YpWGLvX6qiD64QXHpECAaShkhkCOSOD
 NDD0bDn51DdRuhoiq6fTvLCsVi1Ce226xVbyKW4ptR9uWoyRm2qGx04Oml31w30/lLk7zVfE4L+
 M+0h4IbUh3VoR60lMlQVsmiPD2BtaxPHL2iquWi5nZCPgJ5k6we/VU8Yk/1a07MAJBcB0LOBPGf
 0gcwmB1N6/GwFQ6VLTBI0ZpcP78Vk9RZJkZtWFtuJUnD6F5fQ2ssg7Yb7w+04hUZCjUd9EZE5om
 mfX4UDrTO6U3/SMqY+j3K8RyqN28OTG8venMmZch7ApF2YI7amB8hhHobDOIu9w7lFmeYQvTfhj
 i5XFBD95FG1oO5TkIKA==
X-Proofpoint-ORIG-GUID: 0HzkP8L8h_4XlE-iczGFCx-lFzRMyYKx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfXxLCtmd6qFUGl
 uu7GzIGmiicgbETEaf9VsxFWbSkWeDfXFYXAA2xrJSXhAjMt3s/o7jpf+Bo49xr0kOj//DzAfX6
 Soi8Z8tDau039k/50t33wrADvOloxU4=
X-Proofpoint-GUID: 0HzkP8L8h_4XlE-iczGFCx-lFzRMyYKx
X-Authority-Analysis: v=2.4 cv=IcwSymqa c=1 sm=1 tr=0 ts=6b1f8127 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=EAYMVhzMl8SCOHhVQcBL:22 a=M5GUcnROAAAA:8 a=xcNe1b3XyNtPekJ6c3AA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01

From: Nitin Shetty J <nshettyj@marvell.com>

otx2_free_hw_resources() drains the completions of all non-RX queues
with otx2_cleanup_tx_cqes(), which treats sg->skb as an sk_buff. On an
XDP send queue sg->skb holds an xdp_frame, or nothing for AF_XDP frames.
A completion still pending at stop time therefore frees an xdp_frame
with dev_kfree_skb_any(), and AF_XDP frames and the DMA mapping of
redirected frames are not released.

Handle the XDP completion queues in otx2_cleanup_tx_cqes() with the same
per-completion handler as NAPI: AF_XDP frames are reported with
xsk_tx_completed(), and XDP_TX and XDP_REDIRECT frames are returned with
xdp_return_frame().

Fixes: 06059a1a9a4a ("octeontx2-pf: Add XDP support to netdev PF")
Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
 .../net/ethernet/marvell/octeontx2/nic/otx2_txrx.c  | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
index 90af9b9044aa..144b7022937d 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_txrx.c
@@ -1332,6 +1332,7 @@ void otx2_cleanup_tx_cqes(struct otx2_nic *pfvf, struct otx2_cq_queue *cq)
 	struct nix_cqe_tx_s *cqe;
 	struct netdev_queue *txq;
 	int processed_cqe = 0;
+	int xsk_frames = 0;
 	struct sg_list *sg;
 	int qidx;
 
@@ -1348,6 +1349,14 @@ void otx2_cleanup_tx_cqes(struct otx2_nic *pfvf, struct otx2_cq_queue *cq)
 
 		if (!cqe)
 			continue;
+
+		if (cq->cq_type == CQ_XDP) {
+			otx2_xdp_snd_pkt_handler(pfvf, sq, cqe, &xsk_frames);
+			sq->cons_head++;
+			sq->cons_head &= (sq->sqe_cnt - 1);
+			continue;
+		}
+
 		sg = &sq->sg[cqe->comp.sqe_id];
 		skb = (struct sk_buff *)sg->skb;
 		if (skb) {
@@ -1365,6 +1374,10 @@ void otx2_cleanup_tx_cqes(struct otx2_nic *pfvf, struct otx2_cq_queue *cq)
 		txq = netdev_get_tx_queue(pfvf->netdev, qidx);
 		netdev_tx_completed_queue(txq, tx_pkts, tx_bytes);
 	}
+
+	if (xsk_frames)
+		xsk_tx_completed(sq->xsk_pool, xsk_frames);
+
 	/* Free CQEs to HW */
 	otx2_write64(pfvf, NIX_LF_CQ_OP_DOOR,
 		     ((u64)cq->cq_idx << 32) | processed_cqe);
-- 
2.53.0

