Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.156.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035429;
	b=qwNUBeFa9D88XIk9MxdtWOP7/J055ExRK/6aV/cS4jQyT0LfIx0TvThuvxZ2jhXWnde5
	 13gKlEilsHOzSInfBMubT+Ml2x2B0pDuf82gELz3GsXkIE8QMSJ1OPA8WQXFJiqlTZezP
	 EXx28DdoOcOHuQEt8KI55dH3Qsr24HX/CVbSibHRETVdLthkkdwHazZfMqGFXzn2NYnrE
	 O/Ps+XbCCRtDu3PyQ6gXZJkjKLLNve3zjnO7I4pMeFCWApS1r/9NS5K1q7ljbwPLCVR6Z
	 P+K8U1N6aNwmqeALwcwIch0KZHUT3yR3k3qPfxGR/VP1zd9lrgrbbPHG93XW9wnRQXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version;
	bh=tr2yPafvObD9VmTELyiaVHqYWTmwflZogl9Nh1xuaXU=;
	b=g/XR7xXMOMupRnhOmOQvp0Qh9dR4VlyB9glXOlLttnGTwutpRWVQtK4g2dlGkkMz7XAy
	 FYu0toqUFGbxMVI/KSe3bSeE5Ua8gnM98738sirgxJ6b3Cl3CE58UD5tG9wfFXaUd3h+F
	 rwU7Sn+9jXQHJIVV21Q6BgOHj2MA9iDwNYJ2iAGXd4AOziPvyo6C0uv34jFXksa/Trnc3
	 eKoJE5rk+iSVcj5EgNd/NbXxS+8ePC/CQ2ACLtUbCLNjfeEyrqJBnTuyJfRqgZZG+B1Sv
	 B8mU7lJQSqFgDfEDFr2gaTLMxCT6ZVs71IPmuicK8zDrN/r3bAkuVWoJhOBnhygpWzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Y9Nl9QNn;
	arc=none smtp.remote-ip=67.231.156.173
Received: from mx0b-0016f401.pphosted.com (mx0b-0016f401.pphosted.com [67.231.156.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CE7606A31A;
	Wed, 23 Dec 2026 14:17:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CE7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=Y9Nl9QNn
Received: from pps.filterd (m0045851.ppops.net [127.0.0.1])
	by mx0b-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCZkEH2983205;
	Wed, 23 Dec 2026 06:17:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=t
	r2yPafvObD9VmTELyiaVHqYWTmwflZogl9Nh1xuaXU=; b=Y9Nl9QNnhhjt9NchJ
	1/nPMij5a6FCC0B+0+oTFLTum1enFePEHuVsAdO+aOZLurQb8mgy/t7HRtY9XrGw
	xaedm77mC7hSHy6dXwgYHo+p//EvjtoIEsQxceP3vBLg7AG5mkgvDT4Ss5eUEFmH
	APMSHI0YCjXaPk1+N6lOtdaCN8qMf1aCRmTAECFbT4X06tun/nPxCUlo1VuYacg9
	hbdh1BiGATJFKU2Egm+skIV9i/fGfOomKZ8wbXHObmi88ZA6urrckoiks0RnbOIy
	HQDhYZKwnery9ZGQ7jgFd4u8wUsvX8HDVL9NBoJg+HqtL+/GPj0nSULNzK9BWbcp
	/WFcg==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0b-0016f401.pphosted.com (PPS) with ESMTPS id 4jqpcdvsjv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 06:17:01 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Wed, 23 Dec 2026 06:17:01 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Wed, 23 Dec 2026 06:17:01 -0800
Received: from hyd11181.caveonetworks.com (unknown [10.29.36.134])
	by maili.marvell.com (Postfix) with ESMTP id B06313F7075;
	Wed, 23 Dec 2026 06:16:56 -0800 (PST)
From: Nishok A <na@marvell.com>
To: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <sgoutham@marvell.com>,
        <rkannoth@marvell.com>, <gakula@marvell.com>, <bbhushan2@marvell.com>
CC: Linu Cherian <lcherian@marvell.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>,
        Subbaraya Sundeep <sbhatta@marvell.com>, Nishok A <na@marvell.com>
Subject: [net-next PATCH v7 2/4] octeontx2-af: npa: cn20k: Add NPA Halo support
Date: Wed, 23 Dec 2026 19:45:59 +0530
Message-ID: <20261223141607.2146054-3-na@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1NCBTYWx0ZWRfX16bpi8bj2QO8
 Abm0thueB514Fg5ZCjQCUF1v8P+HkSNaQ9w7dHYNNvh2GTvpFVzjgSP2CyCbHebEuHlPoQk7NRJ
 aFNP9BHVp1aIze+h3hV580PlSykO5AcM+JTyy8GxR4yHPOQIjhJ91w8o/BfvhvYJGZzDQkkdmeF
 EIUW+LojNq1l2yxHx9iiVU7Qi20O9sZ8YBGhwgXG7GmZ6KdFSHx3K7VbeLd5nFlg8SUxqpQIakc
 tVAzNEEsrEDCIgt1LZeAuuQDA1sHhBqAv++6ufzPNyatp3BRkJ2bRS6nFB1Td/zbw1J2t6q0kyt
 QeYiX+q1iRjySXV2xtEtNFpI4RK9yfOdLM3O2zdbFm+2cKH/bmeD+Pd0ZMPrePvNal/xEIe/d0x
 RLSBcJoNqJOKBBiVgQ1vBpuNiKm4x5+vQ+2vQrkg3QtHncjVsw8xA7NboQ/+MznBRqTzUga3dzO
 sdOLhv67EDfFs/nFp+w==
X-Authority-Analysis: v=2.4 cv=IuSL47/g c=1 sm=1 tr=0 ts=6b2bd7dd cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=QXcCYyLzdtTjyudCfB6f:22 a=M5GUcnROAAAA:8 a=NOsQe3AqZ31W_1iRJewA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-ORIG-GUID: e2mwXA9ja1765Sa2UuUVHyrz7hW_ZADy
X-Proofpoint-GUID: e2mwXA9ja1765Sa2UuUVHyrz7hW_ZADy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1NCBTYWx0ZWRfX10T5Q75XaxQT
 sLm7OA5cQti+jYsVOYl6iTaDUc0iwTkp9c7UvAFJ3inpYT8sLYE/DB+/YA203+OPghYP/F2oFHf
 8RkUC8XptOipPZeLucOgvrP/s4YUhds=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01

From: Linu Cherian <lcherian@marvell.com>

CN20K silicon implements unified aura and pool context
type called Halo for better resource usage. Add support to
handle Halo context type operations.

A Halo context is indexed by aura_id and shares the aura index space,
so it is bounded by the same aura context count. A halo_bmap per PF/VF
tracks the enabled Halo contexts, like aura_bmap and pool_bmap do.

Also add a helper to update the enable bitmaps and one to name the
context type, so that the disable and lock failure messages report
Halo correctly.

Signed-off-by: Linu Cherian <lcherian@marvell.com>
Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Nishok A <na@marvell.com>
---
 .../marvell/octeontx2/af/cn20k/struct.h       |  81 ++++++++++++
 .../net/ethernet/marvell/octeontx2/af/mbox.h  |   6 +
 .../net/ethernet/marvell/octeontx2/af/rvu.h   |   1 +
 .../ethernet/marvell/octeontx2/af/rvu_npa.c   | 122 +++++++++++++-----
 .../marvell/octeontx2/af/rvu_struct.h         |   1 +
 5 files changed, 180 insertions(+), 31 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/struct.h b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/struct.h
index 763f6cabd7c2..2364bafd329d 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/struct.h
+++ b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/struct.h
@@ -377,4 +377,85 @@ struct npa_cn20k_pool_s {
 
 static_assert(sizeof(struct npa_cn20k_pool_s) == NIX_MAX_CTX_SIZE);
 
+struct npa_cn20k_halo_s {
+	u64 stack_base                  : 64;
+	u64 ena                         :  1;
+	u64 nat_align                   :  1;
+	u64 reserved_66_67              :  2;
+	u64 stack_caching               :  1;
+	u64 reserved_69_71              :  3;
+	u64 aura_drop_ena               :  1;
+	u64 reserved_73_79              :  7;
+	u64 aura_drop                   :  8;
+	u64 buf_offset                  : 12;
+	u64 reserved_100_103            :  4;
+	u64 buf_size                    : 12;
+	u64 reserved_116_119            :  4;
+	u64 ref_cnt_prof                :  3;
+	u64 reserved_123_127            :  5;
+	u64 stack_max_pages             : 32;
+	u64 stack_pages                 : 32;
+	u64 bp_0                        :  7;
+	u64 bp_1                        :  7;
+	u64 bp_2                        :  7;
+	u64 bp_3                        :  7;
+	u64 bp_4                        :  7;
+	u64 bp_5                        :  7;
+	u64 bp_6                        :  7;
+	u64 bp_7                        :  7;
+	u64 bp_ena_0                    :  1;
+	u64 bp_ena_1                    :  1;
+	u64 bp_ena_2                    :  1;
+	u64 bp_ena_3                    :  1;
+	u64 bp_ena_4                    :  1;
+	u64 bp_ena_5                    :  1;
+	u64 bp_ena_6                    :  1;
+	u64 bp_ena_7                    :  1;
+	u64 stack_offset                :  4;
+	u64 reserved_260_263            :  4;
+	u64 shift                       :  6;
+	u64 reserved_270_271            :  2;
+	u64 avg_level                   :  8;
+	u64 avg_con                     :  9;
+	u64 fc_ena                      :  1;
+	u64 fc_stype                    :  2;
+	u64 fc_hyst_bits                :  4;
+	u64 fc_up_crossing              :  1;
+	u64 reserved_297_299            :  3;
+	u64 update_time                 : 16;
+	u64 reserved_316_319            :  4;
+	u64 fc_addr                     : 64;
+	u64 ptr_start                   : 64;
+	u64 ptr_end                     : 64;
+	u64 bpid_0                      : 12;
+	u64 reserved_524_535            : 12;
+	u64 err_int                     :  8;
+	u64 err_int_ena                 :  8;
+	u64 thresh_int                  :  1;
+	u64 thresh_int_ena              :  1;
+	u64 thresh_up                   :  1;
+	u64 reserved_555                :  1;
+	u64 thresh_qint_idx             :  7;
+	u64 reserved_563                :  1;
+	u64 err_qint_idx                :  7;
+	u64 reserved_571_575            :  5;
+	u64 thresh                      : 36;
+	u64 reserved_612_615            :  4;
+	u64 fc_msh_dst                  : 11;
+	u64 reserved_627_630            :  4;
+	u64 op_dpc_ena                  :  1;
+	u64 op_dpc_set                  :  5;
+	u64 reserved_637_637            :  1;
+	u64 stream_ctx                  :  1;
+	u64 unified_ctx                 :  1;
+	u64 reserved_640_703            : 64;
+	u64 reserved_704_767            : 64;
+	u64 reserved_768_831            : 64;
+	u64 reserved_832_895            : 64;
+	u64 reserved_896_959            : 64;
+	u64 reserved_960_1023           : 64;
+};
+
+static_assert(sizeof(struct npa_cn20k_halo_s) == NIX_MAX_CTX_SIZE);
+
 #endif
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/mbox.h b/drivers/net/ethernet/marvell/octeontx2/af/mbox.h
index cece197d1074..fe415480a711 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/mbox.h
+++ b/drivers/net/ethernet/marvell/octeontx2/af/mbox.h
@@ -887,6 +887,8 @@ struct npa_cn20k_aq_enq_req {
 		struct npa_cn20k_aura_s aura;
 		/* Valid when op == WRITE/INIT and ctype == POOL */
 		struct npa_cn20k_pool_s pool;
+		/* Valid when op == WRITE/INIT and ctype == HALO */
+		struct npa_cn20k_halo_s halo;
 	};
 	/* Mask data when op == WRITE (1=write, 0=don't write) */
 	union {
@@ -894,6 +896,8 @@ struct npa_cn20k_aq_enq_req {
 		struct npa_cn20k_aura_s aura_mask;
 		/* Valid when op == WRITE and ctype == POOL */
 		struct npa_cn20k_pool_s pool_mask;
+		/* Valid when op == WRITE and ctype == HALO */
+		struct npa_cn20k_halo_s halo_mask;
 	};
 };
 
@@ -904,6 +908,8 @@ struct npa_cn20k_aq_enq_rsp {
 		struct npa_cn20k_aura_s aura;
 		/* Valid when op == READ and ctype == POOL */
 		struct npa_cn20k_pool_s pool;
+		/* Valid when op == READ and ctype == HALO */
+		struct npa_cn20k_halo_s halo;
 	};
 };
 
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu.h b/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
index a6183674c35f..010f0ce54127 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu.h
@@ -259,6 +259,7 @@ struct rvu_pfvf {
 	struct qmem	*pool_ctx;
 	struct qmem	*npa_qints_ctx;
 	unsigned long	*aura_bmap;
+	unsigned long	*halo_bmap;
 	unsigned long	*pool_bmap;
 
 	/* NIX contexts */
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npa.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npa.c
index 63c885e6ae2c..516ed0b75f50 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npa.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npa.c
@@ -12,6 +12,11 @@
 #include "rvu_reg.h"
 #include "rvu.h"
 
+static bool npa_ctype_invalid(struct rvu *rvu, int ctype)
+{
+	return !is_cn20k(rvu->pdev) && ctype == NPA_AQ_CTYPE_HALO;
+}
+
 static int npa_aq_enqueue_wait(struct rvu *rvu, struct rvu_block *block,
 			       struct npa_aq_inst_s *inst)
 {
@@ -58,6 +63,38 @@ static int npa_aq_enqueue_wait(struct rvu *rvu, struct rvu_block *block,
 	return 0;
 }
 
+/* Halo requests are handled as generic NPA requests, so both layouts must
+ * match.
+ */
+static_assert(offsetof(struct npa_cn20k_aq_enq_req, halo) ==
+	      offsetof(struct npa_aq_enq_req, pool));
+static_assert(offsetof(struct npa_cn20k_aq_enq_req, halo_mask) ==
+	      offsetof(struct npa_aq_enq_req, pool_mask));
+
+static const char *npa_ctx_name(u8 ctype)
+{
+	switch (ctype) {
+	case NPA_AQ_CTYPE_AURA:
+		return "Aura";
+	case NPA_AQ_CTYPE_POOL:
+		return "Pool";
+	case NPA_AQ_CTYPE_HALO:
+		return "Halo";
+	default:
+		return "Unknown";
+	}
+}
+
+/* Update the bitmap of enabled hw contexts after an INIT or WRITE */
+static void npa_update_ena_bmap(unsigned long *bmap, u32 id, u8 op,
+				u64 ena, u64 ena_mask)
+{
+	if (op == NPA_AQ_INSTOP_INIT && ena)
+		__set_bit(id, bmap);
+	if (op == NPA_AQ_INSTOP_WRITE && ena_mask)
+		__assign_bit(id, bmap, ena);
+}
+
 int rvu_npa_aq_enq_inst(struct rvu *rvu, struct npa_aq_enq_req *req,
 			struct npa_aq_enq_rsp *rsp)
 {
@@ -69,10 +106,10 @@ int rvu_npa_aq_enq_inst(struct rvu *rvu, struct npa_aq_enq_req *req,
 	struct admin_queue *aq;
 	struct rvu_pfvf *pfvf;
 	void *ctx, *mask;
-	bool ena;
 
 	pfvf = rvu_get_pfvf(rvu, pcifunc);
-	if (!pfvf->aura_ctx || req->aura_id >= pfvf->aura_ctx->qsize)
+	if (!pfvf->aura_ctx || req->aura_id >= pfvf->aura_ctx->qsize ||
+	    npa_ctype_invalid(rvu, req->ctype))
 		return NPA_AF_ERR_AQ_ENQUEUE;
 
 	blkaddr = rvu_get_blkaddr(rvu, BLKTYPE_NPA, pcifunc);
@@ -118,7 +155,7 @@ int rvu_npa_aq_enq_inst(struct rvu *rvu, struct npa_aq_enq_req *req,
 		if (req->ctype == NPA_AQ_CTYPE_AURA) {
 			memcpy(mask, &req->aura_mask, NIX_MAX_CTX_SIZE);
 			memcpy(ctx, &req->aura, NIX_MAX_CTX_SIZE);
-		} else {
+		} else { /* Applies to pool and halo since size is same */
 			memcpy(mask, &req->pool_mask, NIX_MAX_CTX_SIZE);
 			memcpy(ctx, &req->pool, NIX_MAX_CTX_SIZE);
 		}
@@ -133,7 +170,7 @@ int rvu_npa_aq_enq_inst(struct rvu *rvu, struct npa_aq_enq_req *req,
 			req->aura.pool_addr = pfvf->pool_ctx->iova +
 			(req->aura.pool_addr * pfvf->pool_ctx->entry_sz);
 			memcpy(ctx, &req->aura, NIX_MAX_CTX_SIZE);
-		} else { /* POOL's context */
+		} else { /* Applies to pool and halo since size is same */
 			memcpy(ctx, &req->pool, NIX_MAX_CTX_SIZE);
 		}
 		break;
@@ -159,28 +196,19 @@ int rvu_npa_aq_enq_inst(struct rvu *rvu, struct npa_aq_enq_req *req,
 		return rc;
 	}
 
-	/* Set aura bitmap if aura hw context is enabled */
+	/* Track which hw contexts are enabled */
 	if (req->ctype == NPA_AQ_CTYPE_AURA) {
-		if (req->op == NPA_AQ_INSTOP_INIT && req->aura.ena)
-			__set_bit(req->aura_id, pfvf->aura_bmap);
-		if (req->op == NPA_AQ_INSTOP_WRITE) {
-			ena = (req->aura.ena & req->aura_mask.ena) |
-				(test_bit(req->aura_id, pfvf->aura_bmap) &
-				~req->aura_mask.ena);
-			__assign_bit(req->aura_id, pfvf->aura_bmap, ena);
-		}
-	}
-
-	/* Set pool bitmap if pool hw context is enabled */
-	if (req->ctype == NPA_AQ_CTYPE_POOL) {
-		if (req->op == NPA_AQ_INSTOP_INIT && req->pool.ena)
-			__set_bit(req->aura_id, pfvf->pool_bmap);
-		if (req->op == NPA_AQ_INSTOP_WRITE) {
-			ena = (req->pool.ena & req->pool_mask.ena) |
-				(test_bit(req->aura_id, pfvf->pool_bmap) &
-				~req->pool_mask.ena);
-			__assign_bit(req->aura_id, pfvf->pool_bmap, ena);
-		}
+		npa_update_ena_bmap(pfvf->aura_bmap, req->aura_id, req->op,
+				    req->aura.ena, req->aura_mask.ena);
+	} else if (req->ctype == NPA_AQ_CTYPE_HALO) {
+		struct npa_cn20k_aq_enq_req *hreq =
+			(struct npa_cn20k_aq_enq_req *)req;
+
+		npa_update_ena_bmap(pfvf->halo_bmap, req->aura_id, req->op,
+				    hreq->halo.ena, hreq->halo_mask.ena);
+	} else if (req->ctype == NPA_AQ_CTYPE_POOL) {
+		npa_update_ena_bmap(pfvf->pool_bmap, req->aura_id, req->op,
+				    req->pool.ena, req->pool_mask.ena);
 	}
 	spin_unlock(&aq->lock);
 
@@ -189,7 +217,7 @@ int rvu_npa_aq_enq_inst(struct rvu *rvu, struct npa_aq_enq_req *req,
 		if (req->op == NPA_AQ_INSTOP_READ) {
 			if (req->ctype == NPA_AQ_CTYPE_AURA)
 				memcpy(&rsp->aura, ctx, NIX_MAX_CTX_SIZE);
-			else
+			else /* Applies to pool and halo since size is same */
 				memcpy(&rsp->pool, ctx, NIX_MAX_CTX_SIZE);
 		}
 	}
@@ -205,7 +233,8 @@ static int npa_lf_hwctx_disable(struct rvu *rvu, struct hwctx_disable_req *req)
 	int id, cnt = 0;
 	int err = 0, rc;
 
-	if (!pfvf->pool_ctx || !pfvf->aura_ctx)
+	if (!pfvf->pool_ctx || !pfvf->aura_ctx ||
+	    npa_ctype_invalid(rvu, req->ctype))
 		return NPA_AF_ERR_AQ_ENQUEUE;
 
 	memset(&aq_req, 0, sizeof(struct npa_aq_enq_req));
@@ -223,6 +252,23 @@ static int npa_lf_hwctx_disable(struct rvu *rvu, struct hwctx_disable_req *req)
 		aq_req.aura_mask.bp_ena = 1;
 		cnt = pfvf->aura_ctx->qsize;
 		bmap = pfvf->aura_bmap;
+	} else if (req->ctype == NPA_AQ_CTYPE_HALO) {
+		struct npa_cn20k_aq_enq_req *hreq =
+			(struct npa_cn20k_aq_enq_req *)&aq_req;
+
+		hreq->halo.ena = 0;
+		hreq->halo_mask.ena = 1;
+		/* Also stop backpressure, as done for an aura */
+		hreq->halo_mask.bp_ena_0 = 1;
+		hreq->halo_mask.bp_ena_1 = 1;
+		hreq->halo_mask.bp_ena_2 = 1;
+		hreq->halo_mask.bp_ena_3 = 1;
+		hreq->halo_mask.bp_ena_4 = 1;
+		hreq->halo_mask.bp_ena_5 = 1;
+		hreq->halo_mask.bp_ena_6 = 1;
+		hreq->halo_mask.bp_ena_7 = 1;
+		cnt = pfvf->aura_ctx->qsize;
+		bmap = pfvf->halo_bmap;
 	}
 
 	aq_req.ctype = req->ctype;
@@ -236,8 +282,7 @@ static int npa_lf_hwctx_disable(struct rvu *rvu, struct hwctx_disable_req *req)
 		if (rc) {
 			err = rc;
 			dev_err(rvu->dev, "Failed to disable %s:%d context\n",
-				(req->ctype == NPA_AQ_CTYPE_AURA) ?
-				"Aura" : "Pool", id);
+				npa_ctx_name(req->ctype), id);
 		}
 	}
 
@@ -263,8 +308,7 @@ static int npa_lf_hwctx_lockdown(struct rvu *rvu, struct npa_aq_enq_req *req)
 		dev_err(rvu->dev,
 			"PFUNC 0x%x: Failed to lock NPA context %s:%d\n",
 			req->hdr.pcifunc,
-			(req->ctype == NPA_AQ_CTYPE_AURA) ?
-			"Aura" : "Pool", req->aura_id);
+			npa_ctx_name(req->ctype), req->aura_id);
 	return err;
 }
 
@@ -301,6 +345,9 @@ static void npa_ctx_free(struct rvu *rvu, struct rvu_pfvf *pfvf)
 	kfree(pfvf->aura_bmap);
 	pfvf->aura_bmap = NULL;
 
+	kfree(pfvf->halo_bmap);
+	pfvf->halo_bmap = NULL;
+
 	qmem_free(rvu->dev, pfvf->aura_ctx);
 	pfvf->aura_ctx = NULL;
 
@@ -364,6 +411,13 @@ int rvu_mbox_handler_npa_lf_alloc(struct rvu *rvu,
 	if (!pfvf->aura_bmap)
 		goto free_mem;
 
+	if (is_cn20k(rvu->pdev)) {
+		pfvf->halo_bmap = kcalloc(NPA_AURA_COUNT(req->aura_sz),
+					  sizeof(long), GFP_KERNEL);
+		if (!pfvf->halo_bmap)
+			goto free_mem;
+	}
+
 	/* Alloc memory for pool HW contexts */
 	hwctx_size = 1UL << ((ctx_cfg >> 4) & 0xF);
 	err = qmem_alloc(rvu->dev, &pfvf->pool_ctx, req->nr_pools, hwctx_size);
@@ -552,6 +606,12 @@ void rvu_npa_lf_teardown(struct rvu *rvu, u16 pcifunc, int npalf)
 	ctx_req.ctype = NPA_AQ_CTYPE_AURA;
 	npa_lf_hwctx_disable(rvu, &ctx_req);
 
+	/* Disable all Halos */
+	if (is_cn20k(rvu->pdev)) {
+		ctx_req.ctype = NPA_AQ_CTYPE_HALO;
+		npa_lf_hwctx_disable(rvu, &ctx_req);
+	}
+
 	npa_ctx_free(rvu, pfvf);
 }
 
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_struct.h b/drivers/net/ethernet/marvell/octeontx2/af/rvu_struct.h
index 1e51ed197b29..2a732376a45d 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_struct.h
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_struct.h
@@ -130,6 +130,7 @@ enum npa_aq_comp {
 enum npa_aq_ctype {
 	NPA_AQ_CTYPE_AURA = 0x0,
 	NPA_AQ_CTYPE_POOL = 0x1,
+	NPA_AQ_CTYPE_HALO = 0x2,
 };
 
 /* NPA admin queue instruction opcodes */
-- 
2.43.0

