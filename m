Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935656;
	b=NETkhAOQ5PbYwStM8pyK1xzcfnGo87CI6+v+AGc2Stsi0CFNOLXCc47pXcIIC+xjyLbY
	 T8q63tvrMUTSHBUbzk6KknJC/sk6djYzshQAlwCcItehaPku6FJz0oOSNUEEDdRk1Q+8W
	 vG/yPJH/LIFoODGXWLnv7szFiE1s/yfk3rIhX6CxCrB6AaB7onuEQVDJUBCQxvNfMkGDc
	 iijnmEs21PJEa0CkxWVIe8zZftaS93SxuUdywtB7VVLUoWajdzY1lh27HlWllfXcI4uWn
	 dsI/bS+VORh5wXB8ZwFFLnC4vtSVJeYR5K8RYYoYK9WmCRfzEXEqnVVMYgaUMRKAvQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IqbUTBwwlVL1I6ACogrgKRpwhl1nAp67y6vH/9E4MS4=;
	b=N5E7gMvHi5D/6atlHZfPBDKzJ9QF6xsO8RFA/OZHQWrrqvxkw2OrZCqfmLrXwM3dX13N
	 fxP8AhjrAgD7cOQb15XTrC9oBUuwbwQ05ySk/FCg1/H6l+ntFWekitdrwLKdDz4Var/8S
	 XuzwO4geCUZNau2K2DQvUBJFIzjZCOFpLs9yjYcm9gjdSayDhmXvm5EKCITuR+AI/HHZV
	 RSkDfIRyc3GR5w//dfzJwNJob+JyXkxstX5h93cpXNK1rgtUl2SPaxMEMD4W7ATz/kges
	 0u3EWPocjU3P0txu1O1xqf3Dm/nsETiy4aieYH/TySnetZf51ra/3HQPxL538MIbs3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQOiMQT9;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE48606A334
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE48606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pQOiMQT9
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6d30bdc64cdso529799a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935654; x=1798540454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IqbUTBwwlVL1I6ACogrgKRpwhl1nAp67y6vH/9E4MS4=;
        b=pQOiMQT9WEueYa0gKTb818P1wW5z1OzjN/7cHIjwf9Wrg06FGnR3zg4GSwUAWlwiIt
         CC6nRGhHua0JkXtmkEEsk5LwGgyO9CrnCIdF2w+jip3fmizDBzK2QnP/bqHN3ulAQUqg
         xQ9fuYXJoAsTANSTuAa9tB/CYbTcorLjF+zsvmOPnegccljJ7PBeb39MxN0osbK+PZ4f
         2ynuxvVgWZ/+lPMsO6olebKv4jxwl/6EDa3StV+37zATfkzHK2pSSl43yeuh5tL3RGc6
         TpMlBYKVF+ztAsgQxSdS+JHbgxgFFJTr9CgtJpi7T6GttNFrO1jixnBsI9WVYzIr7hyV
         3F3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935654; x=1798540454;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IqbUTBwwlVL1I6ACogrgKRpwhl1nAp67y6vH/9E4MS4=;
        b=ATzADKj5PyZXjK9ZkUSg82+/02pa1U6HNbAqJ0fwYXpHJhje6/CgMXrD70jsrAFpnr
         fG3f4q/LjRxHrFlBAe+tv+TtSHtk9knqsB9fhvsf/iidqPZBN7IPXy6HLopXpQYvRo8P
         ZTh2pW8bIbe1h8gvG2Wypw5ZCoeAtg6zujWO7CCZjibtmsPcsnzCmnkjzNETUBLA8EUR
         twbleZEffmA4kV22LOBt4Lpmm8Qvrt1Raw6I8J+9ST1oQEktkv/fRRk0e7qPjQ7S66ir
         iwcgouv7D2m2HI0CPpuWvWrK/nSn9+YUJXa3ELCr+KGWhaXhc6BVppaVj3WtrsmkEQoU
         Tg5w==
X-Forwarded-Encrypted: i=1; AL+hErHayjFE9RO1xKHM4JiYrdLIswe0NBhjai7JXoYlrdM2r6Vvdnb0wXFltTFGCMlKdImYlM/yX4R3tKCw1AQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCPd/Ke8I/XLIU38B4ul5sJqu9e7avrwvbfD5+jqB7ulHzFhzp
	KGoLrJQqhIPBOVJYnattNkAF10s2ekp4li/zkXiHp33D4zjYuha3fOu3
X-Gm-Gg: AZFdTZdJHGQY6ZsdufWh9rvbJWA9hILBtlKNv3APaTWC/eNOSx3nyMC47FvD5Lbe4cV
	29RtmtLySlLW84DwBdMVWBlyS2I2Qbk9M1Ror+OoG9eaHE3yJSBUBnWQDbCqM+itZ132AX+wPVj
	v1kX7ipe3ywLsHZqKk0DsdNxZWiV9wecAhXG4KbKJk70NQmIOVsfwfP5ZAPzcVbt9pVgid3YAwa
	AUXAhlgNSrMoy4B85xfFv9aZKtT9p0IHJ7YKOSg+exRFQbI61YjFykIz5qqU+sLD94jeE0CaSyO
	ERamEvTEBB1zQDc4s85tBzIlD3ipitYI7NZebqKNYpE1ZXD4kp9qXiFnzLHBVHhM9OLHDta8fD6
	KBUH7KtAjRcWCGnzup6JFFJVdpEVJlQ40q2Bxz154nylUoXNt9BH5J9fROjovSsjUZWnzppkQZ0
	+BTZol+ifq+ldTpYDbickjVwz4qlYQffMhL3XX0gsziEWbaEqtzBiw/2FHyNPFyxQKKE7QybSuS
	PB6NpClEIHclla7MmjRDXhszhi0ujn2HUZU/M7Ej/AmCIjJT8vsrys+FbCl1RtD4Ayk7ngsXfoe
	+Bvkx88m/ez/Qcd445Hv/7ee/dXJCd3NQ/WmSZoIfRrmyQbVSef2OAMxnpUBzg==
X-Received: by 2002:a05:6402:241d:b0:6b7:8591:4824 with SMTP id 4fb4d7f45d1cf-6d3002764c9mr928507a12.37.1797935654378;
        Tue, 22 Dec 2026 02:34:14 -0800 (PST)
Received: from localhost.localdomain ([179.253.227.1])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d01122a70dsm1796593a12.5.2026.12.22.02.34.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:34:13 -0800 (PST)
From: Haibo Zeng <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/4] pnfs/blocklayout: Bound recursive volume expansion during deviceid parse
Date: Tue, 22 Dec 2026 18:33:22 +0800
Message-ID: <20261222103322.8260-5-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222103322.8260-1-coderzeng@gmail.com>
References: <20261222103322.8260-1-coderzeng@gmail.com>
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

Child-index ordering prevents cycles in bl_parse_deviceid(), but
bl_parse_concat() and bl_parse_stripe() still allocate and parse a new
pnfs_block_dev subtree for each child reference (while bl_parse_slice()
reuses the current node). An acyclic DAG where each compound volume
references the lower layer multiple times can still expand
exponentially, and a long slice chain can recurse deeply on the kernel
stack.

Track recursion depth and a volume parse budget (ctx->nr_parsed, the
number of bl_parse_deviceid() entries) in struct bl_parse_ctx, bounded
by PNFS_BLOCK_MAX_DEPTH (8) and PNFS_BLOCK_MAX_VOLUMES (256).

Fixes: 5c83746a0cf2 ("pnfs/blocklayout: in-kernel GETDEVICEINFO XDR parsing")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Changes in v2:
- Adjusted parameter and continuation-line indentation to match the
  two-tab style preserved in patch 3/4 (no functional change), and
  added Christoph Hellwig's Reviewed-by tag.
- v1: https://lore.kernel.org/linux-nfs/20261214104059.215469-4-coderzeng@gmail.com/

Tested on 7.4.0-rc6 in QEMU (CONFIG_KASAN=y): a 6-volume shared-child
DAG (vol[0] SCSI, vol[1..5] concat each referencing vol[k-1] 64 times)
returns -EINVAL once ctx->nr_parsed reaches 256; the 65-volume 3-layer
slice+stripe topology (65 parsed entries, depth 3) still succeeds.

 fs/nfs/blocklayout/blocklayout.h |  9 ++++++
 fs/nfs/blocklayout/dev.c         | 53 ++++++++++++++++++++------------
 2 files changed, 42 insertions(+), 20 deletions(-)

diff --git a/fs/nfs/blocklayout/blocklayout.h b/fs/nfs/blocklayout/blocklayout.h
index 8a0b4e0d7..108faea4d 100644
--- a/fs/nfs/blocklayout/blocklayout.h
+++ b/fs/nfs/blocklayout/blocklayout.h
@@ -49,6 +49,15 @@ struct pnfs_block_dev;
 #define PNFS_BLOCK_MAX_UUIDS	4
 #define PNFS_BLOCK_MAX_DEVICES	64
 
+/*
+ * Upper caps for volume nesting depth and recursive volume parse budget
+ * to bound kernel stack usage and prevent exponential expansion when
+ * compound volumes share child references.
+ * Not actually limited by the protocol.
+ */
+#define PNFS_BLOCK_MAX_DEPTH	8
+#define PNFS_BLOCK_MAX_VOLUMES	256
+
 /*
  * Random upper cap for the uuid length to avoid unbounded allocation.
  * Not actually limited by the protocol.
diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
index 6a415061c..14c1a738b 100644
--- a/fs/nfs/blocklayout/dev.c
+++ b/fs/nfs/blocklayout/dev.c
@@ -299,9 +299,14 @@ static bool bl_map_stripe(struct pnfs_block_dev *dev, u64 offset,
 	return true;
 }
 
+struct bl_parse_ctx {
+	struct pnfs_block_volume	*volumes;
+	u32				nr_parsed;
+};
+
 static int
 bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask);
+		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask);
 
 #ifdef CONFIG_PNFS_BLOCK_LAYOUT
 static int
@@ -482,15 +487,16 @@ bl_parse_scsi(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
+		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
 {
-	struct pnfs_block_volume *v = &volumes[idx];
+	struct pnfs_block_volume *v = &ctx->volumes[idx];
 	int ret;
 
 	if (v->slice.volume >= idx)
 		return -EINVAL;
 
-	ret = bl_parse_deviceid(server, d, volumes, v->slice.volume, gfp_mask);
+	ret = bl_parse_deviceid(server, d, ctx, v->slice.volume, depth + 1,
+			gfp_mask);
 	if (ret)
 		return ret;
 
@@ -501,9 +507,9 @@ bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
+		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
 {
-	struct pnfs_block_volume *v = &volumes[idx];
+	struct pnfs_block_volume *v = &ctx->volumes[idx];
 	u64 len = 0;
 	u32 i;
 	int ret;
@@ -521,8 +527,8 @@ bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
 		return -ENOMEM;
 
 	for (i = 0; i < v->concat.volumes_count; i++) {
-		ret = bl_parse_deviceid(server, &d->children[i],
-				volumes, v->concat.volumes[i], gfp_mask);
+		ret = bl_parse_deviceid(server, &d->children[i], ctx,
+				v->concat.volumes[i], depth + 1, gfp_mask);
 		if (ret) {
 			bl_free_device(&d->children[i]);
 			bl_free_device(d);
@@ -541,9 +547,9 @@ bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
+		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
 {
-	struct pnfs_block_volume *v = &volumes[idx];
+	struct pnfs_block_volume *v = &ctx->volumes[idx];
 	u64 len = 0;
 	u32 i;
 	int ret;
@@ -561,8 +567,8 @@ bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
 		return -ENOMEM;
 
 	for (i = 0; i < v->stripe.volumes_count; i++) {
-		ret = bl_parse_deviceid(server, &d->children[i],
-				volumes, v->stripe.volumes[i], gfp_mask);
+		ret = bl_parse_deviceid(server, &d->children[i], ctx,
+				v->stripe.volumes[i], depth + 1, gfp_mask);
 		if (ret) {
 			bl_free_device(&d->children[i]);
 			bl_free_device(d);
@@ -584,21 +590,26 @@ bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
+		struct bl_parse_ctx *ctx, u32 idx, u32 depth, gfp_t gfp_mask)
 {
-	d->type = volumes[idx].type;
+	if (depth >= PNFS_BLOCK_MAX_DEPTH ||
+	    ctx->nr_parsed >= PNFS_BLOCK_MAX_VOLUMES)
+		return -EINVAL;
+	ctx->nr_parsed++;
+
+	d->type = ctx->volumes[idx].type;
 
 	switch (d->type) {
 	case PNFS_BLOCK_VOLUME_SIMPLE:
-		return bl_parse_simple(server, d, volumes, idx, gfp_mask);
+		return bl_parse_simple(server, d, ctx->volumes, idx, gfp_mask);
 	case PNFS_BLOCK_VOLUME_SLICE:
-		return bl_parse_slice(server, d, volumes, idx, gfp_mask);
+		return bl_parse_slice(server, d, ctx, idx, depth, gfp_mask);
 	case PNFS_BLOCK_VOLUME_CONCAT:
-		return bl_parse_concat(server, d, volumes, idx, gfp_mask);
+		return bl_parse_concat(server, d, ctx, idx, depth, gfp_mask);
 	case PNFS_BLOCK_VOLUME_STRIPE:
-		return bl_parse_stripe(server, d, volumes, idx, gfp_mask);
+		return bl_parse_stripe(server, d, ctx, idx, depth, gfp_mask);
 	case PNFS_BLOCK_VOLUME_SCSI:
-		return bl_parse_scsi(server, d, volumes, idx, gfp_mask);
+		return bl_parse_scsi(server, d, ctx->volumes, idx, gfp_mask);
 	default:
 		dprintk("unsupported volume type: %d\n", d->type);
 		return -EIO;
@@ -611,6 +622,7 @@ bl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 {
 	struct nfs4_deviceid_node *node = NULL;
 	struct pnfs_block_volume *volumes;
+	struct bl_parse_ctx ctx = {};
 	struct pnfs_block_dev *top;
 	struct xdr_stream xdr;
 	struct xdr_buf buf;
@@ -648,7 +660,8 @@ bl_alloc_deviceid_node(struct nfs_server *server, struct pnfs_device *pdev,
 	if (!top)
 		goto out_free_volumes;
 
-	ret = bl_parse_deviceid(server, top, volumes, nr_volumes - 1, gfp_mask);
+	ctx.volumes = volumes;
+	ret = bl_parse_deviceid(server, top, &ctx, nr_volumes - 1, 0, gfp_mask);
 
 	node = &top->node;
 	nfs4_init_deviceid_node(node, server, &pdev->dev_id);
-- 
2.43.0

