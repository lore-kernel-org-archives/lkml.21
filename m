Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918873;
	b=eHB75UpOvNuWPK5ZV+CI9LuvrVfrD5PHCf939DyrpA9k+waS//PeW84HgGfUEjPhu7Ju
	 4NpvxOPt0F0huVF5Olc+kWPkGchgDyHbAcSrJCMSgyiMxlkMfzzQgiYSWMnnN5XSeTnal
	 7tJ+Y4mPJxXCTqQ3V03Hri8Dan68iNB6E1UXt0+0RB5mSon/WelfdVAYu6sDlbUDGwli5
	 /XycJ7ZbLZcRsX+YaE/P/MmiPVfHIqgNBcdL/5u6ZBT8ZN2fP8iDeTCKuDzpXayAr8p+o
	 R36vPUMDx5KEtLItNdZw/Gc6nHZPROR0lwU3ymuze8ErsQQ1vRzCv51KSw/y9aPNA6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918873;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=c+D/Gv/82LBHGhQ+jDhdGkyqrmLGnbXCde4d3aP/jqc=;
	b=byNhtiEDwAkESDe6IW8ze1PQySeN60DsbaJbw/v5fZtS1F0cf7OVuSqJkEVA14IUe9T7
	 A5KJ6Nz21FfDW/xHC09kb0l1H4NJvB+W8WWj6e8BI9bQv8oPd/HO3JEeS9vnCr0WQ3JVx
	 SBKhki7rkmTDtQU6BIfsEOyUTGEIeSII2WBXT3xtLuOpyFTqMXYG6yz5TFKTXCqPN1GTU
	 QcAMp+Bz7dDLI+JmMUfiPXdrnb/vheYGFDX8vsyuns6NdiZ9vLj4SL3Lj8h1+wBsWcHw6
	 2YEoywdjI0zhnX2fCyuDjgsbADRTw98qQEXb3ub5Uq5ZmjC7yGPhy2jNu5MmJGhphDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=UjxH2q3v;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A391606A33F;
	Thu, 10 Dec 2026 16:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A391606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=UjxH2q3v
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAFr7h009814;
	Thu, 10 Dec 2026 08:07:46 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=c
	+D/Gv/82LBHGhQ+jDhdGkyqrmLGnbXCde4d3aP/jqc=; b=UjxH2q3vov79fh09x
	vz3EDDLV/wvNhiVrmr4IvHbE/uA0E3HvTOM381DIoTS56qdtGBWCxjt/ukh7TLwp
	F8TUImsfXmY3VFloDtMP9Nga4Uq60+BWkkxlpNogYugKAy5FWi/StlqEBn+P85JS
	KnI40aPr+EFHfYGRRDnoXR6shXKWizvcqU0yvGt5FRxOSm+AAXIjWi/UylOGDTWd
	vKeVtpP4m5w790daveWl+utYQFIR4J3zMVv0U7UJjWgDVZ5q6uu6b42OTo0c6SRo
	1vc32fov81rGYZGFyWOD7MYp88ztBh2xJLx1Iix+RPhO+T/YAZKfWChok3T1OX1M
	C7eNA==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jft5usd1s-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 10 Dec 2026 08:07:46 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Thu, 10 Dec 2026 08:07:41 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Thu, 10 Dec 2026 08:07:41 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id D2FA93F70BB;
	Thu, 10 Dec 2026 08:07:36 -0800 (PST)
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
        Paolo Abeni <pabeni@redhat.com>, "Simon
 Horman" <horms@kernel.org>
Subject: [PATCH net v6 4/4] octeontx2-af: Fix BPID allocation and release in NIX backpressure
Date: Thu, 10 Dec 2026 21:37:11 +0530
Message-ID: <20261210160712.2112829-5-nshettyj@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfXxEZ2TZGtlcR3
 UOngEprXNWRguM4LHN25FYw+ETajWr++Ep0k+0bXiT+/XVZhnNMCcCWnSz2+1eZ9+LcxJP5/+vX
 O0UAM+DF56439uw+fp3bNHytTl0UFe4x63vWA6vaixav9qsycb3Am77AHGWCQRNq+ZZy0fvIDd5
 +O47VOsL8sLADfr6pXilzKPPz3qXsG5x1SwDizmdtsvB/j7/6aupDWHDkEOf0IAQgfD+ZriCIiN
 TVsi7/KaicC+7ztr0/ggebSzte5COdl8ahyFRXW4UMeHCw1E8Sd6FyarVKQQjJaDqTkPYKse7/8
 Gcc0O50ImQg7dmeS/KxZH8W6U41ofrBQ4NubaCJ9h0P3IRV/+5wMq9hJ/NEnH6vfAlcrLhCwQDU
 lXwyq6lTAg4/U0XEZIhHj7dwycevvumO0hfWte+M79isLpcGbBe/VLS+DDU2Zv/McokeWu+HMpB
 y61j726880nFJMTNfpg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2NCBTYWx0ZWRfXxIJKYuiXmFzO
 acFXbZogPOijtCD2iXIMWEn+DRAcWjvc0eRS+HVfaJTk+BsbVJYVpexHgwyzTFujAVfgN/o/prN
 /g4xfSXPtQB1IEdr/awdc4Y9a1n99wI=
X-Proofpoint-GUID: O7eQeIXzv5IXurvKlZIYzOirC0WsAW-b
X-Proofpoint-ORIG-GUID: O7eQeIXzv5IXurvKlZIYzOirC0WsAW-b
X-Authority-Analysis: v=2.4 cv=RpdQvymK c=1 sm=1 tr=0 ts=6b1ace52 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=M5GUcnROAAAA:8 a=mDpKtJPQsEn9sXuKtk4A:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01

From: Rakesh Kudurumalla <rkudurumalla@marvell.com>

For LBK interfaces, rvu_nix_get_bpid() allocates a BPID from the free
pool on every call. nix_bp_enable() called it once before the channel
loop and then again after programming each channel, including the last
one, so every NIX_BP_ENABLE request leaked one BPID whose result was
never used.

Fix the leak by allocating one BPID per programmed channel. Also fix
these related problems in nix_bp_enable() and nix_bp_disable():

- In nix_bp_enable(), allocate the BPIDs up front, before touching any
  channel register. If an allocation fails, release the LBK BPIDs
  obtained so far and return, leaving the channels unmodified.
- Report the BPID actually programmed for each channel in the
  response instead of deriving it from the first channel's BPID. LBK
  BPIDs come from a shared pool and need not be contiguous.
- In nix_bp_disable(), release only the BPID read back from the
  channel. Release it only if backpressure was enabled on the channel
  (BIT(16) set in NIX_AF_RX_CHANX_CFG), the BPID lies in the LBK free
  pool and it is owned by the requesting pcifunc. Previously a BPID
  below free_pool_base (e.g. the reset value 0) caused an out-of-bounds
  __clear_bit() that an LBK VF could trigger, a redundant disable could
  free a BPID still in use by another channel, and fn_map/ref_cnt were
  cleared for every BPID owned by the function, including those still
  programmed on other channels.
- Snapshot chan_base, chan_cnt and bpid_per_chan once with READ_ONCE()
  so the same values are used for validation, allocation and
  programming, even if the mailbox request changes underneath.
- In nix_bp_enable(), treat a request with chan_cnt == 0 as a
  successful no-op that allocates nothing, as SDP VFs can legitimately
  have 0 rings. Such a request returns before the NIX block lookup and
  range check.

The per-channel release logic is factored into nix_bp_free_lbk_bpid()
and nix_bp_chan_disable(). rvu_nix_get_bpid() now takes pcifunc and the
snapshotted request values instead of the request pointer. The BPIDs
are kept in an on-stack array of NIX_MAX_BPID_CHAN entries, which is
large enough for any u8 chan_cnt.

Fixes: d6212d2e41a0 ("octeontx2-af: Create BPIDs free pool")
Signed-off-by: Rakesh Kudurumalla <rkudurumalla@marvell.com>
Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
 .../ethernet/marvell/octeontx2/af/rvu_nix.c   | 162 +++++++++++-------
 1 file changed, 103 insertions(+), 59 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
index 153a41ce791c..0f74f114feb4 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
@@ -19,8 +19,9 @@
 #include "cn20k/npc.h"
 
 static void nix_free_tx_vtag_entries(struct rvu *rvu, u16 pcifunc);
-static int rvu_nix_get_bpid(struct rvu *rvu, struct nix_bp_cfg_req *req,
-			    int type, int chan_id);
+static int rvu_nix_get_bpid(struct rvu *rvu, u16 pcifunc, int type,
+			    u16 req_base, u8 req_cnt, u8 bpid_per_chan,
+			    int chan_id);
 static int nix_update_mce_rule(struct rvu *rvu, u16 pcifunc,
 			       int type, bool add);
 static int nix_setup_ipolicers(struct rvu *rvu,
@@ -599,20 +600,61 @@ static u16 nix_get_channel(u16 chan, bool cpt_link)
 	return cpt_link ? chan | BIT(11) : chan;
 }
 
+static void nix_bp_free_lbk_bpid(struct rvu *rvu, struct nix_bp *bp,
+				 u16 bpid, u16 pcifunc)
+{
+	int idx;
+
+	if (bpid < bp->free_pool_base ||
+	    bpid >= bp->free_pool_base + bp->bpids.max)
+		return;
+
+	idx = bpid - bp->free_pool_base;
+
+	/* Only release the bpid if it is owned by this function. */
+	mutex_lock(&rvu->rsrc_lock);
+	if (bp->fn_map[idx] == pcifunc) {
+		rvu_free_rsrc(&bp->bpids, idx);
+		bp->fn_map[idx] = 0;
+		bp->ref_cnt[idx] = 0;
+	}
+	mutex_unlock(&rvu->rsrc_lock);
+}
+
+static void nix_bp_chan_disable(struct rvu *rvu, struct nix_bp *bp,
+				int blkaddr, u16 chan, bool cpt_link,
+				int type, u16 pcifunc)
+{
+	u16 chan_v = nix_get_channel(chan, cpt_link);
+	u64 cfg;
+
+	cfg = rvu_read64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v));
+	rvu_write64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v),
+		    cfg & ~BIT_ULL(16));
+
+	if (type != NIX_INTF_TYPE_LBK || !(cfg & BIT_ULL(16)))
+		return;
+
+	nix_bp_free_lbk_bpid(rvu, bp, cfg & GENMASK_ULL(8, 0), pcifunc);
+}
+
 static int nix_bp_disable(struct rvu *rvu,
 			  struct nix_bp_cfg_req *req,
 			  struct msg_rsp *rsp, bool cpt_link)
 {
 	u16 pcifunc = req->hdr.pcifunc;
 	int blkaddr, pf, type, err;
-	u16 chan_base, chan, bpid;
 	struct rvu_pfvf *pfvf;
 	struct nix_hw *nix_hw;
 	struct nix_bp *bp;
-	u16 chan_v;
-	u64 cfg;
+	u16 chan_base;
+	u16 req_base;
+	u8 req_cnt;
 	int i;
 
+	req_base = READ_ONCE(req->chan_base);
+	req_cnt = READ_ONCE(req->chan_cnt);
+
 	pf = rvu_get_pf(rvu->pdev, pcifunc);
 	type = is_lbk_vf(rvu, pcifunc) ? NIX_INTF_TYPE_LBK : NIX_INTF_TYPE_CGX;
 	if (!is_pf_cgxmapped(rvu, pf) && type != NIX_INTF_TYPE_LBK)
@@ -630,35 +672,19 @@ static int nix_bp_disable(struct rvu *rvu,
 		return err;
 
 	bp = &nix_hw->bp;
+
 	/* CGX may use up to NIX_BPIDS_PER_LMAC channels (PFC) */
 	if (type == NIX_INTF_TYPE_CGX) {
-		if ((u32)req->chan_base + req->chan_cnt > NIX_BPIDS_PER_LMAC)
+		if ((u32)req_base + req_cnt > NIX_BPIDS_PER_LMAC)
 			return NIX_AF_ERR_INVALID_BPID_REQ;
-	} else if ((u32)req->chan_base + req->chan_cnt > pfvf->rx_chan_cnt) {
+	} else if ((u32)req_base + req_cnt > pfvf->rx_chan_cnt) {
 		return NIX_AF_ERR_INVALID_BPID_REQ;
 	}
 
-	chan_base = pfvf->rx_chan_base + req->chan_base;
-	for (i = 0; i < req->chan_cnt; i++) {
-		chan = chan_base + i;
-		chan_v = nix_get_channel(chan, cpt_link);
-		cfg = rvu_read64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v));
-		rvu_write64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v),
-			    cfg & ~BIT_ULL(16));
-
-		if (type == NIX_INTF_TYPE_LBK) {
-			bpid = cfg & GENMASK(8, 0);
-			mutex_lock(&rvu->rsrc_lock);
-			rvu_free_rsrc(&bp->bpids, bpid - bp->free_pool_base);
-			for (bpid = 0; bpid < bp->bpids.max; bpid++) {
-				if (bp->fn_map[bpid] == pcifunc) {
-					bp->fn_map[bpid] = 0;
-					bp->ref_cnt[bpid] = 0;
-				}
-			}
-			mutex_unlock(&rvu->rsrc_lock);
-		}
-	}
+	chan_base = pfvf->rx_chan_base + req_base;
+	for (i = 0; i < req_cnt; i++)
+		nix_bp_chan_disable(rvu, bp, blkaddr, chan_base + i, cpt_link,
+				    type, pcifunc);
 	return 0;
 }
 
@@ -676,8 +702,9 @@ int rvu_mbox_handler_nix_cpt_bp_disable(struct rvu *rvu,
 	return nix_bp_disable(rvu, req, rsp, true);
 }
 
-static int rvu_nix_get_bpid(struct rvu *rvu, struct nix_bp_cfg_req *req,
-			    int type, int chan_id)
+static int rvu_nix_get_bpid(struct rvu *rvu, u16 pcifunc, int type,
+			    u16 req_base, u8 req_cnt, u8 bpid_per_chan,
+			    int chan_id)
 {
 	int bpid, blkaddr, sdp_chan_base, err;
 	struct rvu_hwinfo *hw = rvu->hw;
@@ -686,9 +713,9 @@ static int rvu_nix_get_bpid(struct rvu *rvu, struct nix_bp_cfg_req *req,
 	u8 cgx_id, lmac_id;
 	struct nix_bp *bp;
 
-	pfvf = rvu_get_pfvf(rvu, req->hdr.pcifunc);
+	pfvf = rvu_get_pfvf(rvu, pcifunc);
 
-	err = nix_get_struct_ptrs(rvu, req->hdr.pcifunc, &nix_hw, &blkaddr);
+	err = nix_get_struct_ptrs(rvu, pcifunc, &nix_hw, &blkaddr);
 	if (err)
 		return err;
 
@@ -706,14 +733,14 @@ static int rvu_nix_get_bpid(struct rvu *rvu, struct nix_bp_cfg_req *req,
 	 */
 	switch (type) {
 	case NIX_INTF_TYPE_CGX:
-		if ((req->chan_base + req->chan_cnt) > NIX_BPIDS_PER_LMAC)
+		if ((req_base + req_cnt) > NIX_BPIDS_PER_LMAC)
 			return NIX_AF_ERR_INVALID_BPID_REQ;
 		rvu_get_cgx_lmac_id(pfvf->cgx_lmac, &cgx_id, &lmac_id);
 		/* Assign bpid based on cgx, lmac and chan id */
 		bpid = (cgx_id * hw->lmac_per_cgx * NIX_BPIDS_PER_LMAC) +
-			(lmac_id * NIX_BPIDS_PER_LMAC) + req->chan_base;
+			(lmac_id * NIX_BPIDS_PER_LMAC) + req_base;
 
-		if (req->bpid_per_chan)
+		if (bpid_per_chan)
 			bpid += chan_id;
 		if (bpid > bp->cgx_bpid_cnt)
 			return NIX_AF_ERR_INVALID_BPID;
@@ -727,13 +754,13 @@ static int rvu_nix_get_bpid(struct rvu *rvu, struct nix_bp_cfg_req *req,
 			mutex_unlock(&rvu->rsrc_lock);
 			return NIX_AF_ERR_INVALID_BPID;
 		}
-		bp->fn_map[bpid] = req->hdr.pcifunc;
+		bp->fn_map[bpid] = pcifunc;
 		bp->ref_cnt[bpid]++;
 		bpid += bp->free_pool_base;
 		mutex_unlock(&rvu->rsrc_lock);
 		break;
 	case NIX_INTF_TYPE_SDP:
-		if ((req->chan_base + req->chan_cnt) > bp->sdp_bpid_cnt)
+		if ((req_base + req_cnt) > bp->sdp_bpid_cnt)
 			return NIX_AF_ERR_INVALID_BPID_REQ;
 
 		/* Handle usecase of 2 SDP blocks */
@@ -742,8 +769,8 @@ static int rvu_nix_get_bpid(struct rvu *rvu, struct nix_bp_cfg_req *req,
 		else
 			sdp_chan_base = pfvf->rx_chan_base - hw->sdp_chan_base;
 
-		bpid = bp->cgx_bpid_cnt + req->chan_base + sdp_chan_base;
-		if (req->bpid_per_chan)
+		bpid = bp->cgx_bpid_cnt + req_base + sdp_chan_base;
+		if (bpid_per_chan)
 			bpid += chan_id;
 
 		if (bpid > (bp->cgx_bpid_cnt + bp->sdp_bpid_cnt))
@@ -760,17 +787,26 @@ static int nix_bp_enable(struct rvu *rvu,
 			 struct nix_bp_cfg_rsp *rsp,
 			 bool cpt_link)
 {
-	int blkaddr, pf, type, chan_id = 0;
 	u16 pcifunc = req->hdr.pcifunc;
+	u16 bpids[NIX_MAX_BPID_CHAN];
 	struct rvu_pfvf *pfvf;
 	struct nix_hw *nix_hw;
+	int blkaddr, pf, type;
 	u16 chan_base, chan;
-	s16 bpid, bpid_base;
+	struct nix_bp *bp;
+	u8 bpid_per_chan;
+	u16 req_base;
+	u8 req_cnt;
 	u16 chan_v;
+	s16 bpid;
 	u64 cfg;
 	int err;
 	int i;
 
+	req_base = READ_ONCE(req->chan_base);
+	req_cnt = READ_ONCE(req->chan_cnt);
+	bpid_per_chan = READ_ONCE(req->bpid_per_chan);
+
 	pf = rvu_get_pf(rvu->pdev, pcifunc);
 	type = is_lbk_vf(rvu, pcifunc) ? NIX_INTF_TYPE_LBK : NIX_INTF_TYPE_CGX;
 	if (is_sdp_pfvf(rvu, pcifunc))
@@ -784,48 +820,56 @@ static int nix_bp_enable(struct rvu *rvu,
 	if (cpt_link && !rvu->hw->cpt_links)
 		return 0;
 
+	if (!req_cnt) {
+		rsp->chan_cnt = 0;
+		return 0;
+	}
+
 	pfvf = rvu_get_pfvf(rvu, pcifunc);
 	err = nix_get_struct_ptrs(rvu, pcifunc, &nix_hw, &blkaddr);
 	if (err)
 		return err;
 
+	bp = &nix_hw->bp;
+
 	/* CGX may use up to NIX_BPIDS_PER_LMAC channels (PFC) */
 	if (type == NIX_INTF_TYPE_CGX) {
-		if ((u32)req->chan_base + req->chan_cnt > NIX_BPIDS_PER_LMAC)
+		if ((u32)req_base + req_cnt > NIX_BPIDS_PER_LMAC)
 			return NIX_AF_ERR_INVALID_BPID_REQ;
-	} else if ((u32)req->chan_base + req->chan_cnt > pfvf->rx_chan_cnt) {
+	} else if ((u32)req_base + req_cnt > pfvf->rx_chan_cnt) {
 		return NIX_AF_ERR_INVALID_BPID_REQ;
 	}
 
-	bpid_base = rvu_nix_get_bpid(rvu, req, type, chan_id);
-	chan_base = pfvf->rx_chan_base + req->chan_base;
-	bpid = bpid_base;
+	chan_base = pfvf->rx_chan_base + req_base;
 
-	for (i = 0; i < req->chan_cnt; i++) {
-		chan = chan_base + i;
+	for (i = 0; i < req_cnt; i++) {
+		bpid = rvu_nix_get_bpid(rvu, pcifunc, type, req_base, req_cnt,
+					bpid_per_chan, i);
 		if (bpid < 0) {
 			dev_warn(rvu->dev, "Fail to enable backpressure\n");
+			if (type == NIX_INTF_TYPE_LBK)
+				while (i--)
+					nix_bp_free_lbk_bpid(rvu, bp,
+							     bpids[i], pcifunc);
 			return -EINVAL;
 		}
 
+		bpids[i] = bpid & 0x3FF;
+		rsp->chan_bpid[i] = ((req_base + i) & 0x7F) << 10 |
+				    bpids[i];
+	}
+
+	for (i = 0; i < req_cnt; i++) {
+		chan = chan_base + i;
+		bpid = bpids[i];
 		chan_v = nix_get_channel(chan, cpt_link);
 
 		cfg = rvu_read64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v));
 		cfg &= ~GENMASK_ULL(8, 0);
 		rvu_write64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v),
 			    cfg | (bpid & GENMASK_ULL(8, 0)) | BIT_ULL(16));
-		chan_id++;
-		bpid = rvu_nix_get_bpid(rvu, req, type, chan_id);
-	}
-
-	for (chan = 0; chan < req->chan_cnt; chan++) {
-		/* Map channel and bpid assign to it */
-		rsp->chan_bpid[chan] = ((req->chan_base + chan) & 0x7F) << 10 |
-					(bpid_base & 0x3FF);
-		if (req->bpid_per_chan)
-			bpid_base++;
 	}
-	rsp->chan_cnt = req->chan_cnt;
+	rsp->chan_cnt = req_cnt;
 
 	return 0;
 }
-- 
2.53.0

