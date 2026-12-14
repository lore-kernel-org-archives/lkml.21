Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226823;
	b=OYjhMY7A6zo9RjJytNRx5A0fVVlvKjte+9EE+Vn2l1g4tPGVPipIm+3WLcJDFHPTHira
	 ZHNDVn1JmnV0XURdqBx8nXiCqtqb52CjmYEm55LLPFc9RESNj+3coNUaccPOnZqpoKN+o
	 rKAOkor9V+sE+lhK7l+KCBMzGCHdB+JgzJ+iwPWbDohYmcLj4caBIs03XjXBVJLgsVuHE
	 IBQQbG2Z7n4RKb32BtvcyPbU9p2GrbODXRAqi62pVLp6EBCwrlkbZ2pCBQyOsAJU9CSCj
	 rAKXx6ggAY090szyEPJvTiVpMwJEQGETNYaC8ocWTX1ZO/4a0HZTYwHv+qjLnOQGnZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226823;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=AowOlMSrdhmGDAJhHIO1Cwm+KxmgAsKdScY6g7T4zHM=;
	b=x8qBEIjx1PTBBLya95tof93MkmI/1xM08WETec7e/gB/3eHOAV9mpOqnzrUZCNNdeP08
	 SwNq2RaB6V4nxpJloWMpmFZ/SShFZMJGEL9a3KmE7jko+waLmiyREg0FHfHRmxmOok9qm
	 LdnTy/d8dUUh8F8z5IRfLXmqt4/7+P8iWjC2OsHQkEEU+tlXtZaxUqY6nHlcfPxoch2pe
	 n/At+s9gqOeXEXo1K0tPMfmyzOgwBA9OtB0b1SjyX7Svo9lZpatNMp5xt78CMMgjE28OZ
	 HLTQO+RL4ZZWoxbaNtELgrXB72fHjOwGHkxp/tCvlrIXUx77D1f/PiufsKtJQWZnrfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=NePjiF0+;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0769606A33C;
	Mon, 14 Dec 2026 05:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0769606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=NePjiF0+
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3dROW422241;
	Sun, 13 Dec 2026 21:39:59 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=A
	owOlMSrdhmGDAJhHIO1Cwm+KxmgAsKdScY6g7T4zHM=; b=NePjiF0+ZzZ/2Ztnp
	uYV4qxurqW9nM1Fqa81FY57TXrm1meHVIZ2ikVOjiLR+RP/InkAvbZTWUmR5IOXT
	zBckMsZ8l2cENDK/NnBzp85MwpEbUM2D+pd4pnUAJ0Y/JcEob4UUGjG2jU6IAgRZ
	zWrqAiRnLun0puvjdPUlqA2kLoN0pyN9Hs1w3oGuSlGb1GnpgerqRohTPGCcCpSO
	qJJf8jCRSnDqUcouo6tdyNLz3+aOGWQwzfTBt6uipvDnaKfM4c9j6OmWhuPkajgP
	yJ/6rMXleC8igcyRR65goUblEp3gVeoWougvnQmTvpu93w12LsIdG+G2kTLVkJ+M
	sVBoQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jhudcsv6c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 21:39:58 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 13 Dec 2026 21:39:58 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 13 Dec 2026 21:39:57 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id 6B68B3F7054;
	Sun, 13 Dec 2026 21:39:52 -0800 (PST)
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
Subject: [PATCH net 3/5] octeontx2-pf: do not free consumed XSK buffers twice
Date: Tue, 15 Dec 2026 05:08:06 +0530
Message-ID: <20261214233809.55946-4-nshettyj@marvell.com>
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
X-Authority-Analysis: v=2.4 cv=Dp/Da2/+ c=1 sm=1 tr=0 ts=6b1f812e cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=w8aqBhTF_XCNH52YBs0A:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-ORIG-GUID: CIRislCDl0xG2P2BROcXH4oZLD_J49Bi
X-Proofpoint-GUID: CIRislCDl0xG2P2BROcXH4oZLD_J49Bi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX9yuK0E/fdsZ5
 JB8swki2mZz+TDBtw9Bp/nOrDmDitDfP0m78a7gNg208i2sijmEMdc9iPHshmDp6vjKz2yxfSqx
 stPb4P/4L0J7vDSpJl8eXpFsolQgcZY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX94qoWfkDHxE2
 AxrN9iSBbXH3b6466uimhYAcbvxbYDy9UAeOmBazbM3lL6WK2sBnt9vewVMmKs+LgSXDWXE0gHD
 ooc2mMYj7aT0MNtAC0nOJ2N+W3kKWu1BOUdIBYvN8C2chgdjc1eARXLCwJB0FjM6m5EtGqmbXjA
 R1r++LXJYMx5YN+E/uCYoDMFYJZdCpv7F38age+0TusH/a8LwQKZwriQHb49GHLiKlJ8tYX+ju9
 olSXsP2eReUYXqPGQiCJVaXBTAFupU2cmImzsz1DbertCfXK+hZdrWi+v55dwEW9mbzjG5Is5qz
 CzJILCI4RbkN2a+BCSIQZQTkELgEc87/84cNSWPAlFl9H4w5ZfE9H5CpA15M76HciWp1t0CtPXQ
 LkgF5kiog8ocX/fMQHvYR90PwylKw7Nc/eJASAn5i9en5HMcawRoISQ5vf7tzadQq5+zrWB8bXY
 WUTAtHkHx9FKW65xNKQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01

From: Nitin Shetty J <nshettyj@marvell.com>

The RX buffers of a zero-copy RQ are tracked in pool->xdp[], used as a
stack. The RX handler pops a slot with --xdp_top without clearing it and
then frees the buffer or hands it to the socket. During teardown all
the buffers are freed based on xdp_cnt, so buffers that were already
consumed are freed a second time and corrupt the XSK pool.

Free only the slots below xdp_top and then reset xdp_top.

Fixes: efabce290151 ("octeontx2-pf: AF_XDP zero copy receive support")
Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
 drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
index fa0413b08f69..a8d484859536 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
@@ -1332,12 +1332,14 @@ void otx2_free_aura_ptr(struct otx2_nic *pfvf, int type)
 			iova = otx2_aura_allocptr(pfvf, pool_id);
 		}
 
-		for (idx = 0 ; idx < pool->xdp_cnt; idx++) {
+		for (idx = 0; idx < pool->xdp_top; idx++) {
 			if (!pool->xdp[idx])
 				continue;
 
 			xsk_buff_free(pool->xdp[idx]);
+			pool->xdp[idx] = NULL;
 		}
+		pool->xdp_top = 0;
 	}
 }
 
-- 
2.53.0

