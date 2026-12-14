Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226814;
	b=gt8A+cGrMiX4srwh4wMzJoRU0CxahfQvnXJtqzB5sAF8G5FJg2M9t5I2Qbg3Jt0h97Px
	 gmpZCorKRJAsUUXqZgIIJAXbLrwGpRcb33cIzEo2nMfRXFt5KC+bdYu0CiU7/o8O16dys
	 gRvLsjdhX7pCElRjxVsG5Z005cDsFW07wamHm9otXHenYtDD9zXzp3FL4dMXSHm51YSta
	 yFr6BeV82Emq0ZtN+QiEEudEeB3zffOWxwEJmbCwAixNLqkgot5SVw6W+yrpjm8oM5qus
	 3fSnIcQOP4UrP6b2lDtMYnqT6jafpFna+YMY7ENCx1sayNyxDA9FNGFGgPDyO9Z4Lcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226814;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=iQ8KgNWT8lF6jwvCWnYMYYFmO7N3XQ/7CclF04nLM8A=;
	b=aT4hP4XZMDgadU7iTSmAyl74qB4K+xAJsvHr+yccJqGU/0KpnmS7Ir60s2DU40bv0aPD
	 OX7XBr3Twg91Ndqeg/J+4XG0y36xBR7i8a6nKnPKpf5CxUgnRUkGoHil+PGpszco7ONgy
	 5j1fsFGiOKiH9eRBdxbkcmBxJ5CSYxUOUMzdQUi7e+BYyg8Imx8rQ+eofPxabTB/kVyVt
	 6lIMg0lgDuSQ8FKxaPyojGsi7bHv5ERZ3YmkU/ycG2T+lGWW2e6CnaEOdcpfnmWcGmKk0
	 XpncJ9ZW6o6C0uUy+Z+vqgQ8rhnM935Gv227GqN3gMNX8Qx1vmNrlbRoWzgBiFFVNXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b="Z/I4lbu7";
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0C4606A327;
	Mon, 14 Dec 2026 05:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C0C4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Z/I4lbu7
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3dPwM422230;
	Sun, 13 Dec 2026 21:39:45 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=i
	Q8KgNWT8lF6jwvCWnYMYYFmO7N3XQ/7CclF04nLM8A=; b=Z/I4lbu7GyeaFHhsu
	eX5LF279swGsbxPDnhfuU4QtpDn9MuXpJVGliohenzWHOngIijz87j53oTb+qxxb
	50b4dwMAohMW1ljuU1HTzZrBneul8SU94obeP01DHSahKEzE61bo2DUdJ8MSng7C
	CDxvzIjufZWlfTw9yQ9hcMqGxy/OLOr/Hp2REAnmeX6NaxUbZS1fw51Ow1znw+wV
	Xu3frr9RFY1H0WbYHbPZfOHAmHZqcce+uRSOlGv4OIekPBtc3JI/EPj9s5joixLx
	2fxvMB0gKRNlWHJQVCJ5lyBCpx6x8w3sp4+i7ZVzdkm8Dzcq8LjWJFR4QNhd66Ql
	cRVMQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jhudcsv68-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 21:39:45 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 13 Dec 2026 21:39:44 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 13 Dec 2026 21:39:44 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id BD7B73F7054;
	Sun, 13 Dec 2026 21:39:38 -0800 (PST)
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
        Hariprasad
 Kelam <hkelam@marvell.com>,
        Suman Ghosh <sumang@marvell.com>
Subject: [PATCH net 1/5] octeontx2-pf: fix XSK buffer pool attach for XDP send queues
Date: Tue, 15 Dec 2026 05:08:04 +0530
Message-ID: <20261214233809.55946-2-nshettyj@marvell.com>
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
X-Authority-Analysis: v=2.4 cv=Dp/Da2/+ c=1 sm=1 tr=0 ts=6b1f8121 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=ybCbRJFKbFV9mmg4W-UA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-ORIG-GUID: kskKNf4sFfJ345uzPFTqqVartTvTcUP9
X-Proofpoint-GUID: kskKNf4sFfJ345uzPFTqqVartTvTcUP9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX5YZmNogHzIbA
 pXTUs43LfP2XcMdTvY8DAyRy2dJarA7THtM3N2LDwZnPVPVZ776t3OMVMvAIUyp63x/Ghj9ibtJ
 U2T80ROVrIoK5lCAytYzrmN9BB1IqY4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX3rcdQlSOGQvH
 PP8ovhj6zO2gQawfpJeebjeSAesgXkwDkSdKE311/31yzAlSqG8c5S28DA+XByObI1gz48Yl0Zg
 8wzK1+PF5OF+6GeUIFurwOps3J2mQJen8oarbyE/KrPeHMewgs2yGaBnhxp3Z1UGZFh+eJJej2s
 2hvGbMDVAA53HRKn48uAF+ut0onltmfzzf/CyjNMxjcmFY5v3TS94MXcsYZECCZYx6WWP+SwG9W
 U7eBJYGmof+87IyQWRwaAThp4GDLYil1OYa79IEstB+LRFsZmIlsEa2GXkgB3Qaj9LG4Bi05DUi
 qrcSVOQ3MWTkS9OnDDafggbtCZKJ05Msb2WVhay3K0xTTNovkZa1d7RU87I6Pst5gEXqVGnROrM
 gqvmm2GjiSulloqrUrIjmYTs2Sh9N2xKb1SPxEEJLgChLpa3adocETLqd3WGKcVpcfrAa3prWec
 2XSHtWlwv2x/WO4iuOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01

From: Nitin Shetty J <nshettyj@marvell.com>

otx2_sq_init() attaches the AF_XDP buffer pool to every send queue with
qidx > xdp_queues, and uses qidx - xdp_queues as the zero-copy bitmap
index. Send queues are laid out as the regular TX queues, then the XDP
queues, then the QoS queues, so regular TX and QoS send queues match as
well. They look up the bitmap with an index that is not theirs and can
pick up the pool of an unrelated RX queue.

Attach the pool only to send queues in the XDP range, from tx_queues up
to tx_queues + xdp_queues, and index the bitmap relative to the first
XDP send queue.

Fixes: 53616af09b5a ("octeontx2-pf: AF_XDP zero copy transmit support")
Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
index 6bc42e7a3547..fa0413b08f69 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
@@ -1029,9 +1029,9 @@ int otx2_sq_init(struct otx2_nic *pfvf, u16 qidx, u16 sqb_aura)
 
 	sq->stats.bytes = 0;
 	sq->stats.pkts = 0;
-	/* Attach XSK_BUFF_POOL to XDP queue */
-	if (qidx > pfvf->hw.xdp_queues)
-		otx2_attach_xsk_buff(pfvf, sq, (qidx - pfvf->hw.xdp_queues));
+	if (qidx >= pfvf->hw.tx_queues &&
+	    qidx < pfvf->hw.tx_queues + pfvf->hw.xdp_queues)
+		otx2_attach_xsk_buff(pfvf, sq, (qidx - pfvf->hw.tx_queues));
 
 	chan_offset = qidx % pfvf->hw.tx_chan_cnt;
 	err = pfvf->hw_ops->sq_aq_init(pfvf, qidx, chan_offset, sqb_aura);
-- 
2.53.0

