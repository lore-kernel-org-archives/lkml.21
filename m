Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035433;
	b=E0rC0LHfzgDa7jelJjOi7qbbXyp8zPp+7pIWh75ufx1cwxOR+eTCiVfSNeHHT18wtwmF
	 jPZCR8fP03UHku6yH7fXKWUvB+UQWg5JmeAiWM4GOVEDmbvbaWHfO87P0d1JoGxuiBRqd
	 1BaRDfo+WtzPlNshg3nJqOirrhHRqO20vNHtwLpvEBw0xbCt/p4gUFd9Unek+HTDFiadf
	 ozxep91NyrWhDzMYac6fWLGW01Z5RLZuTPzLaxrfKAR6na9TrqboHpZqmrvECA7dEzzs7
	 3/bJZBtxRui0+x1BM2wK50Rgk+eZeiWrPnLI9LkbtGj1UTiy8KvQ14WAD2QKqhKKEWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035433;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=tVorfmrQFswWkV7eiit6dGKyWNiXPRtMoJbcQ0JFhHo=;
	b=m2X8YLOG/cidowBDgAcbOtpVQ8g8SyVMG7ZZe8eEw7nZjM4KFVbj3u0h8FNjdvfcOSH7
	 eDlyNPpFTBZqQGdNp7gShO3/kBk2TNF6p9+IYqY8AV76xSjTDJjBSGzhNzED4wmJk4KBX
	 5vdfiuFv0V0Xacnb0k/9NSTSrYO3TlX0ouIP4MbV7KZd+NSaicuPv5IHqcVDQ+I7Mfldt
	 Hnw9XxHscXBHmtMtIDhkIRRQQjfF8G7Q1H3Hthq1ZhTF2+K2oS5esdA8l+7tLlOeUlZlA
	 PiRlOZ07aMqBY2X7zS7Aa34rp8HsEd3FwJmKKJLY8b2ZQROcaAyApHAGYiMn1GnhyJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b="MsnESh/2";
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27B81606A682;
	Wed, 23 Dec 2026 14:17:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27B81606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=MsnESh/2
Received: from pps.filterd (m0431383.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCZ5eM1977732;
	Wed, 23 Dec 2026 06:17:06 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=t
	VorfmrQFswWkV7eiit6dGKyWNiXPRtMoJbcQ0JFhHo=; b=MsnESh/2vIERR926x
	njK3L3ZV4ndOk3cQys91pkwXNA2KJ4PjQ086cZvD4pMsA+VK4+Zd/FxHJ/0BSTdH
	TGo7n7sLgQSxiN4/kdDEMWWKspyB/qOFwrEHVslX7B9/YjVBxOPoTefNwSU/PVr1
	8hIFT4BHk+A0ri74qP8r/cwFQ4tbPk4xOvDLhim2cxhvsoYAdOkQoyFiUw1eCCVP
	oMA+nGjIdo3lr/luBpilzFIMurovBTb4CcROTskcJU1eCw4bGNT3bJF83Jmv1mfs
	iASIQaLxCQLL3RR0jenJcLQIOyxO0XqEyKDmd3uCa6MSME4S7pLtzJ/rNg/oH/Kr
	M0+nA==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jqnqkcwbe-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 06:17:06 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Wed, 23 Dec 2026 06:17:05 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Wed, 23 Dec 2026 06:17:05 -0800
Received: from hyd11181.caveonetworks.com (unknown [10.29.36.134])
	by maili.marvell.com (Postfix) with ESMTP id 535813F7075;
	Wed, 23 Dec 2026 06:17:01 -0800 (PST)
From: Nishok A <na@marvell.com>
To: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <sgoutham@marvell.com>,
        <rkannoth@marvell.com>, <gakula@marvell.com>, <bbhushan2@marvell.com>
CC: Linu Cherian <lcherian@marvell.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>,
        Subbaraya Sundeep <sbhatta@marvell.com>, Nishok A <na@marvell.com>
Subject: [net-next PATCH v7 3/4] octeontx2-af: npa: cn20k: Add debugfs for Halo
Date: Wed, 23 Dec 2026 19:46:00 +0530
Message-ID: <20261223141607.2146054-4-na@marvell.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223141607.2146054-1-na@marvell.com>
References: <20261223141607.2146054-1-na@marvell.com>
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
X-Proofpoint-GUID: csM_OsWhy0ZWTZC_YyN855rRoEuJwwhT
X-Authority-Analysis: v=2.4 cv=A5v5rKWG c=1 sm=1 tr=0 ts=6b2bd7e2 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=qit2iCtTFQkLgVSMPQTB:22 a=M5GUcnROAAAA:8 a=eUVPSeg-cL5Zcc8TFtAA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-ORIG-GUID: csM_OsWhy0ZWTZC_YyN855rRoEuJwwhT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1NCBTYWx0ZWRfX9t4bX90Hvf3t
 ff4SIlpNSHrKGLDIha0pbRvYLo3oyWxyzKMDiaJoNcN7ugxweiycoH5JqdLqryzAjDvHj1egKTI
 qD/nFzYxQofR35kxIxnudX71ZR1OgAU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1NCBTYWx0ZWRfX3Psh6g9ClT40
 GPZAizQtN65yt3wzQyECEXhRPyCkJgajfM7ritnVU/6tPR2RqC501RSEGMpX0os4VAGS2KkEdEW
 bSFtdZesCvAlRGwrjSIhqc/9nl0l9cxejP0bbxBymbLhUjYWOofLS+0kZBGmk8inNQXDSsXEIBJ
 A2ZVrO4QuLF5NN01W2WmU9XCUxAjH3MYTjgePFLtGIpxAl0qAyxAx71lbJ48PrADaJLdyp+eT3I
 4MErGASF2EhU2X73FopV7OiFoAJFFHJww8qg2ek+tOMqOD/3K8oF7sovwE36Uxpi8PSV31yzXNa
 ulVwrqeQRswmjqzK0gIb+a9gj5s/vQrjjj2HWHi5jofOVh1k++17Bg7P843RzMzARpQPVqQhonf
 iqFBbvj7MzNo4MP/qfp8nPrANijPe/6xdZWFuhcmlf5hzK75nWAZ0GCW8dauf6vbrD3pTZ/0P3H
 XuxwJdGPeh3PsLsaz0A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01

From: Linu Cherian <lcherian@marvell.com>

Similar to other hardware contexts add debugfs support for
unified Halo context. The halo_ctx file keeps its own lf and id
selection, independent of aura_ctx.

Sample output on cn20k:

  /sys/kernel/debug/cn20k/npa # cat halo_ctx
  ======HALO : 2=======
  W0: Stack base          ffffff790000
  W1: ena                 1
  W1: nat_align           0
  W1: stack_caching       1
  W1: aura drop ena       0
  W1: aura drop           0
  W1: buf_offset          0
  W1: buf_size            32
  W1: ref_cnt_prof	0
  W2: stack_max_pages     13
  W2: stack_pages         11
  W3: bp_0                0
  W3: bp_1                0
  W3: bp_2                0
  ...

Signed-off-by: Linu Cherian <lcherian@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Nishok A <na@marvell.com>
---
 .../marvell/octeontx2/af/cn20k/debugfs.c      | 57 +++++++++++++
 .../marvell/octeontx2/af/cn20k/debugfs.h      |  2 +
 .../net/ethernet/marvell/octeontx2/af/rvu.h   |  1 +
 .../marvell/octeontx2/af/rvu_debugfs.c        | 83 +++++++++++++++++--
 4 files changed, 135 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/debugfs.c b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/debugfs.c
index 16b0ba6e1d41..a27f59939e12 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/debugfs.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/debugfs.c
@@ -625,3 +625,60 @@ void print_npa_cn20k_pool_ctx(struct seq_file *m,
 		   pool->thresh_qint_idx, pool->err_qint_idx);
 	seq_printf(m, "W8: fc_msh_dst\t\t%d\n", pool->fc_msh_dst);
 }
+
+void print_npa_cn20k_halo_ctx(struct seq_file *m,
+			      struct npa_cn20k_aq_enq_rsp *rsp)
+{
+	struct npa_cn20k_halo_s *halo = &rsp->halo;
+
+	seq_printf(m, "W0: Stack base\t\t%llx\n", halo->stack_base);
+
+	seq_printf(m, "W1: ena \t\t%d\nW1: nat_align \t\t%d\n",
+		   halo->ena, halo->nat_align);
+	seq_printf(m, "W1: stack_caching\t%d\n",
+		   halo->stack_caching);
+	seq_printf(m, "W1: aura drop ena\t%d\n", halo->aura_drop_ena);
+	seq_printf(m, "W1: aura drop\t\t%d\n", halo->aura_drop);
+	seq_printf(m, "W1: buf_offset\t\t%d\nW1: buf_size\t\t%d\n",
+		   halo->buf_offset, halo->buf_size);
+	seq_printf(m, "W1: ref_cnt_prof\t%d\n", halo->ref_cnt_prof);
+	seq_printf(m, "W2: stack_max_pages \t%d\nW2: stack_pages\t\t%d\n",
+		   halo->stack_max_pages, halo->stack_pages);
+	seq_printf(m, "W3: bp_0\t\t%d\nW3: bp_1\t\t%d\nW3: bp_2\t\t%d\n",
+		   halo->bp_0, halo->bp_1, halo->bp_2);
+	seq_printf(m, "W3: bp_3\t\t%d\nW3: bp_4\t\t%d\nW3: bp_5\t\t%d\n",
+		   halo->bp_3, halo->bp_4, halo->bp_5);
+	seq_printf(m, "W3: bp_6\t\t%d\nW3: bp_7\t\t%d\nW3: bp_ena_0\t\t%d\n",
+		   halo->bp_6, halo->bp_7, halo->bp_ena_0);
+	seq_printf(m, "W3: bp_ena_1\t\t%d\nW3: bp_ena_2\t\t%d\n",
+		   halo->bp_ena_1, halo->bp_ena_2);
+	seq_printf(m, "W3: bp_ena_3\t\t%d\nW3: bp_ena_4\t\t%d\n",
+		   halo->bp_ena_3, halo->bp_ena_4);
+	seq_printf(m, "W3: bp_ena_5\t\t%d\nW3: bp_ena_6\t\t%d\n",
+		   halo->bp_ena_5, halo->bp_ena_6);
+	seq_printf(m, "W3: bp_ena_7\t\t%d\n", halo->bp_ena_7);
+	seq_printf(m, "W4: stack_offset\t%d\nW4: shift\t\t%d\nW4: avg_level\t\t%d\n",
+		   halo->stack_offset, halo->shift, halo->avg_level);
+	seq_printf(m, "W4: avg_con \t\t%d\nW4: fc_ena\t\t%d\nW4: fc_stype\t\t%d\n",
+		   halo->avg_con, halo->fc_ena, halo->fc_stype);
+	seq_printf(m, "W4: fc_hyst_bits\t%d\nW4: fc_up_crossing\t%d\n",
+		   halo->fc_hyst_bits, halo->fc_up_crossing);
+	seq_printf(m, "W4: update_time\t\t%d\n", halo->update_time);
+	seq_printf(m, "W5: fc_addr\t\t%llx\n", halo->fc_addr);
+	seq_printf(m, "W6: ptr_start\t\t%llx\n", halo->ptr_start);
+	seq_printf(m, "W7: ptr_end\t\t%llx\n", halo->ptr_end);
+	seq_printf(m, "W8: bpid_0\t\t%d\n", halo->bpid_0);
+	seq_printf(m, "W8: err_int \t\t%d\nW8: err_int_ena\t\t%d\n",
+		   halo->err_int, halo->err_int_ena);
+	seq_printf(m, "W8: thresh_int\t\t%d\nW8: thresh_int_ena \t%d\n",
+		   halo->thresh_int, halo->thresh_int_ena);
+	seq_printf(m, "W8: thresh_up\t\t%d\nW8: thresh_qint_idx\t%d\n",
+		   halo->thresh_up, halo->thresh_qint_idx);
+	seq_printf(m, "W8: err_qint_idx \t%d\n", halo->err_qint_idx);
+	seq_printf(m, "W9: thresh\t\t%llu\n", (u64)halo->thresh);
+	seq_printf(m, "W9: fc_msh_dst\t\t%d\n", halo->fc_msh_dst);
+	seq_printf(m, "W9: op_dpc_ena\t\t%d\nW9: op_dpc_set\t\t%d\n",
+		   halo->op_dpc_ena, halo->op_dpc_set);
+	seq_printf(m, "W9: stream_ctx\t\t%d\nW9: unified_ctx\t\t%d\n",
+		   halo->stream_ctx, halo->unified_ctx);
+}
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/debugfs.h b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/debugfs.h
index 0c5f05883666..1b9e7628a6b4 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/debugfs.h
+++ b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/debugfs.h
@@ -27,5 +27,7 @@ void print_npa_cn20k_aura_ctx(struct seq_file *m,
 			      struct npa_cn20k_aq_enq_rsp *rsp);
 void print_npa_cn20k_pool_ctx(struct seq_file *m,
 			      struct npa_cn20k_aq_enq_rsp *rsp);
+void print_npa_cn20k_halo_ctx(struct seq_file *m,
+			      struct npa_cn20k_aq_enq_rsp *rsp);
 
 #endif
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu.h b/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
index 010f0ce54127..c43e8acf49d7 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
@@ -101,6 +101,7 @@ struct rvu_debugfs {
 	struct dentry *mcs_rx;
 	struct dentry *mcs_tx;
 	struct dump_ctx npa_aura_ctx;
+	struct dump_ctx npa_halo_ctx;
 	struct dump_ctx npa_pool_ctx;
 	struct dump_ctx nix_cq_ctx;
 	struct dump_ctx nix_rq_ctx;
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_debugfs.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_debugfs.c
index 5cacd770020c..a7a9a4558fa8 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_debugfs.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_debugfs.c
@@ -937,6 +937,9 @@ static void print_npa_qsize(struct seq_file *m, struct rvu_pfvf *pfvf)
 		seq_printf(m, "Aura count : %d\n", pfvf->aura_ctx->qsize);
 		seq_printf(m, "Aura context ena/dis bitmap : %*pb\n",
 			   pfvf->aura_ctx->qsize, pfvf->aura_bmap);
+		if (pfvf->halo_bmap)
+			seq_printf(m, "Halo context ena/dis bitmap : %*pb\n",
+				   pfvf->aura_ctx->qsize, pfvf->halo_bmap);
 	}
 
 	if (!pfvf->pool_ctx) {
@@ -1164,6 +1167,26 @@ static void print_npa_pool_ctx(struct seq_file *m, struct npa_aq_enq_rsp *rsp)
 		seq_printf(m, "W8: fc_msh_dst\t\t%d\n", pool->fc_msh_dst);
 }
 
+static const char *npa_ctype_str(int ctype, bool upper)
+{
+	switch (ctype) {
+	case NPA_AQ_CTYPE_AURA:
+		return upper ? "AURA" : "aura";
+	case NPA_AQ_CTYPE_HALO:
+		return upper ? "HALO" : "halo";
+	case NPA_AQ_CTYPE_POOL:
+		return upper ? "POOL" : "pool";
+	default:
+		return upper ? "UNKNOWN" : "unknown";
+	}
+}
+
+/* Dumps given NPA Halo's context */
+static void print_npa_halo_ctx(struct seq_file *m, struct npa_aq_enq_rsp *rsp)
+{
+	print_npa_cn20k_halo_ctx(m, (struct npa_cn20k_aq_enq_rsp *)rsp);
+}
+
 /* Reads aura/pool's ctx from admin queue */
 static int rvu_dbg_npa_ctx_display(struct seq_file *m, void *unused, int ctype)
 {
@@ -1185,6 +1208,12 @@ static int rvu_dbg_npa_ctx_display(struct seq_file *m, void *unused, int ctype)
 		all = rvu->rvu_dbg.npa_aura_ctx.all;
 		break;
 
+	case NPA_AQ_CTYPE_HALO:
+		npalf = rvu->rvu_dbg.npa_halo_ctx.lf;
+		id = rvu->rvu_dbg.npa_halo_ctx.id;
+		all = rvu->rvu_dbg.npa_halo_ctx.all;
+		break;
+
 	case NPA_AQ_CTYPE_POOL:
 		npalf = rvu->rvu_dbg.npa_pool_ctx.lf;
 		id = rvu->rvu_dbg.npa_pool_ctx.id;
@@ -1204,6 +1233,9 @@ static int rvu_dbg_npa_ctx_display(struct seq_file *m, void *unused, int ctype)
 	} else if (ctype == NPA_AQ_CTYPE_POOL && !pfvf->pool_ctx) {
 		seq_puts(m, "Pool context is not initialized\n");
 		return -EINVAL;
+	} else if (ctype == NPA_AQ_CTYPE_HALO && !pfvf->aura_ctx) {
+		seq_puts(m, "Halo context is not initialized\n");
+		return -EINVAL;
 	}
 
 	memset(&aq_req, 0, sizeof(struct npa_aq_enq_req));
@@ -1213,6 +1245,9 @@ static int rvu_dbg_npa_ctx_display(struct seq_file *m, void *unused, int ctype)
 	if (ctype == NPA_AQ_CTYPE_AURA) {
 		max_id = pfvf->aura_ctx->qsize;
 		print_npa_ctx = print_npa_aura_ctx;
+	} else if (ctype == NPA_AQ_CTYPE_HALO) {
+		max_id = pfvf->aura_ctx->qsize;
+		print_npa_ctx = print_npa_halo_ctx;
 	} else {
 		max_id = pfvf->pool_ctx->qsize;
 		print_npa_ctx = print_npa_pool_ctx;
@@ -1220,8 +1255,7 @@ static int rvu_dbg_npa_ctx_display(struct seq_file *m, void *unused, int ctype)
 
 	if (id < 0 || id >= max_id) {
 		seq_printf(m, "Invalid %s, valid range is 0-%d\n",
-			   (ctype == NPA_AQ_CTYPE_AURA) ? "aura" : "pool",
-			max_id - 1);
+			   npa_ctype_str(ctype, false), max_id - 1);
 		return -EINVAL;
 	}
 
@@ -1234,12 +1268,15 @@ static int rvu_dbg_npa_ctx_display(struct seq_file *m, void *unused, int ctype)
 		aq_req.aura_id = aura;
 
 		/* Skip if queue is uninitialized */
+		if (ctype == NPA_AQ_CTYPE_HALO &&
+		    !test_bit(aura, pfvf->halo_bmap))
+			continue;
+
 		if (ctype == NPA_AQ_CTYPE_POOL && !test_bit(aura, pfvf->pool_bmap))
 			continue;
 
 		seq_printf(m, "======%s : %d=======\n",
-			   (ctype == NPA_AQ_CTYPE_AURA) ? "AURA" : "POOL",
-			aq_req.aura_id);
+			   npa_ctype_str(ctype, true), aq_req.aura_id);
 		rc = rvu_npa_aq_enq_inst(rvu, &aq_req, &rsp);
 		if (rc) {
 			seq_puts(m, "Failed to read context\n");
@@ -1268,6 +1305,12 @@ static int write_npa_ctx(struct rvu *rvu, bool all,
 			return -EINVAL;
 		}
 		max_id = pfvf->aura_ctx->qsize;
+	} else if (ctype == NPA_AQ_CTYPE_HALO) {
+		if (!pfvf->aura_ctx) {
+			dev_warn(rvu->dev, "Halo context is not initialized\n");
+			return -EINVAL;
+		}
+		max_id = pfvf->aura_ctx->qsize;
 	} else if (ctype == NPA_AQ_CTYPE_POOL) {
 		if (!pfvf->pool_ctx) {
 			dev_warn(rvu->dev, "Pool context is not initialized\n");
@@ -1278,8 +1321,8 @@ static int write_npa_ctx(struct rvu *rvu, bool all,
 
 	if (id < 0 || id >= max_id) {
 		dev_warn(rvu->dev, "Invalid %s, valid range is 0-%d\n",
-			 (ctype == NPA_AQ_CTYPE_AURA) ? "aura" : "pool",
-			max_id - 1);
+			 npa_ctype_str(ctype, false),
+			 max_id - 1);
 		return -EINVAL;
 	}
 
@@ -1290,6 +1333,12 @@ static int write_npa_ctx(struct rvu *rvu, bool all,
 		rvu->rvu_dbg.npa_aura_ctx.all = all;
 		break;
 
+	case NPA_AQ_CTYPE_HALO:
+		rvu->rvu_dbg.npa_halo_ctx.lf = npalf;
+		rvu->rvu_dbg.npa_halo_ctx.id = id;
+		rvu->rvu_dbg.npa_halo_ctx.all = all;
+		break;
+
 	case NPA_AQ_CTYPE_POOL:
 		rvu->rvu_dbg.npa_pool_ctx.lf = npalf;
 		rvu->rvu_dbg.npa_pool_ctx.id = id;
@@ -1343,12 +1392,12 @@ static ssize_t rvu_dbg_npa_ctx_write(struct file *filp,
 				     const char __user *buffer,
 				     size_t count, loff_t *ppos, int ctype)
 {
-	char *cmd_buf, *ctype_string = (ctype == NPA_AQ_CTYPE_AURA) ?
-					"aura" : "pool";
+	const char *ctype_string = npa_ctype_str(ctype, false);
 	struct seq_file *seqfp = filp->private_data;
 	struct rvu *rvu = seqfp->private;
 	int npalf, id = 0, ret;
 	bool all = false;
+	char *cmd_buf;
 
 	if ((*ppos != 0) || !count)
 		return -EINVAL;
@@ -1386,6 +1435,21 @@ static int rvu_dbg_npa_aura_ctx_display(struct seq_file *filp, void *unused)
 
 RVU_DEBUG_SEQ_FOPS(npa_aura_ctx, npa_aura_ctx_display, npa_aura_ctx_write);
 
+static ssize_t rvu_dbg_npa_halo_ctx_write(struct file *filp,
+					  const char __user *buffer,
+					  size_t count, loff_t *ppos)
+{
+	return rvu_dbg_npa_ctx_write(filp, buffer, count, ppos,
+				     NPA_AQ_CTYPE_HALO);
+}
+
+static int rvu_dbg_npa_halo_ctx_display(struct seq_file *filp, void *unused)
+{
+	return rvu_dbg_npa_ctx_display(filp, unused, NPA_AQ_CTYPE_HALO);
+}
+
+RVU_DEBUG_SEQ_FOPS(npa_halo_ctx, npa_halo_ctx_display, npa_halo_ctx_write);
+
 static ssize_t rvu_dbg_npa_pool_ctx_write(struct file *filp,
 					  const char __user *buffer,
 					  size_t count, loff_t *ppos)
@@ -2773,6 +2837,9 @@ static void rvu_dbg_npa_init(struct rvu *rvu)
 			    &rvu_dbg_npa_qsize_fops);
 	debugfs_create_file("aura_ctx", 0600, rvu->rvu_dbg.npa, rvu,
 			    &rvu_dbg_npa_aura_ctx_fops);
+	if (is_cn20k(rvu->pdev))
+		debugfs_create_file("halo_ctx", 0600, rvu->rvu_dbg.npa, rvu,
+				    &rvu_dbg_npa_halo_ctx_fops);
 	debugfs_create_file("pool_ctx", 0600, rvu->rvu_dbg.npa, rvu,
 			    &rvu_dbg_npa_pool_ctx_fops);
 
-- 
2.43.0

