Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797226816;
	b=bM8Ovui3FwPeneBc+Ut6J8/ByvuHLp1dekCpasZTAmSH8fwm9aQqXNTYmEFsdpb6QNH6
	 nJS4gO70xFCtGr9QZbpDPv+TqH523c1iTOug3N4ZQ+cEX6R/QZ1nEjHW5iGA7PO9oRNIm
	 VrDrzsfrXIxUY03mExYVrhFjYKvv/I2W53/tXpO2AA0+/tFOUH6PbL6/it9UL7R9Jrhfy
	 n8ftp6dVbq4ej5CFgxJFGnhT2Z8+wizh5v2K3ScsdR4+467O2c/rGiPcp43i9fB73AQ+s
	 Xzw9F/ueMNdzEKqEaUrShr50AU45sNZrgQOehKeLwOOZ0GFZTlPILJuSolTXamE8pBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226816;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=1aLKAFZ7zOgaTUUp3wLQqHzRimUSr4Vgb6aYeKKyoA8=;
	b=Tr3tAD+M5NVOIOMpNrRURWH4ky/t/BtK5XNeFCkLcvPAVspiIJKhJdLkDLFBXjVJcfhQ
	 YLvqxgEx2hVf8QffwJL9rg5htK0Q+axAj3fMZ4MHIEsmK52ltDYwLoX8dY0F1ghZ22Oai
	 VCevbHjhAaP5l9zht+nwRBhMpEu4nLxFS1Hny833bp9xYbzW7/DjVui1hYJboscabKIyq
	 5zUvZNsj7s64CzLxUZxvKExweCX2HKQPRjoQYTOm0I4ZOyMZBY+KSysFUyv7AHBekA3aV
	 BtoIFCAjhtywv7mUqeOoFJPXhsHw52iVapiUvh4kq17QeNrgNlG6u6m1bO98yW1I0ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=fFTlGzRx;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0b-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01320606A329;
	Mon, 14 Dec 2026 05:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01320606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=fFTlGzRx
Received: from pps.filterd (m0045849.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE3djJQ1623859;
	Sun, 13 Dec 2026 21:40:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=1
	aLKAFZ7zOgaTUUp3wLQqHzRimUSr4Vgb6aYeKKyoA8=; b=fFTlGzRx/5f0dE0rx
	k4f4G1ZMfba+4c34N2vdK6s31HwDlxTo2h/1CjiL+yt9gNXhHcARopXFqGprljdW
	/gskuhHnTHIORmhMZmhD/0959NuLo/r5vieS8tntbSH2OPommvxMP33901iBvpem
	ly/+/JE31+JL6LNXE0ZZ3tsQnpSlKT4pZEJ91vNjhhQXArZxO4308/EcoGpiFBTH
	rO63JV/4Wx7+wbrkHFw6jVmO4f1ZqBkC6ZAuLlynpsEII/N4c6YF2FB5M/3gbl95
	uyhsrGBGJhjPK5kBHJxC+vCKQbVBaKMwf3q7fYhq69zjhcL9QTajO02UeWIPHFEL
	3IBwQ==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jh4gqmea3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 21:40:04 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 13 Dec 2026 21:40:03 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 13 Dec 2026 21:40:03 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id 540723F7054;
	Sun, 13 Dec 2026 21:39:59 -0800 (PST)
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
        Paolo Abeni <pabeni@redhat.com>, "Suman
 Ghosh" <sumang@marvell.com>
Subject: [PATCH net 4/5] octeontx2-pf: size the RQ buffers to the XSK frame for zero-copy queues
Date: Tue, 15 Dec 2026 05:08:07 +0530
Message-ID: <20261214233809.55946-5-nshettyj@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX1EQe7TRqeH+D
 cKJNc+UzqzJeuEf8c58M0YJPP23Ql7FuSKQY43xtBHPFjRXeNNz1RdFgjVgCAhgOgQGBnX4OACq
 BG/2YK1mYeaGx92iIB2t+Yk5wgPQvCeJCAO1Jj3h/wz+LM6MQg8GcRSZjOjQIpeDXqYFRps4bcF
 KzvaUWIf3OkdQFGxlGfgk4Stq7dJ0ALib6WDmWzOm8JcNHq2w/MW57V8WiP+2Jr6cDsmMjT5Orz
 HgAATJ58LfmEEAq9EtPeoahf4PRbcuaakQ4L3pP0Z92049l/Qildat/boji9aWiXj+VL7DsgRXu
 /oH4Vk7SoHmcUcPtyksk+546kN/jKWANK0Jt5ST/cHiJgKNx78gmrJUpExVjKCRT1DL0Z3ZrNwh
 iWssmTC2TlRAWnOZvnFzvSmLkQLUqChEh1TGn527hOZo+NmU/c+252cdISn9Z/LEbalDEniXlJP
 THx95XktVowxUIsKtoQ==
X-Proofpoint-ORIG-GUID: b1mX6ZML9aS9mr5R_NyQXUEeNcXKDAga
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyMiBTYWx0ZWRfX3bUOE0fgyspV
 6B+pg3CJQ/vFmvBxRj00MttaSdkxky9GKHVkGoPTNsS2SUZ6vze0w+4ZpWSDYI+PqtAil2AT0/p
 fLtqUjoggvxbwlfUFCtAAT3CaISTxk4=
X-Proofpoint-GUID: b1mX6ZML9aS9mr5R_NyQXUEeNcXKDAga
X-Authority-Analysis: v=2.4 cv=IcwSymqa c=1 sm=1 tr=0 ts=6b1f8134 cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=EAYMVhzMl8SCOHhVQcBL:22 a=M5GUcnROAAAA:8 a=b1lWH-heOiPoS6FK1_IA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01

From: Nitin Shetty J <nshettyj@marvell.com>

The RQ buffer size is programmed from the page pool buffer size for
every RQ. For a zero-copy RQ the buffers come from the UMEM, and the
usable frame (the chunk size minus the XDP and UMEM headroom) can be
smaller than that. With the default 2048 byte receive buffer the NIX is
told that 1920 bytes are available, while a 2048 byte chunk leaves 1792
bytes, and less with a larger UMEM headroom. A frame longer than the
real frame is then written past the end of the chunk, into the next
UMEM chunk.

Use the frame size returned by xsk_pool_get_rx_frame_size() for queues
that have an XSK pool. lpb_sizem1 is a 12 bit field, so clamp the value
to the field maximum, as a large chunk size would otherwise wrap it.

Fixes: efabce290151 ("octeontx2-pf: AF_XDP zero copy receive support")
Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
 .../net/ethernet/marvell/octeontx2/nic/otx2_common.c  | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
index a8d484859536..b476c8679265 100644
--- a/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
+++ b/drivers/net/ethernet/marvell/octeontx2/nic/otx2_common.c
@@ -887,9 +887,18 @@ void otx2_sqb_flush(struct otx2_nic *pfvf)
 
 int otx2_rq_init(struct otx2_nic *pfvf, u16 qidx, u16 lpb_aura)
 {
+	u32 lpb_sizem1 = (DMA_BUFFER_LEN(pfvf->rbsize) / 8) - 1;
+	struct otx2_pool *pool = &pfvf->qset.pool[lpb_aura];
 	struct otx2_qset *qset = &pfvf->qset;
 	struct nix_aq_enq_req *aq;
 
+	if (pool->xsk_pool) {
+		u32 frame_sizem1 = xsk_pool_get_rx_frame_size(pool->xsk_pool) / 8 - 1;
+
+		/* lpb_sizem1 is a 12 bit field */
+		lpb_sizem1 = min_t(u32, frame_sizem1, GENMASK(11, 0));
+	}
+
 	/* Get memory to put this msg */
 	aq = otx2_mbox_alloc_msg_nix_aq_enq(&pfvf->mbox);
 	if (!aq)
@@ -899,7 +908,7 @@ int otx2_rq_init(struct otx2_nic *pfvf, u16 qidx, u16 lpb_aura)
 	aq->rq.ena = 1;
 	aq->rq.pb_caching = 1;
 	aq->rq.lpb_aura = lpb_aura; /* Use large packet buffer aura */
-	aq->rq.lpb_sizem1 = (DMA_BUFFER_LEN(pfvf->rbsize) / 8) - 1;
+	aq->rq.lpb_sizem1 = lpb_sizem1;
 	aq->rq.xqe_imm_size = 0; /* Copying of packet to CQE not needed */
 	aq->rq.flow_tagw = 32; /* Copy full 32bit flow_tag to CQE header */
 	aq->rq.qint_idx = 0;
-- 
2.53.0

