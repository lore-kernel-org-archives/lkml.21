Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206270;
	b=nXtQZkyc50sE9q9Nq5zbSblyVKmcF/X98GDB1fA+REahYmQP26muPc7np+E8ySx2lkeH
	 mXT5SYmjrawALJB1cs9ke7FLppAk/scrteeh55FgnpYx61pQe2cN6OED/azpVgtC1ttCF
	 YCaYfTjGK8nqgqYZm3F4RlS7Q0EB5yTzmUpxB4ue+qNK5yLqhrK+njb3Z900QSvbiDuKu
	 yC/yvXP5B7PJUjeebHuucc9nTIzhyb3bTRkksm/eSh7E5karodUpcwh81Vx1izJZ+eTqa
	 VKBfP11TpaCNK1sPJpaM11Y6i41W/59tIFZBjoYmYbb6eKPtbnuMZ1LohsGwwUC6omg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jo48R/rzPU0am2rQpuYXg3SJslqV2Kyaq0H7/Wb2Q9o=;
	b=oaoLtOVBPg8Qc2D9FGyU+NG521baGe6RQKhsIYr4FmMY99Wr13QvVxhso5Bm5tk9f0Qj
	 S8b8qNQJcL83lDfFdZDRDmfksUylytq+bY7R/R9Ot9m0QettVglXW860gg6J7l1Wk/vB+
	 GQiVTeVLjpoOdCOSp4WbiL7aVUyKhlXygjCPKCBtija4cslV4Ru36YzxzGHXsIycvxdTC
	 TqKe8cqnJs8SesbJG9z38sOm01a0s95Oszv3SnF9+hGWX6VSuh7a0Cdy028JyAcdCSuLq
	 rpSSWMpD2+L1yItkmhj2+jmmS+UZPPomMQHbcF+vJ/espCCYSDU/YcWYh3nvy8oWd4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKMr0b88;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8CF8606A6AC
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:11:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8CF8606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XKMr0b88
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so66837935e9.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:11:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206268; x=1796811068; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jo48R/rzPU0am2rQpuYXg3SJslqV2Kyaq0H7/Wb2Q9o=;
        b=XKMr0b88DgS+8Ku9kDUWTsCASzEqCBmFNpXY7Yn5OVRtGLAz83KSuwFpWT1Or55HLg
         uC6mI1xsFBxPClWp9JqQoKEyHz8OrURAbti58NpaZyWwBoMOrdCT6q6uOlMvBaiNoc4j
         5f2g9+pnDbWbHgFp7IpnbZ/d9VlJO9aAMydaPw5/x/6U7Y96nmUlgQ9mxiAvHVPjyg5v
         xuk+8M3nogj/OvpyfjqRHA7xLevnoS8ukIB4BNbsFdBQWBgWBvSSAuAx2w2XWhwfufgo
         VcRHQDpeKQCFmZ6xdIvCNGcII05UuXYHAgh30MatIflegbOjyQF0hNXSp1yrIqYQbt98
         NC7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206268; x=1796811068;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jo48R/rzPU0am2rQpuYXg3SJslqV2Kyaq0H7/Wb2Q9o=;
        b=OvOFA5f0MDw2vODkKDCyRDvXlgTSZ2Eb9K+hSjJ84s3MV912IMyr/SO9hzZySce6MT
         0GNEvq8ClPj9zJnDe9GRSo9uZcrZ0gW2jSVzaW0WCv+YWOKqKmOtn7jS2jAH/PPKBF9J
         KG1Ef+AvgtVTyY4JhV8LHCCwCzl9lcUdaKwLm1hTqsrC3Z+60wFltSruCW6lM8pmC6FZ
         v9CSSEeNx/IZJVuBAWZDo0qbvAySRfcUqdZFclv8NWUghESpAJlGk9vx+K8OWmgxbfop
         QQxXoEY3RfVyNDJ2QLluH3S+k85Z+TzHb0HpQpo2R1ZXo5yMPOTQW6X0F8Hol/LeZpqS
         gLxg==
X-Forwarded-Encrypted: i=1; AL+hErG/l/F0dKMoC4BQubZ8hMaltddfFC+S70+2YWXjwZF0ahjSHmB+2gb+K/E2GI08N91+04MO8JlcXa2GG4o=@vger.kernel.org
X-Gm-Message-State: APuU4Z9wmxde+ujIRr3doYDy/62aKcQrZLqtUnCXcd7jIwhvX6iMp8Rw
	Qlx8rkPGtthqXIn3H7wJp1iRAKiw7rg6P2AAApFfBCvFwSwFrJRhbwNs
X-Gm-Gg: AZFdTZcJCKUMRRBhAi1UPIUw3Hf1qas4seQUvK3JXZupH8dCs5AWYcg3xbnSyz/Jdb7
	PIrlFAKqJW6kawht6yCzTvTWbGOMds1iaeDzAJRubasGD/+a5MXTwprr0N8zhqrmiepo0i+0HLm
	vP8+Pnmw8jIZmuSfgZPXbmVw8DVVGYxFAEm/H/8IV1zMnQO/UbTGCZcIBZPmGEKAc6lOBN+l8mp
	B9jwP/F7NrjAN/WFpLjiMJG4affGMgExq1vlj1Fl4q0I2gmgwU2KhGylo3YlwoZF1XPiCNb5LHi
	6A7UkgLQ9AGoa2bmSSPL9uSMgGDvnqbLpTAFdzWIPnzIaH7tP61Piyhiu8bIKNGpKUc8H90BREW
	cL7y5zGugZFOOQlgqFlOnecL5DMCJgmKX/F+HHv01sbGZSgZNEfXlv4lgveZV7tAmV9cSdf/wc6
	sbj+1H0Z1SKMJn+tVo9y741GshNykF5KzocK72GUQfcGqJ5UQ2XjzrHE+IfmPcWku/gbBN8SveA
	B/cVtdFOHimCpMgnn+Zicny5kITW1yApgQoU1egUh1bQgDIHTyz7ZC1ALAxfsgnELwhGLyOyy3m
	zHknhm8LJBN512xTGAhVI99OKr0iiZ0k9Q+PRBhQxM3+Wg==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr826355085e9.35.1796206268157;
        Wed, 02 Dec 2026 02:11:08 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:07 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 34/35] crypto: amlogic: keep the cipher key/IV buffer per request
Date: Wed,  2 Dec 2026 11:10:35 +0100
Message-ID: <20261202101036.116145-14-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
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

struct meson_cipher_tfm_ctx is shared by all requests of a transform, but
requests are dispatched round-robin across the independent flow engines,
so two requests on the same transform can run concurrently on different
crypto_engine threads and race on op->keyiv (the CBC IV is rewritten for
every request).

Move the DMA-mapped key/IV buffer into the per-request context and use the
DMA-aligned request context accessors so concurrent requests no longer
share it.  The per-tfm key is still kept in meson_cipher_tfm_ctx and
copied into the request buffer.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 20 +++++++++++---------
 drivers/crypto/amlogic/amlogic-gxl.h        |  2 ++
 2 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index e3a0b75c7daf..3264264514f5 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -64,7 +64,7 @@ static int meson_cipher_do_fallback(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	int err;
 #ifdef CONFIG_CRYPTO_DEV_AMLOGIC_GXL_DEBUG
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
@@ -145,7 +145,7 @@ static void meson_unmap_scatterlist(struct skcipher_request *areq, struct meson_
 
 static void meson_setup_keyiv_descs(struct cipher_ctx *ctx)
 {
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(ctx->areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(ctx->areq);
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(ctx->areq);
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
 	struct meson_alg_template *algt = container_of(alg,
@@ -161,7 +161,7 @@ static void meson_setup_keyiv_descs(struct cipher_ctx *ctx)
 		return;
 
 	if (blockmode == DESC_OPMODE_CBC) {
-		memcpy(op->keyiv + AES_MAX_KEY_SIZE, ctx->areq->iv, ivsize);
+		memcpy(rctx->keyiv + AES_MAX_KEY_SIZE, ctx->areq->iv, ivsize);
 		dma_sync_single_for_device(mc->dev, ctx->keyiv.addr,
 					   ctx->keyiv.len, DMA_TO_DEVICE);
 	}
@@ -185,7 +185,7 @@ static void meson_setup_keyiv_descs(struct cipher_ctx *ctx)
 
 static bool meson_setup_data_descs(struct cipher_ctx *ctx)
 {
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(ctx->areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(ctx->areq);
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(ctx->areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
@@ -228,7 +228,7 @@ static bool meson_setup_data_descs(struct cipher_ctx *ctx)
 
 static int meson_kick_hardware(struct cipher_ctx *ctx)
 {
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(ctx->areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(ctx->areq);
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(ctx->areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
@@ -301,7 +301,7 @@ static int meson_cipher(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	struct meson_dev *mc = op->mc;
 	struct skcipher_alg *alg = crypto_skcipher_alg(tfm);
 	struct meson_alg_template *algt;
@@ -336,7 +336,9 @@ static int meson_cipher(struct skcipher_request *areq)
 	if (algt->blockmode == DESC_OPMODE_CBC)
 		ctx.keyiv.len = AES_MAX_KEY_SIZE + ivsize;
 
-	ctx.keyiv.addr = dma_map_single(mc->dev, op->keyiv, ctx.keyiv.len,
+	memcpy(rctx->keyiv, op->keyiv, AES_MAX_KEY_SIZE);
+
+	ctx.keyiv.addr = dma_map_single(mc->dev, rctx->keyiv, ctx.keyiv.len,
 					DMA_TO_DEVICE);
 	err = dma_mapping_error(mc->dev, ctx.keyiv.addr);
 	if (err) {
@@ -395,7 +397,7 @@ static int meson_skdecrypt(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	struct crypto_engine *engine;
 	int e;
 
@@ -413,7 +415,7 @@ static int meson_skencrypt(struct skcipher_request *areq)
 {
 	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
 	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
-	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx(areq);
+	struct meson_cipher_req_ctx *rctx = skcipher_request_ctx_dma(areq);
 	struct crypto_engine *engine;
 	int e;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index e76576f05271..2a298763b99b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -125,10 +125,12 @@ struct meson_dev {
 
 /*
  * struct meson_cipher_req_ctx - context for a skcipher request
+ * @keyiv:	per-request key/IV buffer (DMA-mapped)
  * @op_dir:	direction (encrypt vs decrypt) for this request
  * @flow:	the flow to use for this request
  */
 struct meson_cipher_req_ctx {
+	u8 keyiv[AES_MAX_KEY_SIZE + AES_BLOCK_SIZE];
 	u32 op_dir;
 	int flow;
 	struct skcipher_request fallback_req;	// keep at the end
-- 
2.47.3

