Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244906;
	b=yS8GhUJxrmeUvWT9PuzuVw4pVZCWuMcfyoO4nownC+I/FrEIUz//kfbjqC62CGVhUlJA
	 nTqE+NdCO1mCIpyllXfIZ2iBc6hSuPaBRxjVAFUWcBf/e3IYbyL4DYUiB34Gq2JdfC10n
	 LCqjlrvPibW4o1X20iCH7vJIvCHzoD7IdeuXtBeeeK2B5QM5W7Hc+9y41UiP0HPbpM5Ss
	 iAbkE09//CyaL1Tiyz/Ju6Z03TY8E+K+/uphq974SfNG2mwigGc73vrRHC2/fDnxd4/mw
	 J1yxj0YaBRWrag9Pfe1GV2JtvK06tnaDzhPX2SecbJr9OCxVJkY/5utbq0B8WKWxe5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lodiSmeWtVl2D5W2Ai6JoIPwpf+byvIKuOd5REdWLpM=;
	b=4mCpt66OuJXRLeW8fXsukechi1WPHfpSvjzMcwKyw7UvbkqzagHUqIPu8CN5h24IGw+p
	 tRK5Ip+d0pe3g4y/SZqaEewH7nyY9mL4YYNxbZ1A/gGHK7tF9MNj6BhaLc4KcPDJSDEkH
	 840+dhGGQR2CvvYwOpShfPhmIKg2xTrAwi4ghUWl2k3CibtGEX1qrgtOQrmeZmankb3rI
	 aGAWcmmjC1DtlPIhrH97Mft9xWkxTwcq7+GnSxNw4wIpDNE8nE68YClqkwrjtKUUEWA3p
	 wfunmj6nCzxoNzUKw1IJPn5R8IE++v4t7percTrOCJv1x6uXV6WJxaUvSpSP0Q/I7Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw1yIZwS;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E157606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E157606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pw1yIZwS
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so5283474a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244904; x=1797849704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lodiSmeWtVl2D5W2Ai6JoIPwpf+byvIKuOd5REdWLpM=;
        b=Pw1yIZwSSeFNhIo1bAAQu0rD1GfBtWG70gcmm2XvUgNzWyDrneCb5cnJNQ4eQSJpYQ
         nBgJNQf9BRNMwSMM9WDaFUyJ6Wb3Ojqlbvem+WVZIryRcklfXybQOd7JnK6aspV9tmXr
         2VkhWPj6OC8usad/yjFR7jzYY+r9wxgq4Xn1JLj4IX2I6SfmHWLW++CWWPUd2wnc/4yD
         xn3MlvDWmDujMA1cCM5Rz40Cfk10WdMnNSgXDsC9niqqR2FCwMs7PwRd2Pw+Jicg0+cz
         rKqbhayi3sKynNrOeeLpBVIEnkwi71shGiGQq7jXpK7qbgeumBpOUAOai+BPWI5u34EF
         y/wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244904; x=1797849704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lodiSmeWtVl2D5W2Ai6JoIPwpf+byvIKuOd5REdWLpM=;
        b=dNWCgxjJ1y1PNOdWigpup8TEHZKgfIW/l2Bi0w05Wp6vbaV6LVwRuOZyFOW7U+vk/E
         eiHQcWeuok97yiOdJL5smHAJQzV8+72idDv7z7jb9uSX7726G7yOCDKrJj6gZc2dEuSv
         b/3F0tPyjJie6Y0OpuZPUqCKUTGv/CIyonLkDOD+IqAUkMvqgJj2FiOgl/vb6CLbeJGC
         Kbt8NoVkazuCnCfY++ogxIiACITrlFlQCLS12s/monhwt+PozdAjSReQR+XtlHBoB+fd
         rIqABZWtlNdAVJWVq/bDiFheW9aZIEzZ6RHqx0jaXeeKDDWaVnWrvC5ewt2C05smroY6
         0Cwg==
X-Forwarded-Encrypted: i=1; AL+hErFvawF2AUIs3jWhk/vYGTTZ6fKKT9uQ3U6fpVIGArHGYh7EfH+vEDjM0kh9IueSZgnY1T/fo1ACaOBr/go=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8Nn3EAOWpgIQSYV9+KDTh2KKTcmaqn2/C4+2PBh5+m8aFVrGv
	CjCBS+5wD58wfFHYnp13L4020C1HryWbOX4ZbSmjM11exAiuDnINdssQ
X-Gm-Gg: AZFdTZfVegj8rsBaMwLNR4LnRDAEFOFePnaDjJ6uZNqdK1rrNaUEgQLlEE3FJDNLfHt
	ebR5PmZxQPYgIiaqQtlUi6Z9QZBPDTjz0F1gdifdnaUwI+oDiFrda6Ih+LhNq8qQWgROBOvnlD+
	8DMN8mL5qsIUhLfac+Wtj7ieabMF0WFhd39EPpeWFzhG7+bRfjpyTaC5WJ0GTTUvQFZfPm3cBDA
	60s88XqYwDOiR/e/TD8zVSSkwQqEaYbgQAJHbdnI/Nryn1at3i+nkiBk/jrpblGqHZvbHVV35iy
	9WplbY4TbVkyBoVeiB3WqGrUDqxfPkvd8hJWeeL+VW9vIjbui2fijOZq67uM/uefODruSTK+24h
	qQiSiiSsPwWuLzfO2hGFpzCCtW/XRf7yzHGTAQM0ZMx2wj9celx4U1dra679bMptK5jgw/9mZkt
	m3y4lJ2RlznNeuQ1z46YvSHAyvzUxS79f3VVx/FdWuFi318MbMUoqFHTm6BOHuSi69shyh388xl
	LzfTH5JdTGMjMrWpSSh5IczKTrwbHyn2U29KZtPf86qD+DWjKlnJN9CsUUFq8yV1El+f6TwkITJ
	65XPEibBTWUHw/CUq8txUa7b0We7fvnUx1iErm3asRDwUhc9D1oSL7b8/89ac03zslzAAYi8FA=
	=
X-Received: by 2002:a17:907:d2a:b0:c55:5ff7:b065 with SMTP id a640c23a62f3a-c55edd7602fmr387993666b.13.1797244903711;
        Mon, 14 Dec 2026 02:41:43 -0800 (PST)
Received: from localhost.localdomain (173.242.112.181.16clouds.com. [173.242.112.181])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f61sm162985166b.18.2026.12.14.02.41.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:41:43 -0800 (PST)
From: VeroFess <coderzeng@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Christoph Hellwig <hch@lst.de>,
	Piyus Kedia <piyus@iiitd.ac.in>,
	Kapil Vaswani <kapil@presceralabs.ai>,
	Werner Kasselman <werner@verivus.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/4] pnfs/blocklayout: Enforce topological volume ordering and non-empty concat
Date: Mon, 14 Dec 2026 18:40:58 +0800
Message-ID: <20261214104059.215469-3-coderzeng@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214104059.215469-1-coderzeng@gmail.com>
References: <20261214104059.215469-1-coderzeng@gmail.com>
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

From: Haibo Zeng <coderzeng@gmail.com>

RFC 5663 Section 2.2.2 and RFC 8154 Section 2.3.2 require compound
volumes (slice, concat, stripe) in a device address to reference lower
indices in the volume array. bl_parse_slice(), bl_parse_concat(), and
bl_parse_stripe() pass decoded child indices directly to
bl_parse_deviceid() without bounds or ordering checks, which permits
out-of-bounds reads on volumes[] and cyclic recursion.
bl_parse_concat() also accepts volumes_count == 0 and allocates
ZERO_SIZE_PTR for d->children.

Change idx to u32, check that every child index is strictly less than
idx before recursing, and reject empty concat volume lists before
allocating d->children.

Found by static analysis (Invar Verifier).

Fixes: 5c83746a0cf2 ("pnfs/blocklayout: in-kernel GETDEVICEINFO XDR parsing")
Cc: stable@vger.kernel.org
Signed-off-by: Haibo Zeng <coderzeng@gmail.com>
---
Follows up on Piyus Kedia and Kapil Vaswani's Dec 7 bounds-check patch
(https://lore.kernel.org/linux-nfs/20261207170716.2905979-1-piyus@iiitd.ac.in/),
which noted that cyclic self-references still needed a separate check.

Verification summary:
  Entry:    bl_parse_slice() (:490), bl_parse_concat() (:513), bl_parse_stripe() (:548)
  Property: 0 <= child_idx < idx < nr_volumes and v->concat.volumes_count > 0
  Path:     unchecked XDR child index -> bl_parse_deviceid() -> volumes[idx] (:573)

Tested on 7.4.0-rc6 in QEMU (CONFIG_KASAN=y): out-of-bounds child
indices in slice/concat/stripe, forward references
(vol[2]->vol[0]->vol[1]), self-cycles (vol[1]->vol[1]), and empty
concat volumes all return -EINVAL.

 fs/nfs/blocklayout/dev.c | 36 +++++++++++++++++++++++++++---------
 1 file changed, 27 insertions(+), 9 deletions(-)

diff --git a/fs/nfs/blocklayout/dev.c b/fs/nfs/blocklayout/dev.c
index b966186bd..f5b257cb8 100644
--- a/fs/nfs/blocklayout/dev.c
+++ b/fs/nfs/blocklayout/dev.c
@@ -301,7 +301,7 @@ static bool bl_map_stripe(struct pnfs_block_dev *dev, u64 offset,
 
 static int
 bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask);
+		  struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask);
 
 #ifdef CONFIG_PNFS_BLOCK_LAYOUT
 static int
@@ -482,11 +482,14 @@ bl_parse_scsi(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+	       struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	struct pnfs_block_volume *v = &volumes[idx];
 	int ret;
 
+	if (v->slice.volume >= idx)
+		return -EINVAL;
+
 	ret = bl_parse_deviceid(server, d, volumes, v->slice.volume, gfp_mask);
 	if (ret)
 		return ret;
@@ -498,11 +501,19 @@ bl_parse_slice(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	struct pnfs_block_volume *v = &volumes[idx];
 	u64 len = 0;
-	int ret, i;
+	u32 i;
+	int ret;
+
+	if (!v->concat.volumes_count)
+		return -EINVAL;
+	for (i = 0; i < v->concat.volumes_count; i++) {
+		if (v->concat.volumes[i] >= idx)
+			return -EINVAL;
+	}
 
 	d->children = kzalloc_objs(struct pnfs_block_dev,
 				   v->concat.volumes_count, gfp_mask);
@@ -511,7 +522,8 @@ bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
 
 	for (i = 0; i < v->concat.volumes_count; i++) {
 		ret = bl_parse_deviceid(server, &d->children[i],
-				volumes, v->concat.volumes[i], gfp_mask);
+					volumes, v->concat.volumes[i],
+					gfp_mask);
 		if (ret) {
 			bl_free_device(&d->children[i]);
 			bl_free_device(d);
@@ -530,14 +542,19 @@ bl_parse_concat(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+		struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	struct pnfs_block_volume *v = &volumes[idx];
 	u64 len = 0;
-	int ret, i;
+	u32 i;
+	int ret;
 
 	if (!v->stripe.chunk_size || !v->stripe.volumes_count)
 		return -EINVAL;
+	for (i = 0; i < v->stripe.volumes_count; i++) {
+		if (v->stripe.volumes[i] >= idx)
+			return -EINVAL;
+	}
 
 	d->children = kzalloc_objs(struct pnfs_block_dev,
 				   v->stripe.volumes_count, gfp_mask);
@@ -546,7 +563,8 @@ bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
 
 	for (i = 0; i < v->stripe.volumes_count; i++) {
 		ret = bl_parse_deviceid(server, &d->children[i],
-				volumes, v->stripe.volumes[i], gfp_mask);
+					volumes, v->stripe.volumes[i],
+					gfp_mask);
 		if (ret) {
 			bl_free_device(&d->children[i]);
 			bl_free_device(d);
@@ -568,7 +586,7 @@ bl_parse_stripe(struct nfs_server *server, struct pnfs_block_dev *d,
 
 static int
 bl_parse_deviceid(struct nfs_server *server, struct pnfs_block_dev *d,
-		struct pnfs_block_volume *volumes, int idx, gfp_t gfp_mask)
+		  struct pnfs_block_volume *volumes, u32 idx, gfp_t gfp_mask)
 {
 	d->type = volumes[idx].type;
 
-- 
2.43.0

