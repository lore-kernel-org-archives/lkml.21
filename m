Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918868;
	b=EpY8kgO4ZznXhIccRZCzdjrL2G7W83L7D2cZVUTKe8G6XPwzhqHG0h5E3A9tzHhh/ZWt
	 8z3SIkX8GtzgNfABDAO8dX3zg62iRKZsogpIXDFbOM4A2NowArHeeeU+IDdK2ol4l4gTJ
	 p4vj8lLvz9FKCsTeirxRxJzfgkhYLhGHANJUqoFQi+UCPhOw9/4viqQg4Roj+ZpYjAp4K
	 ahmS8V374iBt6Z/UrnEA1p33tU0Yw10tFiNoPmYJJY+IK+GMMXUAWhTmkGfXyRb/R0/pP
	 d8tFVx4RD8QijGXfL4ZgWMMZHYnV39+UkMkvLZNdqhOxGR/nMHajRy5p/spvEaFHpCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918868;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=7Nh4oFstNBZeWv7L0HCkp0yo9apgjUtcnwH3pJyxokg=;
	b=MH+uUhVespCsEmcNV1LugtbSWvoTEfTxS7cCXzcHTJkeCLRoOWitPQ9S+NtrtKOWqepp
	 AVTv4N2T7gxPbMbOd9XqsuYpx4vzQ96K3zNlMlep9hgQmaE7yijalUU4xgzTGXMqk+g6e
	 +fIln779W/MIBy1nLxbYxFyE7Axk2+CqNn0q8yeSbGqwBuPWIAB1BexEJb2O3SAS5jopm
	 LljpkowbCv3aa6K12lRBGX3INlUPKUBKt4i1n+V9bLQXEF9rQgej+7nHGhsELiEVJJmaL
	 kqbISgZCuoAW1VUnH7XxZg0oXT7+iCWKQ/Sh4hCIH+QnsWc+CIu67pM4g57NUoLHw/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=lLYUf4ir;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EEE606A689;
	Thu, 10 Dec 2026 16:07:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59EEE606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=lLYUf4ir
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAFcZH009336;
	Thu, 10 Dec 2026 08:07:42 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=7
	Nh4oFstNBZeWv7L0HCkp0yo9apgjUtcnwH3pJyxokg=; b=lLYUf4irWu3aZdGvp
	OiO6AwL19iG/c32oj5cYpt/LHfoQmfDO+Q16K1zX1tHA7Eoz7IKfN4FB0GtleaZD
	wCarJjewBTTNElnXllNzk4occztbE98Gjd8ZOvs0YmX4ti3xUFADx44ti+D8+T4X
	VSJ0uPLzW/1iaUAWireHjksWTjEvzHIIwpNNi4KCRTJqljgWOC8wgFIHu/PH2TdN
	V49mcPJNvsYmKzD7BHA87U56aiebS+Y0v+CJJXmhVpcQ6Hx+heN9UF6EucoK04Oo
	U4eu/fzN7W78Pe8P01nW+2KEwarHGl3b9HNozEculEPYuhQClPVYH5wq6I9LxxpI
	66NNw==
Received: from dc5-exch05.marvell.com ([199.233.59.128])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jft5usd0v-6
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:07:41 -0800 (PST)
Received: from DC5-EXCH05.marvell.com (10.69.176.209) by
 DC5-EXCH05.marvell.com (10.69.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 08:07:34 -0800
Received: from maili.marvell.com (10.69.176.80) by DC5-EXCH05.marvell.com
 (10.69.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 08:07:34 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id C45B93F70BB;
	Thu, 10 Dec 2026 08:07:30 -0800 (PST)
From: <nshettyj@marvell.com>
To: <netdev@vger.kernel.org>, <linux-kernel@vger.kernel.org>
CC: Rakesh Kudurumalla <rkudurumalla@marvell.com>,
        Nitin Shetty J
	<nshettyj@marvell.com>,
        Sunil Goutham <sgoutham@marvell.com>,
        "Ratheesh
 Kannoth" <rkannoth@marvell.com>,
        Geetha sowjanya <gakula@marvell.com>,
        Subbaraya Sundeep <sbhatta@marvell.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH net v6 3/4] octeontx2-af: Validate channel range in NIX backpressure requests
Date: Thu, 10 Dec 2026 21:37:10 +0530
Message-ID: <20261210160712.2112829-4-nshettyj@marvell.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210160712.2112829-1-nshettyj@marvell.com>
References: <20261210160712.2112829-1-nshettyj@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfX4blaqy+13x59
 50s/LOECmDKDh6JbhfujsavBJmpFPxU8PpJ7uWBjxjOswCvYY6kdTZ/Ls/gEWgUjRwmeGjgkZkz
 7HJ+O9hGvfezNhLW123uEXUlw92DbmeN5qPA1plkcXNuyEeq7NRG2WiTahKHIjbvHunIPcrA8Wv
 k9vqq+1l+DIww+2VxWvPmPET8C0ooDGsVhPgkNKoQMAMnUpTiKE5r0hN/8DvwPfgwPP/YorPUQo
 cFuWJNLC4pgrSLTaExNGfUbSZ4EzKenp0LdGgaXkwPiyHgP2xUi+F8INYQ6OF95QoMVWiteM6zH
 NWkbvHDI6Ulho0HZZ4poIP//QJFOpvY+y+YYRXhGQDBEf8C75FAQ4FOXCHJKWpyKMecMDBpYXH6
 xGsvCDS6HXHFAAKrmREguT9IMi7HoU1iguA31kZlkGYGMuj9VGd1zp4trBo62XOAXvKC/NNarHM
 pjAvRZaPQUbhB7kQvyg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfXzOI9E8Ax60OA
 GRu4TuwB0W1ksPVMg4d2o4FeUTW+RWsSHOSQCfzUFlS4wwdBNZT4pgr95ZdaNQ+4Gmi9L7l23Km
 aLgLn45y2Vjp3HMToLxcMpif9nLW+do=
X-Proofpoint-GUID: 1jitD-AMo4QNu1EawJuGWpjTIFXuRK4u
X-Proofpoint-ORIG-GUID: 1jitD-AMo4QNu1EawJuGWpjTIFXuRK4u
X-Authority-Analysis: v=2.4 cv=RpdQvymK c=1 sm=1 tr=0 ts=6b1ace4d cx=c_pps
 a=rEv8fa4AjpPjGxpoe8rlIQ==:117 a=rEv8fa4AjpPjGxpoe8rlIQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=M5GUcnROAAAA:8 a=DHHzEDI1v1bOBBBNjGkA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

From: Rakesh Kudurumalla <rkudurumalla@marvell.com>

nix_bp_enable() and nix_bp_disable() accept chan_base and chan_cnt from
the mailbox request but do not reliably check them against the channels
the function owns. LBK had no such check, SDP was only checked against
sdp_bpid_cnt and nix_bp_disable() did not validate the range at all, so
a function could program or clear NIX_AF_RX_CHANX_CFG for channels that
belong to another function.

Reject requests whose channels fall outside the function's RX channels
(NIX_BPIDS_PER_LMAC for CGX, rx_chan_cnt otherwise), in both
nix_bp_enable() and nix_bp_disable(). The check is done before any BPID
is allocated or any register is touched. For CGX it duplicates the
check already done in rvu_nix_get_bpid(), which is kept as it also
covers the SDP range.

Requests that used to succeed with an out-of-range channel are now
rejected with NIX_AF_ERR_INVALID_BPID_REQ.

Fixes: 27150bc4286c ("octeontx2-af: Interface backpressure configuration")
Signed-off-by: Rakesh Kudurumalla <rkudurumalla@marvell.com>
Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
 .../net/ethernet/marvell/octeontx2/af/rvu_nix.c  | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
index 7d5d090df80a..153a41ce791c 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
@@ -630,6 +630,14 @@ static int nix_bp_disable(struct rvu *rvu,
 		return err;
 
 	bp = &nix_hw->bp;
+	/* CGX may use up to NIX_BPIDS_PER_LMAC channels (PFC) */
+	if (type == NIX_INTF_TYPE_CGX) {
+		if ((u32)req->chan_base + req->chan_cnt > NIX_BPIDS_PER_LMAC)
+			return NIX_AF_ERR_INVALID_BPID_REQ;
+	} else if ((u32)req->chan_base + req->chan_cnt > pfvf->rx_chan_cnt) {
+		return NIX_AF_ERR_INVALID_BPID_REQ;
+	}
+
 	chan_base = pfvf->rx_chan_base + req->chan_base;
 	for (i = 0; i < req->chan_cnt; i++) {
 		chan = chan_base + i;
@@ -781,6 +789,14 @@ static int nix_bp_enable(struct rvu *rvu,
 	if (err)
 		return err;
 
+	/* CGX may use up to NIX_BPIDS_PER_LMAC channels (PFC) */
+	if (type == NIX_INTF_TYPE_CGX) {
+		if ((u32)req->chan_base + req->chan_cnt > NIX_BPIDS_PER_LMAC)
+			return NIX_AF_ERR_INVALID_BPID_REQ;
+	} else if ((u32)req->chan_base + req->chan_cnt > pfvf->rx_chan_cnt) {
+		return NIX_AF_ERR_INVALID_BPID_REQ;
+	}
+
 	bpid_base = rvu_nix_get_bpid(rvu, req, type, chan_id);
 	chan_base = pfvf->rx_chan_base + req->chan_base;
 	bpid = bpid_base;
-- 
2.53.0

