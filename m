Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827243;
	b=WtQ+9NJIUj388WG/TyNKMfgEp/S1v1jcNj+7t6ZSPu40+qKNfGM5bhgFPBPJgCtr61bh
	 T5xYOjiqbAFJRrTN7JRQihF5SisPCP0Kt2El7kyO0jbIm2F9tpnVDZvwuOYA2k4XrShve
	 V9krBpbiZ/NIMDZOM42EsdQLbNYcCJqxv/Vlo4b21KGAeQiX98uOg0Ae70wabXijxSFhu
	 BzoZ3XCIUaM0nGvDn2CwZYsaI4dof6LbhA+uxIYTxEQoipiB6fLRBnFkbXUhLtwibmViR
	 MgBnSAXzynae5gLMwCp1geQwwkm8GZH2i4fBJFHQcdPMKIDCtAoL1SZdZm3tYF6n2zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pTo/6PZbtKztbkpVbiWZOCtdsudkmTr9eEbUYuxJPFU=;
	b=kDI05yUZH7PS7VKBZr5VSWD+8k4dFKQt5lX9BOpwMRQis9Z9XK15IFOfiUjCV7N7e/xp
	 qBcENJlZz3WrGPdOS4oSZRzyHa9Ceq1MuWXZ95vBI5nVHDQeGnm5F0qgqTJv5MKGltmXj
	 lo3HHsS6JS38euKaeDg4DkyuX+mr3Ustnbs9zftFb66Zp/4JLSCGMK17IT7ppyAZGj8lj
	 Z2WVIW+AZKD7q5MvlTm9QzXXu2yn5y8TTUeZ4ZlXNynW3rdf/brGbjIyzdYNICYzOVL00
	 pM2/QvHBC17rLuTCKLhArCcWsTuh9oiT2jv1YNJu90zKbG8ibRClQdhN5rdVOGj7/zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwGUR0NA;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 784E6606A687
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 784E6606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rwGUR0NA
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce17949ca90so331674a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827243; x=1797432043; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pTo/6PZbtKztbkpVbiWZOCtdsudkmTr9eEbUYuxJPFU=;
        b=rwGUR0NAaxe/kr2rmWyXOIjB1fpXSttqKa001GmeJOTcB3fBshPCU+juRQTg8smC23
         6yCPWpyWF5otsdXRHenMrLHxnJ5utsrSNBE9WqhBdF5Y8/wgvahjan11feBP9QGHMdcq
         EORBXnui9qxO5zCJ87GkXn2Z5st8IHnuP8K7XU+Sc2g+r9fhjw1ktd13wDCEpli69k8Z
         Qg8yLbLxl4FMA0ADivUFkdcpzUBRTW3ip77SHae1avzvkwLMWWPH9ovr+igCHgyGSAB/
         gKib1ymFGWKrVi7HjhLV3h46DlhoEnHmw9AGF0UtJLRlxmiNv5yJChm0H3+f7x3ZxAH/
         ZIww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827243; x=1797432043;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTo/6PZbtKztbkpVbiWZOCtdsudkmTr9eEbUYuxJPFU=;
        b=b7nVk2Y1NX/VcEVfOJZasgyt9OsJ7EbK+C8C+Okbx0MhTGkssaOvLbptyHW6TzjD9C
         CtCdlXDWhmM79+xIwVXZMqXAYtgq8bPmttguagwSsn0Mb8UIgHN0rnd9UBWofM8tQkV9
         MpdFSTnVPASJKb7ycnCxrhpM8agpIHO17cQCXEmTv4rIwWUi4onj7e099HeBpsmnV/2Q
         Oh8OP6RGlALLXN+ZHh7pBnmqwI18xR4/r6wDJOb01CxJYy2Q3PK/7Y1f9tiDOjd4NKhA
         OLdeKm8O37J0PFDQuxAhieJvohLDFVY9lz8wRgECskG+jYHJCqTlve8aFKap/BYzhHRO
         i0+g==
X-Forwarded-Encrypted: i=1; AL+hErFAbriOs0En2yaOluCWPxCLLPX3Vdw2IGDV1tnieDBozAia0JaVYdXBr0noI8YSonWDWti/x+qAyiewibk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfWJh2bU3LRT+U1qjQepPOg/4fFhb6VqWm6/Spf+uj+/qH758v
	FKNijcY/jE6vA888gcP8KoHK/1v9RXL2A1ld1s6cuJYBHDo1qW8zBxhN
X-Gm-Gg: AZFdTZcrwnssoTkYkaDEkPmhhAWyCw3nnEnIN36gzu+75FDtDYYdqmVNNlo47FeL4Z9
	cHe8kJjOehmhRjz2BeH4U2rCGNoR40lNOTHDvjwgAVzD+ElHUwNPniCn5m5xMiWwvt1XUeJfsfN
	KmqTXH4tF5mvtegvllub2NhC5u63qSTbPOKV+Yrbp844lL3H+Ea9NFQYdTvkbwdjDXwr15Tmo0w
	hvH/ipnDZ1ecKpuWXgQl10g3h2+0ytZTB7gIuiJ8SkMnxqQMSukhxujRflW4ufY3PU2c5DdVzrX
	PPxelpdZbKEVn+M1O/GZXkTJkP9zkwq1Wi5lx8HTFRHt3rO9b61O9STyHRFASM0IEZYYlnlnb3J
	aNLNQBT/4JBFLzap8Dq8sCOUuhiBltH5r4Q+7RclEdlfSZyolyecLXPCc3qbo0az0q2XV5jXX8M
	Bj+4dID7xWTLLdDsC/yoU3Zlk3+t6dVu3AAxliyWxrEpQwJtdH0sdJFICZMbM74tzTPJLVWJs+1
	tWgraTwZ53Zn92hL29EbOIaZXV5/zgrKUM0O9x/8EzrESUdn87HUZT00Y/i0Co+eTA+EfsmD2yb
	vcY/z1YZqL3+eCL8gg0+J7Vczfwh
X-Received: by 2002:a17:90b:1dc2:b0:3b4:1714:5bfc with SMTP id 98e67ed59e1d1-3b86f5082bfmr3031494a91.61.1796827242426;
        Wed, 09 Dec 2026 06:40:42 -0800 (PST)
Received: from mo-topc ([2001:fb1:da:b0b9:4c8b:9e70:e402:9f6b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b6bfd9sm2370091a91.9.2026.12.09.06.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:41 -0800 (PST)
From: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
To: clabbe.montjoie@gmail.com,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: linux-crypto@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-kernel-mentees@lists.linux.dev,
	shuah@kernel.org,
	skhan@linuxfoundation.org,
	me@brighamcampbell.com,
	jkoolstra@xs4all.nl,
	woradorn.laon@gmail.com
Subject: [PATCH] crypto: sun8i-ce - enable hardware hash padding on H616
Date: Wed,  9 Dec 2026 21:39:12 +0700
Message-ID: <20261209143912.241803-1-woradorn.laon@gmail.com>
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

Allwinner H616 crypto engine supports hardware hash padding, which avoids
CPU software padding. This also allows the driver to utilize all MAX_SG (8)
source scatterlist entries instead of MAX_SG - 1 (7).

Tested on Allwinner H616 with CONFIG_CRYPTO_SELFTESTS and DMA_API_DEBUG
enabled.

Signed-off-by: Woradorn Laodhanadhaworn <woradorn.laon@gmail.com>
---
 .../crypto/allwinner/sun8i-ce/sun8i-ce-core.c |  1 +
 .../crypto/allwinner/sun8i-ce/sun8i-ce-hash.c | 92 +++++++++++++------
 drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h  | 13 ++-
 3 files changed, 75 insertions(+), 31 deletions(-)

diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
index 21762bd408e5..2e180479230e 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-core.c
@@ -99,6 +99,7 @@ static const struct ce_variant ce_h616_variant = {
 	.hash_t_dlen_in_bits = true,
 	.trng_t_dlen_in_bytes = true,
 	.needs_word_addresses = true,
+	.hash_hardware_padding = true,
 	.ce_clks = {
 		{ "bus", 0, 200000000 },
 		{ "mod", 300000000, 0 },
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
index d01594353d9a..08499d1a4acb 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce-hash.c
@@ -201,8 +201,10 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
 	struct ahash_alg *alg = __crypto_ahash_alg(tfm->base.__crt_alg);
 	struct sun8i_ce_alg_template *algt;
 	struct scatterlist *sg;
+	int max_sg;
 
 	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
+	max_sg = algt->ce->variant->hash_hardware_padding ? MAX_SG : MAX_SG - 1;
 
 	if (areq->nbytes == 0) {
 		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
@@ -210,8 +212,8 @@ static bool sun8i_ce_hash_need_fallback(struct ahash_request *areq)
 
 		return true;
 	}
-	/* we need to reserve one SG for padding one */
-	if (sg_nents_for_len(areq->src, areq->nbytes) > MAX_SG - 1) {
+	/* Without hardware padding we need to reserve one SG for padding one */
+	if (sg_nents_for_len(areq->src, areq->nbytes) > max_sg) {
 		if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
 			algt->stat_fb_maxsg++;
 
@@ -326,9 +328,11 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	u32 common;
 	u64 byte_count;
 	__le32 *bf;
+	__le64 *total_length;
 	int j, i, todo;
 	u64 bs;
 	int digestsize;
+	bool hardware_padding;
 
 	algt = container_of(alg, struct sun8i_ce_alg_template, alg.hash.base);
 	ce = algt->ce;
@@ -341,6 +345,9 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 		digestsize = SHA512_DIGEST_SIZE;
 
 	bf = (__le32 *)rctx->pad;
+	total_length = rctx->total_length;
+
+	hardware_padding = ce->variant->hash_hardware_padding;
 
 	if (IS_ENABLED(CONFIG_CRYPTO_DEV_SUN8I_CE_DEBUG))
 		algt->stat_req++;
@@ -352,6 +359,10 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	cet->t_id = cpu_to_le32(rctx->flow);
 	common = ce->variant->alg_hash[algt->ce_algo_id];
 	common |= CE_COMM_INT;
+
+	if (hardware_padding)
+		common |= CE_COMM_HASH_LAST;
+
 	cet->t_common_ctl = cpu_to_le32(common);
 
 	cet->t_sym_ctl = 0;
@@ -392,34 +403,50 @@ static int sun8i_ce_hash_prepare(struct ahash_request *areq, struct ce_task *cet
 	byte_count = areq->nbytes;
 	j = 0;
 
-	switch (algt->ce_algo_id) {
-	case CE_ID_HASH_MD5:
-		j = hash_pad(bf, 2 * bs, j, byte_count, true, bs);
-		break;
-	case CE_ID_HASH_SHA1:
-	case CE_ID_HASH_SHA224:
-	case CE_ID_HASH_SHA256:
-		j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
-		break;
-	case CE_ID_HASH_SHA384:
-	case CE_ID_HASH_SHA512:
-		j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
-		break;
-	}
-	if (!j) {
-		err = -EINVAL;
-		goto err_unmap_result;
-	}
+	if (hardware_padding) {
+		total_length[0] = cpu_to_le64(byte_count << 3);
+		total_length[1] = 0;
+
+		/* 64-bit length for 64-bytes blocks, 128-bit for 128-byte blocks */
+		rctx->total_length_len = bs / 8;
+		rctx->addr_total_length = dma_map_single(ce->dev, total_length,
+			rctx->total_length_len, DMA_TO_DEVICE);
+		if (dma_mapping_error(ce->dev, rctx->addr_total_length)) {
+			dev_err(ce->dev, "DMA map total length\n");
+			err = -EINVAL;
+			goto err_unmap_result;
+		}
+		cet->t_key = desc_addr_val_le32(ce, rctx->addr_total_length);
+	} else {
+		switch (algt->ce_algo_id) {
+		case CE_ID_HASH_MD5:
+			j = hash_pad(bf, 2 * bs, j, byte_count, true, bs);
+			break;
+		case CE_ID_HASH_SHA1:
+		case CE_ID_HASH_SHA224:
+		case CE_ID_HASH_SHA256:
+			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
+			break;
+		case CE_ID_HASH_SHA384:
+		case CE_ID_HASH_SHA512:
+			j = hash_pad(bf, 2 * bs, j, byte_count, false, bs);
+			break;
+		}
+		if (!j) {
+			err = -EINVAL;
+			goto err_unmap_result;
+		}
 
-	rctx->pad_len = j * 4;
-	rctx->addr_pad = dma_map_single(ce->dev, rctx->pad, rctx->pad_len,
-					DMA_TO_DEVICE);
-	cet->t_src[i].addr = desc_addr_val_le32(ce, rctx->addr_pad);
-	cet->t_src[i].len = cpu_to_le32(j);
-	if (dma_mapping_error(ce->dev, rctx->addr_pad)) {
-		dev_err(ce->dev, "DMA error on padding SG\n");
-		err = -EINVAL;
-		goto err_unmap_result;
+		rctx->pad_len = j * 4;
+		rctx->addr_pad = dma_map_single(ce->dev, rctx->pad, rctx->pad_len,
+						DMA_TO_DEVICE);
+		cet->t_src[i].addr = desc_addr_val_le32(ce, rctx->addr_pad);
+		cet->t_src[i].len = cpu_to_le32(j);
+		if (dma_mapping_error(ce->dev, rctx->addr_pad)) {
+			dev_err(ce->dev, "DMA error on padding SG\n");
+			err = -EINVAL;
+			goto err_unmap_result;
+		}
 	}
 
 	if (ce->variant->hash_t_dlen_in_bits)
@@ -448,7 +475,12 @@ static void sun8i_ce_hash_unprepare(struct ahash_request *areq,
 	struct sun8i_ce_hash_tfm_ctx *ctx = crypto_ahash_ctx(tfm);
 	struct sun8i_ce_dev *ce = ctx->ce;
 
-	dma_unmap_single(ce->dev, rctx->addr_pad, rctx->pad_len, DMA_TO_DEVICE);
+	if (ce->variant->hash_hardware_padding)
+		dma_unmap_single(ce->dev, rctx->addr_total_length, rctx->total_length_len,
+				DMA_TO_DEVICE);
+	else
+		dma_unmap_single(ce->dev, rctx->addr_pad, rctx->pad_len, DMA_TO_DEVICE);
+
 	dma_unmap_single(ce->dev, rctx->addr_res, rctx->result_len,
 			 DMA_FROM_DEVICE);
 	dma_unmap_sg(ce->dev, areq->src, rctx->nr_sgs, DMA_TO_DEVICE);
diff --git a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
index 468d99bf5bf6..60fdba963023 100644
--- a/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
+++ b/drivers/crypto/allwinner/sun8i-ce/sun8i-ce.h
@@ -37,6 +37,7 @@
 #define CE_ENCRYPTION		0
 #define CE_DECRYPTION		BIT(8)
 
+#define CE_COMM_HASH_LAST	BIT(15)
 #define CE_COMM_INT		BIT(31)
 
 /* ce_task symmetric */
@@ -131,6 +132,7 @@ struct ce_clock {
  *				bits or words
  * @trng_t_dlen_in_bytes:	Does the request size for TRNG is in
  *				bytes or words
+ * @hash_hardware_padding: Does the hardware support hash auto-padding
  * @ce_clks:	list of clocks needed by this variant
  * @esr:	The type of error register
  * @trng:	The CE_ALG_XXX value for the TRNG
@@ -143,6 +145,7 @@ struct ce_variant {
 	bool hash_t_dlen_in_bits;
 	bool trng_t_dlen_in_bytes;
 	bool needs_word_addresses;
+	bool hash_hardware_padding;
 	struct ce_clock ce_clks[CE_MAX_CLOCKS];
 	int esr;
 	unsigned char trng;
@@ -298,20 +301,28 @@ struct sun8i_ce_hash_tfm_ctx {
  * @nr_sgs: number of entries in the source scatterlist
  * @result_len: result length in bytes
  * @pad_len: padding length in bytes
+ * @total_length_len: total length buffer size in bytes (8 or 16)
  * @addr_res: DMA address of the result buffer, returned by dma_map_single()
  * @addr_pad: DMA address of the padding buffer, returned by dma_map_single()
+ * @addr_total_length: DMA address of the total length buffer, returned by dma_map_single()
  * @result: per-request result buffer
  * @pad: per-request padding buffer (up to 2 blocks)
+ * @total_length: per-request message bit-length buffer for hardware padding
  */
 struct sun8i_ce_hash_reqctx {
 	int flow;
 	int nr_sgs;
 	size_t result_len;
 	size_t pad_len;
+	size_t total_length_len;
 	dma_addr_t addr_res;
 	dma_addr_t addr_pad;
+	dma_addr_t addr_total_length;
 	u8 result[CE_MAX_HASH_DIGEST_SIZE] __aligned(CRYPTO_DMA_ALIGN);
-	u8 pad[2 * CE_MAX_HASH_BLOCK_SIZE];
+	union {
+		u8 pad[2 * CE_MAX_HASH_BLOCK_SIZE];
+		__le64 total_length[2];
+	} __aligned(CRYPTO_DMA_ALIGN);
 	struct ahash_request fallback_req; // keep at the end
 };
 
-- 
2.53.0

