Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796615556;
	b=x7wGBle3YhBqIWFE1zTyeigOMCXpjQINmvzYJNu8AuWhDCUdVChAQu+Bni2XdCQ8+y4k
	 yiSYrsGHsSXssQfm2Yc/8qIPZbeilXQ+z00tCLr+MhL/+n/Hc0eYarH+MfQEl8U2BlLRg
	 ePXxE4VcWo2NZwNd6bOyt/NdpKRL9gWzJqOQcPq89wT24QeLnllwiBX4GoXNWVcqAsayH
	 Oq/wNMouk2jIfOLPjc+hkXGEomRzqryyPLDft3CpWfr7rA9Vlt2fpJ79S/1ycv4HENZXH
	 wLsK3xpunjqS3RnD2PbYXHkHNs+F9ooPS0fL5Cr9xSeeAu6U157TgNq5ctLE8T7Bg1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796615556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=ls+gS9ALkyagJhLqN8kvBWadAPJapOHuUzCrFIr+xvk=;
	b=yVwB0NmyB0oZsA6tI+ODXMsACzJAGpd3RgVAuOTBwRN1YRF6NgpBG8LVschrrgg4xAxv
	 sU5k9VBUPQHGZ2dGQ2DhiOuVxpUQLPe1GqHz7ANGjcunbiuc3ZGkuetPqWLMyC09ojD2u
	 v+ju5NxClWzLXqH13TTU2VR57A/wTCw6mLSl3U1fpjlqLn2fmp8M0wbfJ+bWh+ywf/QZZ
	 2yquOkA92NySORm1VP88LLiEKQWaKFzOkZx7YqMGxfvuWPG683NIwGhBsUIZcghvWobAq
	 t3c0sFVJbdXpVzXKNm3u3b/i1gjbCmirUTPltR/xHdl+1aHL569N8tt9LBSMXEy655Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=MIPMEvWj;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C2F606A31D;
	Mon,  7 Dec 2026 03:52:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34C2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=MIPMEvWj
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B73SATY2243970;
	Sun, 6 Dec 2026 19:52:14 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pfpt0220; bh=ls+gS9ALkyagJhLqN8kvBWa
	dAPJapOHuUzCrFIr+xvk=; b=MIPMEvWjWaRu4p5LdJmjDlGp47G7ogR7oTHORiz
	f509xPtQPZCkYgj54EhGIeLQgX40YT6B5xbDjNipoMQLwZBKHpYeSFx8pD69jXzv
	h4JO0tM1Ru+3b8te/XfjeAXcSo14UewGghsCVilVq9iPFM7wUww6onEYHESSh04U
	OdJXXCaYubiOD4muNa6zKbza+Y62qDpV9SwCRJGoXN4/+cRm+Tlkxg93Ybgm4N/g
	bMLMlhT4L5EFCt/i8KiCKE0fDvLqbhWcv9ygw4c6sLjABsKmLqXFXUmh3E1mb5fd
	qI1Dx1uPqvGYwj6Qf9+iIogaVy0BXxlft193ycWS4zEwsBQ==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jd48bsjrr-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 06 Dec 2026 19:52:14 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Sun, 6 Dec 2026 19:52:13 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Sun, 6 Dec 2026 19:52:13 -0800
Received: from nitinsj-apex-workbox.marvell.com (unknown [10.28.40.177])
	by maili.marvell.com (Postfix) with ESMTP id 2EBAD5B6927;
	Sun,  6 Dec 2026 19:52:08 -0800 (PST)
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
Subject: [PATCH net v5] octeontx2-af: Fix BPID leaks in NIX backpressure enable/disable
Date: Mon, 7 Dec 2026 09:22:20 +0530
Message-ID: <20261207035221.1170815-1-nshettyj@marvell.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-ORIG-GUID: FH4liJe6fHndAW8xDnPjUt_rX8ciUc6G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfXwbI1v90T9RA3
 HnPMFjfhu/B5cRSwKLsjl0zEcqKqUXP6ADkV5oA/Zimi/ymcPmu69++kzXFqffmQmPiZrhuKYHv
 5XQu0kQPODozVMGgF9fkWoell1obYGo=
X-Authority-Analysis: v=2.4 cv=DoDDa2/+ c=1 sm=1 tr=0 ts=6b162d6e cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=9R54UkLUAAAA:8 a=M5GUcnROAAAA:8
 a=bBTJ0andApo_sZp8WhsA:9 a=YTcpBFlVQWkNscrzJ_Dz:22 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-GUID: FH4liJe6fHndAW8xDnPjUt_rX8ciUc6G
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAwNyBTYWx0ZWRfX2wCvJ1UFIs3Y
 NSbWAIPbQQAduKTgH+MF7BYSP0OiyLaEzPl4u9snaVVS9cvi90owZxTAVFu5rk6++7453X2w9XT
 YCD0Fm7Azpoj/67VZFxFl/+1bkheIM26Fkrf8takAopmuapvoWH6xBbq3iW+w2noyyfPEhr8kbE
 Opa6UEL9Vzgb+Rfe+HVlSlGyHX4momwmZHmgKfmM1gX0FZkstxt+YHVNHhYbsgZRtokN7v0PhPW
 7kRGk66ORHizBb76WAlAmfymAFfmXgyAtlSL+O3U/Hkl4dYGe8eRaRDPbypE1dRVF2a2w9IoYBG
 eqkYC6N0n4FS4stxblSRJlpPCwvUz1oOaX/gJ1M5bHAO2vl7YLKcZVrzyH5Yntif3CCStfVdvIP
 LMAx+7ITMDBokueY4XoKGXk6b5cuUyHmPmkPw6jvyWh5kp7Afm/+w2K471ZJQUflU9QdGvpQ6FL
 PBmK4LUWUniRU5rFPNw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01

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
  channel, and only if it lies in the LBK free pool and is owned by
  the requesting pcifunc. Previously a BPID below free_pool_base
  (e.g. the reset value 0) caused an out-of-bounds __clear_bit() that
  an LBK VF could trigger, and fn_map/ref_cnt were cleared for every
  BPID owned by the function, so FLR could no longer reclaim the rest.
- Iterate over chan_cnt with a counter instead of a u16 channel
  number, which wrapped and never terminated when chan_base +
  chan_cnt went past 0xFFFF.
- Reject requests whose channels fall outside the function's RX
  channels (NIX_BPIDS_PER_LMAC for CGX, rx_chan_cnt otherwise), in both
  nix_bp_enable() and nix_bp_disable(). Previously LBK had no such
  check, SDP was only checked against sdp_bpid_cnt and nix_bp_disable()
  did not validate the range at all.
- Snapshot chan_base, chan_cnt and bpid_per_chan once with READ_ONCE()
  so the validated values are the ones used even if the mailbox request
  changes underneath.
- In nix_bp_enable(), look up the NIX block with nix_get_struct_ptrs()
  and fail the request if that lookup fails, instead of using the
  result of rvu_get_blkaddr() unchecked.
- Keep a request with chan_cnt == 0 a successful no-op that allocates
  nothing, as SDP VFs can legitimately have 0 rings.

The per-channel release logic is factored into nix_bp_free_lbk_bpid()
and nix_bp_chan_disable(). rvu_nix_get_bpid() now takes pcifunc and the
snapshotted request values instead of the request pointer.

Fixes: d6212d2e41a0 ("octeontx2-af: Create BPIDs free pool")
Signed-off-by: Rakesh Kudurumalla <rkudurumalla@marvell.com>
Signed-off-by: Nitin Shetty J <nshettyj@marvell.com>
---
The original issue of calling rvu_nix_get_bpid() after the last channel
is programmed was found during internal code review. The other code
changes in the patch were added to address Sashiko AI review comments.
the code changes are validated on CN10K silicon.

Changes in v5:
- Address Sashiko AI review comments on
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261119085434.2598197-1-nshettyj%40marvell.com
- Keep allocated BPIDs in a local array in nix_bp_enable() and never
  read them back from the shared mailbox response
- Snapshot chan_base, chan_cnt and bpid_per_chan once with READ_ONCE()
  in nix_bp_enable() and nix_bp_disable() so validated values are the
  ones used
- Pass pcifunc and the snapshotted values to rvu_nix_get_bpid() instead
  of the request pointer, so it doesn't read the mailbox again
- updated commit message

Changes in v4:
- Address Sashiko AI review comments on v3:
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260928065718.3378580-1-nshettyj%40marvell.com
- nix_bp_enable(): allocate all BPIDs up front and program the channels
  afterwards. On failure only the LBK BPIDs obtained so far are
  released and the channels stay untouched. This replaces the v3
  nix_bp_enable_unwind(), which disabled already-programmed channels
- nix_bp_enable(): a request with chan_cnt == 0 is a successful no-op
  (rsp->chan_cnt = 0) again instead of returning
  NIX_AF_ERR_INVALID_BPID_REQ, since SDP VFs can have 0 rings
- nix_bp_enable() and nix_bp_disable(): iterate on a counter bounded by
  chan_cnt instead of a u16 channel number, which wrapped and never
  terminated when chan_base + chan_cnt went past 0xFFFF
- Reject requests whose channels go past the function's RX channels
  (NIX_BPIDS_PER_LMAC for CGX, rx_chan_cnt otherwise). LBK had no such
  check
- nix_bp_disable(): release only the BPID read from the channel, and
  only if it is in the LBK free pool and owned by the requesting
  pcifunc. v3 still cleared fn_map/ref_cnt for every BPID owned by
  the function, so FLR could not reclaim the rest
- Factor the per-channel release logic into nix_bp_free_lbk_bpid() and
  nix_bp_chan_disable()
- Use GENMASK_ULL() for the 64-bit channel config
- Reorder local variable declarations and update comments
- Expand the commit message to cover the above

Changes in v3:
- Address Sashiko AI review comments on v2:
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260910031604.1045397-1-nshettyj%40marvell.com
- Free allocated BPIDs on allocation failure in nix_bp_enable()
- Report the BPID written per channel instead of reconstructing it
- Validate the BPID range in nix_bp_disable() before freeing it

Changes in v2:
- Address Sashiko AI review comments on v1:
  https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20260901102500.1534911-1-nshettyj%40marvell.com
- Move the rvu_nix_get_bpid() call for LBK from before the loop into
  the loop body
- Validate req->chan_cnt before allocating BPIDs
- Update commit message and Fixes tag
---
 .../ethernet/marvell/octeontx2/af/rvu_nix.c   | 174 ++++++++++++------
 1 file changed, 122 insertions(+), 52 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_nix.c
index 199723d5ec94..0b5f4c1d0315 100644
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
@@ -599,18 +600,61 @@ static u16 nix_get_channel(u16 chan, bool cpt_link)
 	return cpt_link ? chan | BIT(11) : chan;
 }
 
+static void nix_bp_free_lbk_bpid(struct rvu *rvu, struct nix_bp *bp,
+				 u16 bpid, u16 pcifunc)
+{
+	int idx;
+
+	/* Skip channels never enabled (reset value 0) or not using an LBK bpid */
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
+	if (type != NIX_INTF_TYPE_LBK)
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
+	int i;
+
+	req_base = READ_ONCE(req->chan_base);
+	req_cnt = READ_ONCE(req->chan_cnt);
 
 	pf = rvu_get_pf(rvu->pdev, pcifunc);
 	type = is_lbk_vf(rvu, pcifunc) ? NIX_INTF_TYPE_LBK : NIX_INTF_TYPE_CGX;
@@ -629,26 +673,19 @@ static int nix_bp_disable(struct rvu *rvu,
 		return err;
 
 	bp = &nix_hw->bp;
-	chan_base = pfvf->rx_chan_base + req->chan_base;
-	for (chan = chan_base; chan < (chan_base + req->chan_cnt); chan++) {
-		chan_v = nix_get_channel(chan, cpt_link);
-		cfg = rvu_read64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v));
-		rvu_write64(rvu, blkaddr, NIX_AF_RX_CHANX_CFG(chan_v),
-			    cfg & ~BIT_ULL(16));
 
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
+	/* CGX may use up to NIX_BPIDS_PER_LMAC channels (PFC) */
+	if (type == NIX_INTF_TYPE_CGX) {
+		if ((u32)req_base + req_cnt > NIX_BPIDS_PER_LMAC)
+			return NIX_AF_ERR_INVALID_BPID_REQ;
+	} else if ((u32)req_base + req_cnt > pfvf->rx_chan_cnt) {
+		return NIX_AF_ERR_INVALID_BPID_REQ;
 	}
+
+	chan_base = pfvf->rx_chan_base + req_base;
+	for (i = 0; i < req_cnt; i++)
+		nix_bp_chan_disable(rvu, bp, blkaddr, chan_base + i, cpt_link,
+				    type, pcifunc);
 	return 0;
 }
 
@@ -666,8 +703,9 @@ int rvu_mbox_handler_nix_cpt_bp_disable(struct rvu *rvu,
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
@@ -676,9 +714,9 @@ static int rvu_nix_get_bpid(struct rvu *rvu, struct nix_bp_cfg_req *req,
 	u8 cgx_id, lmac_id;
 	struct nix_bp *bp;
 
-	pfvf = rvu_get_pfvf(rvu, req->hdr.pcifunc);
+	pfvf = rvu_get_pfvf(rvu, pcifunc);
 
-	err = nix_get_struct_ptrs(rvu, req->hdr.pcifunc, &nix_hw, &blkaddr);
+	err = nix_get_struct_ptrs(rvu, pcifunc, &nix_hw, &blkaddr);
 	if (err)
 		return err;
 
@@ -696,14 +734,14 @@ static int rvu_nix_get_bpid(struct rvu *rvu, struct nix_bp_cfg_req *req,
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
@@ -717,13 +755,13 @@ static int rvu_nix_get_bpid(struct rvu *rvu, struct nix_bp_cfg_req *req,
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
@@ -732,8 +770,8 @@ static int rvu_nix_get_bpid(struct rvu *rvu, struct nix_bp_cfg_req *req,
 		else
 			sdp_chan_base = pfvf->rx_chan_base - hw->sdp_chan_base;
 
-		bpid = bp->cgx_bpid_cnt + req->chan_base + sdp_chan_base;
-		if (req->bpid_per_chan)
+		bpid = bp->cgx_bpid_cnt + req_base + sdp_chan_base;
+		if (bpid_per_chan)
 			bpid += chan_id;
 
 		if (bpid > (bp->cgx_bpid_cnt + bp->sdp_bpid_cnt))
@@ -750,13 +788,25 @@ static int nix_bp_enable(struct rvu *rvu,
 			 struct nix_bp_cfg_rsp *rsp,
 			 bool cpt_link)
 {
-	int blkaddr, pf, type, chan_id = 0;
 	u16 pcifunc = req->hdr.pcifunc;
+	u16 bpids[NIX_MAX_BPID_CHAN];
 	struct rvu_pfvf *pfvf;
+	struct nix_hw *nix_hw;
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
+	int err;
+	int i;
+
+	req_base = READ_ONCE(req->chan_base);
+	req_cnt = READ_ONCE(req->chan_cnt);
+	bpid_per_chan = READ_ONCE(req->bpid_per_chan);
 
 	pf = rvu_get_pf(rvu->pdev, pcifunc);
 	type = is_lbk_vf(rvu, pcifunc) ? NIX_INTF_TYPE_LBK : NIX_INTF_TYPE_CGX;
@@ -771,37 +821,57 @@ static int nix_bp_enable(struct rvu *rvu,
 	if (cpt_link && !rvu->hw->cpt_links)
 		return 0;
 
+	if (!req_cnt) {
+		rsp->chan_cnt = 0;
+		return 0;
+	}
+
 	pfvf = rvu_get_pfvf(rvu, pcifunc);
-	blkaddr = rvu_get_blkaddr(rvu, BLKTYPE_NIX, pcifunc);
+	err = nix_get_struct_ptrs(rvu, pcifunc, &nix_hw, &blkaddr);
+	if (err)
+		return err;
+
+	bp = &nix_hw->bp;
 
-	bpid_base = rvu_nix_get_bpid(rvu, req, type, chan_id);
-	chan_base = pfvf->rx_chan_base + req->chan_base;
-	bpid = bpid_base;
+	/* CGX may use up to NIX_BPIDS_PER_LMAC channels (PFC) */
+	if (type == NIX_INTF_TYPE_CGX) {
+		if ((u32)req_base + req_cnt > NIX_BPIDS_PER_LMAC)
+			return NIX_AF_ERR_INVALID_BPID_REQ;
+	} else if ((u32)req_base + req_cnt > pfvf->rx_chan_cnt) {
+		return NIX_AF_ERR_INVALID_BPID_REQ;
+	}
 
-	for (chan = chan_base; chan < (chan_base + req->chan_cnt); chan++) {
+	chan_base = pfvf->rx_chan_base + req_base;
+
+	/* Get all bpids first so a failure leaves the channels untouched */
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

