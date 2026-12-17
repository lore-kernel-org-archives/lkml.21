Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516653;
	b=ftOE2MWXXXrgS9bI0HV4ukY7gncp/71DE/QcNew97Fi68VZQWNYTsqb7z7nr9WmEldOJ
	 xqCrhi/VzPZpEasVOtU4lII4xSKA+L+ps+teSONl2/sdJ5VAKI4VMeNsEWFYk06tphdXd
	 Uc++vnRatz5ykSpe6GebirtSoubEdDeEwtZgrwQ+veLgh3t4XOymZItfswuOLUMjJlbG2
	 OAB5bJOSEGVf/DZchmB0IV8+8YMMFvKfoaZKG7O9FKqiJM58WsKVUN0xVkifZV8muDGqS
	 Jce9oE+mbUX1G8tRj4/MsRsHAnytuuOFP+96aiI0JjrEZ5Vgp4HVD2CLx8i/SjDD4eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516653;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UenvK6BOQ0bNAv2BHbtBtDsZg6tp7B1f0EKBk5muBa4=;
	b=kHmw0xj0JX8VH008WHmCr/RtkXkocA7cbO27adeNXJbZjQQu7tLiumOneInomWHQvavd
	 4/fq1Tv2UJkIxQ/596hrpUiDcjPwdAed2i0yhxDErjpW0F4xRMWI6oKFD64MchrNVdySh
	 pzWfwjWyCO/qTdC7RKMDDgJcpwuvOMiZNma68+2raHxlgVu04+SDyujpmS8xdrFhhDUAw
	 NUBEQN1BNLkNyR2CqFNOiQ2onHyV2DI7Gdna2/uZt4CHrLwJg08LX+JryckC/pmRlDLJw
	 wtmg9MfUlvQmfQKcMhBXr+q5eCJcgxBAL0zKCYZKPROW1AfbaUaCOO0wYFqJQx67nsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P1PmCi1z;
	arc=none smtp.remote-ip=95.215.58.251
Received: from mta1.migadu.com (out-251.mta1.migadu.com [95.215.58.251])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA737606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:10:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA737606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=P1PmCi1z
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xqABpg4C2BcZABxz7KWCOu9YXFJOwoR1ZJJ6dVOKpO0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797516650; v=1; x=1798121450;
 b=P1PmCi1zbo9ioUoIKEUzjqHqbfANs/PmO3wpTVHp5388PPm5ys911X+2WN39Um0K5U5ugJpl
 /adXtqX9YA98I8HaZY4/QPIPRgNphspqSBma94hj2wyyVImk9LO3/CkNWfeAL0xCBTM0CCK1jqX
 cilW+R3S14Xs/pmw1HUHRU8A=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 2163cee4e1bdcc2d;
	Thu, 17 Dec 2026 14:10:50 +0000
X-Mizu-Trace-ID: 2163cee4e1bdcc2d
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	linux-crypto@vger.kernel.org
Cc: davem@davemloft.net,
	terrelln@fb.com,
	dsterba@suse.com,
	hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Usama Arif <usama.arif@linux.dev>
Subject: [PATCH] crypto: zstd - Reuse the compression context for one-shot requests
Date: Thu, 17 Dec 2026 06:10:46 -0800
Message-ID: <20261217141046.3875611-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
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

zswap compresses one page per request, and every one-shot request sets
up a new static CCtx in the per-CPU workspace. That is not free: a new
context has no valid match finder tables, so the first compression has
to zero them, 48 KiB for a 4 KiB page at the default level.

The next request does not need that. zstd_compress_cctx() resets the
session and the parameters, and every new frame invalidates the
previous frame's table entries and entropy state, so a reused context
produces the same output as a fresh one. zram reuses its CCtx the same
way, and this driver did too before
commit f5ad93ffb541 ("crypto: zstd - convert to acomp").

So let's keep the CCtx after a successful one-shot request.
Decompression builds its DCtx in the same workspace and drops it;
streaming compression and failed requests drop it as well, to keep
things simple. The cached pointer is only accessed under the per-CPU
stream lock.

On a Xeon Platinum 8321HC, which lacks fast short REP STOSB and
therefore zeroes with a store loop, paging out a 128 MiB memfd of text
that compresses about 2.5:1 to zswap with MADV_PAGEOUT took 7% less
CPU time: 2571 ms vs 2763 ms.

Where REP STOSB is fast, the tables are cheap to zero. In a KVM guest
on an EPYC 9D85, compression gets only about 1.5% faster.

Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 crypto/zstd.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/crypto/zstd.c b/crypto/zstd.c
index 76bdaca3273305..58d208208761b4 100644
--- a/crypto/zstd.c
+++ b/crypto/zstd.c
@@ -48,6 +48,7 @@ static void *zstd_alloc_stream(void)
 	if (!ctx)
 		return ERR_PTR(-ENOMEM);
 
+	ctx->cctx = NULL;
 	ctx->params = params;
 	ctx->wksp_size = wksp_size;
 
@@ -80,9 +81,12 @@ static int zstd_compress_one(struct acomp_req *req, struct zstd_ctx *ctx,
 {
 	size_t out_len;
 
-	ctx->cctx = zstd_init_cctx(ctx->wksp, ctx->wksp_size);
-	if (!ctx->cctx)
-		return -EINVAL;
+	/* zstd_compress_cctx() resets the session and parameters per frame. */
+	if (!ctx->cctx) {
+		ctx->cctx = zstd_init_cctx(ctx->wksp, ctx->wksp_size);
+		if (!ctx->cctx)
+			return -EINVAL;
+	}
 
 	out_len = zstd_compress_cctx(ctx->cctx, dst, req->dlen, src, req->slen,
 				     &ctx->params);
@@ -185,6 +189,10 @@ static int zstd_compress(struct acomp_req *req)
 		total_out += (outbuf.pos - pos);
 
 out:
+	/* Reuse only a successful one-shot context under the stream lock. */
+	if (ret || stream_initialized)
+		ctx->cctx = NULL;
+
 	if (ret)
 		req->dlen = 0;
 	else
@@ -229,6 +237,9 @@ static int zstd_decompress(struct acomp_req *req)
 	s = crypto_acomp_lock_stream_bh(&zstd_streams);
 	ctx = s->ctx;
 
+	/* Both decompression paths overwrite the compression workspace. */
+	ctx->cctx = NULL;
+
 	ret = acomp_walk_virt(&walk, req, true);
 	if (ret)
 		goto out;
-- 
2.53.1-Meta

