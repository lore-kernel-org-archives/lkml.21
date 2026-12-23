Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.148.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035430;
	b=jgCAuyw/IiYsX8BnBbjDuXG55ZbUoCWnihp87x0mt3snJfGO6kOkjCec2n11m0bHIGFl
	 al7ELn2Sdp3yF6fwnJMuoeCNY2ORYEIyIVYtinQGPk4e8rPUe/iJe41cZxedOSFv22Ewk
	 /6ykIM98N7txqdTU/C6kipPtcHH34tTOZZ7hAAaveerRwiMdRHP+X//3RNizsapHBDpPu
	 37WWi0R52Qp6S8D23SdxcBNspE8XgJO8TeiHm/9DY2ZT422TLC6VwBzHsrVu8HH5ZkjQf
	 4svpj88C1Tdwpaeu5ewl0B2u+8VvQpdnsz9jNoY/ifsj1A9oFIuhyjh1gLnV2fhB1eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version;
	bh=eI3TNFdDh9FxVidXAtmyNWzrU0ZubnPmyRLE6VQecwM=;
	b=mSFFKI5Ef/GqOkm20MsNwFCDjXgneTCs//Ol4ZFzTyJcCRHcmh0JRgri2HlnZL2uDSF8
	 KRfpl2VnzhYxK+BSxmA6H609WZMs1uE4Mox4tR8kkW57zZO/1s831XYJEl+m5eEE6b7jv
	 9R8gjQGq0rGi8+e71K/rFEytLIePj0JWb5RD4WZ53efMH8k1BjqM3rfWG0U8Ui2EEyzrd
	 QBQjSofwZTJqICw1VReXqSGudxN8XBzSSb35lrN/RfWQ9VYRXdzL+028HSv3+fGy6VMzE
	 E8j9jDSPIOdDfP9udWhdt6qyCTFUx3wTTzyYaYqZ48fTjhkEtZrKVUNdCmZs26sFzPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=marvell.com;
	spf=pass smtp.mailfrom=marvell.com;
	dkim=pass header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=QF4oabRU;
	arc=none smtp.remote-ip=67.231.148.174
Received: from mx0a-0016f401.pphosted.com (mx0a-0016f401.pphosted.com [67.231.148.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F8B3606A337;
	Wed, 23 Dec 2026 14:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F8B3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=marvell.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=marvell.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=marvell.com header.i=@marvell.com header.a=rsa-sha256 header.s=pfpt0220 header.b=QF4oabRU
Received: from pps.filterd (m0431384.ppops.net [127.0.0.1])
	by mx0a-0016f401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNCZJV3658983;
	Wed, 23 Dec 2026 06:16:57 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marvell.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pfpt0220; bh=e
	I3TNFdDh9FxVidXAtmyNWzrU0ZubnPmyRLE6VQecwM=; b=QF4oabRUtyfbqsxIJ
	xZvD2l4x7oEIVpOsReqS+UA0Yl/uvvwO3g3h9W4ZX1hoxtu7NkHIasOBCrH19jux
	PtmlbO9Q5Li2shROI7WTVYnBoCjI4rnBWtKXVnM4EwXQ1tSRbDl4L509ZHJyILP1
	LFf2+c9X/zYR2W0C9SJpLnveWhviHILFnMWQtqQhlviGGaxp7zFD85RmJyfwfRZM
	ZVxP0zRLYuwPee/6PH3fuFy5hFIxdSdFzNBEvz225ZAtqQwSVLu9A6JPxhVBOFMM
	cW2URZsxhF1zynO/MmTwS5pcQn7gPBE3jhCfB0bexHhjn3n416zBh9D2CKsYFBu/
	ly1yg==
Received: from dc6wp-exch02.marvell.com ([4.21.29.225])
	by mx0a-0016f401.pphosted.com (PPS) with ESMTPS id 4jqhjy5sqt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 06:16:57 -0800 (PST)
Received: from DC6WP-EXCH02.marvell.com (10.76.176.209) by
 DC6WP-EXCH02.marvell.com (10.76.176.209) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.17; Wed, 23 Dec 2026 06:16:56 -0800
Received: from maili.marvell.com (10.69.176.80) by DC6WP-EXCH02.marvell.com
 (10.76.176.209) with Microsoft SMTP Server id 15.2.2562.17 via Frontend
 Transport; Wed, 23 Dec 2026 06:16:56 -0800
Received: from hyd11181.caveonetworks.com (unknown [10.29.36.134])
	by maili.marvell.com (Postfix) with ESMTP id 707AD3F7075;
	Wed, 23 Dec 2026 06:16:52 -0800 (PST)
From: Nishok A <na@marvell.com>
To: <andrew+netdev@lunn.ch>, <davem@davemloft.net>, <edumazet@kernel.org>,
        <kuba@kernel.org>, <pabeni@redhat.com>, <sgoutham@marvell.com>,
        <rkannoth@marvell.com>, <gakula@marvell.com>, <bbhushan2@marvell.com>
CC: Subbaraya Sundeep <sbhatta@marvell.com>, <netdev@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>, Nishok A <na@marvell.com>
Subject: [net-next PATCH v7 1/4] octeontx2-af: Simplify NPA context writing and reading
Date: Wed, 23 Dec 2026 19:45:58 +0530
Message-ID: <20261223141607.2146054-2-na@marvell.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA1NCBTYWx0ZWRfX8M0o44c1tN0n
 VYTv5hiXt9XridFXCacuuZrbSExwjp5d9skYiisl6fMoDpAFh6sBmhjIs9tru5rVKhhkCWSEjtK
 MK+0H1L1+yrhNRnTthDwDuu1zyQJlFEajhYX9WmTijCf70mrrL5+5vYJj38N8MOyNwttgwr9vEy
 NT3bGgGQyntf6GJg7ZUB1KA8/4ZYMZVyrsULQJMKB7TYxBv8YcwMNsVbadL08yMCg3oD/ZRtuS9
 ot4q56pHy05Y7oO/TfnO/rQYQSfI1kujo+ig7wR7cVmr7IIX5iXgmBd3j2vze3QLwELBSfcwXRM
 BSTrkpbQ7/BsoaSyj2J2DkmC767nQ6BuSQoiWIe0e3bLof4KsO1KOzUyXAF53Ww2QTf5WStsXlu
 yBhDkGz2FtTy2nCwK2nGXgvsC9GbqSBPMahqNRel6+QGVY6Qf6qpOxhyYH7K1jswFc6CK3p5OK5
 CsqBqY2HGzRNwT9hloQ==
X-Authority-Analysis: v=2.4 cv=b70ncdGx c=1 sm=1 tr=0 ts=6b2bd7d9 cx=c_pps
 a=gIfcoYsirJbf48DBMSPrZA==:117 a=gIfcoYsirJbf48DBMSPrZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=l0iWHRpgs5sLHlkKQ1IR:22
 a=TtqV-g6YmW1Jfm2GSLaY:22 a=M5GUcnROAAAA:8 a=mNpYCGKi7hMDfxw8H_gA:9
 a=OBjm3rFKGHvpk9ecZwUJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA1NCBTYWx0ZWRfX38N+mGJ91r1t
 fvMJoRmVZDwo16GDHMhsV6K0EbDGeGQhKIzC/Ms03cEi6qTgqVKFQT+4eiiMv68nbZA1eentNz/
 +MzIFjTHwqOM5z+1Xb0B9WBoJqG4VaU=
X-Proofpoint-GUID: VSrhjAvJaHdD74c7rmG3AQuhw6v2JZ-9
X-Proofpoint-ORIG-GUID: VSrhjAvJaHdD74c7rmG3AQuhw6v2JZ-9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-23_01,2025-10-01_01

From: Subbaraya Sundeep <sbhatta@marvell.com>

Simplify NPA context reading and writing by using hardware
maximum context size instead of using individual sizes of
each context type, to have a uniform size and convention across
contexts. NIX_MAX_CTX_SIZE (128 bytes) is reused for this, as the NIX
code already does.

struct npa_aura_s is padded from 64 to 128 bytes so that the 128 byte
copies stay within the object size under FORTIFY_SOURCE. As a result,
aura WRITE and INIT also copy the padding bytes supplied by the
requester into the AQ result memory. The mailbox layout is unchanged, as
the request unions were already 128 bytes wide.

Signed-off-by: Subbaraya Sundeep <sbhatta@marvell.com>
Signed-off-by: Nishok A <na@marvell.com>
---
 .../ethernet/marvell/octeontx2/af/rvu_npa.c   | 20 ++++++++-----------
 .../marvell/octeontx2/af/rvu_struct.h         |  6 ++++++
 2 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npa.c b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npa.c
index 334dc3e888f4..63c885e6ae2c 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_npa.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_npa.c
@@ -116,13 +116,11 @@ int rvu_npa_aq_enq_inst(struct rvu *rvu, struct npa_aq_enq_req *req,
 	case NPA_AQ_INSTOP_WRITE:
 		/* Copy context and write mask */
 		if (req->ctype == NPA_AQ_CTYPE_AURA) {
-			memcpy(mask, &req->aura_mask,
-			       sizeof(struct npa_aura_s));
-			memcpy(ctx, &req->aura, sizeof(struct npa_aura_s));
+			memcpy(mask, &req->aura_mask, NIX_MAX_CTX_SIZE);
+			memcpy(ctx, &req->aura, NIX_MAX_CTX_SIZE);
 		} else {
-			memcpy(mask, &req->pool_mask,
-			       sizeof(struct npa_pool_s));
-			memcpy(ctx, &req->pool, sizeof(struct npa_pool_s));
+			memcpy(mask, &req->pool_mask, NIX_MAX_CTX_SIZE);
+			memcpy(ctx, &req->pool, NIX_MAX_CTX_SIZE);
 		}
 		break;
 	case NPA_AQ_INSTOP_INIT:
@@ -134,9 +132,9 @@ int rvu_npa_aq_enq_inst(struct rvu *rvu, struct npa_aq_enq_req *req,
 			/* Set pool's context address */
 			req->aura.pool_addr = pfvf->pool_ctx->iova +
 			(req->aura.pool_addr * pfvf->pool_ctx->entry_sz);
-			memcpy(ctx, &req->aura, sizeof(struct npa_aura_s));
+			memcpy(ctx, &req->aura, NIX_MAX_CTX_SIZE);
 		} else { /* POOL's context */
-			memcpy(ctx, &req->pool, sizeof(struct npa_pool_s));
+			memcpy(ctx, &req->pool, NIX_MAX_CTX_SIZE);
 		}
 		break;
 	case NPA_AQ_INSTOP_NOP:
@@ -190,11 +188,9 @@ int rvu_npa_aq_enq_inst(struct rvu *rvu, struct npa_aq_enq_req *req,
 		/* Copy read context into mailbox */
 		if (req->op == NPA_AQ_INSTOP_READ) {
 			if (req->ctype == NPA_AQ_CTYPE_AURA)
-				memcpy(&rsp->aura, ctx,
-				       sizeof(struct npa_aura_s));
+				memcpy(&rsp->aura, ctx, NIX_MAX_CTX_SIZE);
 			else
-				memcpy(&rsp->pool, ctx,
-				       sizeof(struct npa_pool_s));
+				memcpy(&rsp->pool, ctx, NIX_MAX_CTX_SIZE);
 		}
 	}
 
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/rvu_struct.h b/drivers/net/ethernet/marvell/octeontx2/af/rvu_struct.h
index 8e868f815de1..1e51ed197b29 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/rvu_struct.h
+++ b/drivers/net/ethernet/marvell/octeontx2/af/rvu_struct.h
@@ -227,8 +227,12 @@ struct npa_aura_s {
 	u64 fc_msh_dst            : 11;
 	u64 reserved_435_447      : 13;
 	u64 reserved_448_511;		/* W7 */
+	/* Ensure all context sizes are 128 bytes */
+	u64 padding[8];
 };
 
+static_assert(sizeof(struct npa_aura_s) == NIX_MAX_CTX_SIZE);
+
 struct npa_pool_s {
 	u64 stack_base;			/* W0 */
 	u64 ena                   : 1;
@@ -285,6 +289,8 @@ struct npa_pool_s {
 	u64 reserved_960_1023;		/* W15 */
 };
 
+static_assert(sizeof(struct npa_pool_s) == NIX_MAX_CTX_SIZE);
+
 /* NIX admin queue completion status */
 enum nix_aq_comp {
 	NIX_AQ_COMP_NOTDONE        = 0x0,
-- 
2.43.0

