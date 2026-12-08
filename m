Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711842;
	b=y+7WSpgh3VkdXrDYme0howVkQho8kWyLJkfuQDg3Bny6jJ/bRrNIQkhtcsleLMnaJJJ3
	 +wE3Re5quHRYAvgJsmeGilu7g6EAcxGEoYHfKVYRgQXKjbKHr0QdM7LRNUPq/xgdW7uDw
	 kudXxQvgdiRPKe8tGScQDAOn3GdRIabjcmVuTcferlvAGDe+DmD3h+/7LOSbtXh7FPLRs
	 mGlEm/S622RyHF3a9hgm4ycYglCjA+ANNibpU31DIrPyfxYwbKGGhBpr1lvNX6vsfK0xs
	 ulTH0jwLsngaOgKBnxpCulDAmznbR/lKsE0NQK6Who/hgbmn8nKicAXzMc819aN+yIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v+ywejj4cj87PiFiBNf8Qv6H+WvPB653T4HWDJa+qjw=;
	b=2ZDMkI0Mv5zCG7ypQ76BbI/MOvncrGOI5Pn3btlvirZQyshk9Ir6DiXXGnTRIWIGVy/a
	 kDNJ6Uy5En/THHR4WABAjk5kNd5yTOscTnxUD7T0eDGx3R/cEKsHtaEYAX8I2I2E/5k7X
	 V5wkgbinXj5vOP89VEgu8cb8pV/mC03oB50ZvmYtGlS8B7eMj1KJtM/SRTbWfpLdH7t/E
	 SzRazKH3/NJCXmoXDAl5jjSV3MK33mo0m2hwVfr6zjLWXJ+XYAh5EyQalxBavT6dNJT1U
	 QI9s8S7YGRlRLgUT49ohIVPrMGDdtJXIsF7SXdIt5STgK/0RDmbOc5nwxroTRe4DZcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQ+e0nTo;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1916606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:37:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1916606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQ+e0nTo
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386c336eab8so693519eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711841; x=1797316641; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+ywejj4cj87PiFiBNf8Qv6H+WvPB653T4HWDJa+qjw=;
        b=sQ+e0nTox1p2BIyDc+DVVTlQJ0Wv0asep62BeliVSYe8SyQGuOCDrPKYnT3zM6MI+Y
         TZTSN2OjaUmRVBvDUmkWG5/dgZmHpU6Lr8114AQ8Lhe7WQu2sPtJEVQ02wgyRDJLe5ZS
         mcix7h8/88wwnTIAaoU3qy42e3hnFkdXWEoVHozirCfz/+CtIBX8VVmKGtjOeBECOyc7
         tb/dV+CLnWeuJM4T+/F9ni+OY4wmn/Fw44DqKc96ZFltu/P43vTndtjfF352yReG7lUX
         1C3yu+6A3VWaHEIhudFFZ6obWuoBbRfhDpcaHKCPtfy/Le0mOHjluZFsk5DIZMrTO6aw
         C57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711841; x=1797316641;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+ywejj4cj87PiFiBNf8Qv6H+WvPB653T4HWDJa+qjw=;
        b=SDG3WI9FgxkG9ELqhPcSgveYC3eZudT/TpDQ3EJLdEqAAhBRWZVBhcfJ1CPEAcSrLj
         4DflXitD23bKfM4/1C1K9WYWn5znHmm4w3+LNbVU3C4N8IZ/5+1EMSHDMcwY94HUNv+q
         2EbmeHPVWHuj3jkV5dRKtEPkXbF6v55wg8pbsx8ik+obyauj3YaaK02rbcy5nYniF7rq
         8de0AjEuFB5n21BNvSTmwaL5hk/ByV97+iiExTlcBju8LF0d0J0FhyduCHRnrOg01X1n
         PWKV4ZoijmNq2bx633earMwwpqU55YXRm+ybaUCFgG0If1toeT4KDy0On/r8RP0psan/
         Z8Mw==
X-Forwarded-Encrypted: i=1; AL+hErHXZzorL4SaOT4i0PXFi9CePbwxz7nhWTH5b2q4Bq7KKJUJQnXv+7WoOrO6hZT3ODG8yfpOH5exoldnNGY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hRFq3qNrajKhkex6TlKH3mIisA6uMi1vp2Y+R6FvwWOOAt4Fl
	SiLH5VZ1yvc5X7M2twwsYcwotck8ZljtuWmz4W+ZkoYii8WeBGZvQzKO
X-Gm-Gg: AZFdTZecDEn80NJDIJPqV8PU4sZV9WNb8/1PqjaD5xE5un+gaR/qoYy6hq5vX7KPnYs
	YL63e9MkOiADifqPV6F36ro1/lndqa4sqJ13go3FZ6lWyYje0ppMpPc0T49Uzax9fE64yDDHF6C
	rrSXtLQMokp/BRkjzSymV9Lx9VK1fqo7wxNGFDO3/YxckAMC/YuUyEJZ55mk1yCcIy84u39CeqX
	7lh2PM0EU4MSYXV8eDzjz5pg2Kj7DRrC897EwYlM4PN+HwTnJIFHzBl3E9VhLU0iQRr2yDz7x3z
	hEbeMrWlVFYBZrLZ9Z3UT1VioysT2SjoXhjTygPkXFREnLJtvPTJkpQe++jC5zfeeibTjov6sZd
	6NJZIdtXnYsMndR/TqHJ3uUl6Ml8NjrJufebRtStPOHZgRXp+kNNY+fIQ1kQFruZeaZrcQ+3qyn
	9Wk3USarDn+F9tsfxPz5IVA1LKQ7tbA19p33ag0D8CDUj6m6kJ1yAEEtFTApJsd7ZyYT/0ypojk
	V7fm/HxcLlReeimA07wjm4W09wGKuBg37UGgBWPXM4wmvPYuRlav1pBx95xJsN956e3THxyEzJu
	onXwbmVHE6LbCIu9LLGNR2lXK1Gjxb1UujT2C8/7FA==
X-Received: by 2002:a05:693c:830d:b0:387:174a:3905 with SMTP id 5a478bee46e88-389abec49a8mr1723998eec.9.1796711840843;
        Mon, 07 Dec 2026 22:37:20 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:20 -0800 (PST)
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
To: hannes@cmpxchg.org,
	yosry@kernel.org,
	nphamcs@gmail.com,
	chengming.zhou@linux.dev,
	akpm@linux-foundation.org,
	linux-mm@kvack.org,
	herbert@gondor.apana.org.au,
	davem@davemloft.net,
	linux-crypto@vger.kernel.org,
	kanchanapsridhar2026@gmail.com,
	linux-kernel@vger.kernel.org
Cc: rientjes@google.com,
	willy@infradead.org,
	senozhatsky@chromium.org
Subject: [PATCH v6 1/8] crypto: acomp - Define a unit_size in struct acomp_req to enable batching mm: zswap: Set the unit size for zswap to PAGE_SIZE
Date: Mon,  7 Dec 2026 22:37:07 -0800
Message-Id: <20261208063714.20814-2-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
References: <20261208063714.20814-1-kanchanapsridhar2026@gmail.com>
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

We add a new @unit_size data member to struct acomp_req along with a
helper function acomp_request_set_unit_size() for kernel modules to set
the unit size to use while breaking down the request's src/dst
scatterlists.

An acomp_alg can implement batching by using the @req->unit_size to
break down the SG lists passed in via @req->dst and/or @req->src, to
submit individual @req->slen/@req->unit_size compress jobs or
@req->dlen/@req->unit_size decompress jobs, for batch compression and
batch decompression respectively.

In case of batch compression, the folio's pages for the batch can be
retrieved from the @req->src scatterlist by using a struct sg_page_iter
after determining the number of pages as @req->slen/@req->unit_size.

Please note that acomp_request_set_callback() sets the @req->unit_size
to 0.

In zswap_acomp_req_init(), after the call to
zswap_set_acomp_req_callback(), we set the unit size for zswap to
PAGE_SIZE.

      acomp_request_set_unit_size(areq->req, PAGE_SIZE);

Suggested-by: Herbert Xu <herbert@gondor.apana.org.au>
Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/acompress.h | 49 ++++++++++++++++++++++++++++++++++++++
 mm/zswap.c                 |  6 +++++
 2 files changed, 55 insertions(+)

diff --git a/include/crypto/acompress.h b/include/crypto/acompress.h
index 5d5358dfab73..6462fc46f4ec 100644
--- a/include/crypto/acompress.h
+++ b/include/crypto/acompress.h
@@ -79,6 +79,7 @@ struct acomp_req_chain {
  * @dvirt:	Destination virtual address
  * @slen:	Size of the input buffer
  * @dlen:	Size of the output buffer and number of bytes produced
+ * @unit_size:	Unit size for the request for use in batching
  * @chain:	Private API code data, do not use
  * @__ctx:	Start of private context data
  */
@@ -94,6 +95,7 @@ struct acomp_req {
 	};
 	unsigned int slen;
 	unsigned int dlen;
+	unsigned int unit_size;
 
 	struct acomp_req_chain chain;
 
@@ -329,9 +331,56 @@ static inline void acomp_request_set_callback(struct acomp_req *req,
 {
 	flgs &= ~CRYPTO_ACOMP_REQ_PRIVATE;
 	flgs |= req->base.flags & CRYPTO_ACOMP_REQ_PRIVATE;
+	req->unit_size = 0;
 	crypto_request_set_callback(&req->base, flgs, cmpl, data);
 }
 
+/**
+ * acomp_request_set_unit_size() -- Sets the unit size for the request.
+ *
+ * This is a helper function that enables batching for zswap, IPComp, etc.
+ * It allows multiple independent compression (or decompression) operations to
+ * be submitted in a single request's SG lists, where each SG list ("segment")
+ * is processed independently. The unit size helps derive segments from a
+ * single request. crypto_acomp does not expect the segments to be related in
+ * any way.
+ *
+ * Example usage model:
+ *
+ * A module such as zswap that's configured to use a batching compressor, can
+ * accomplish batch compression of "nr_pages" with crypto_acomp by creating an
+ * output SG table for the batch, initialized to contain "nr_pages" SG
+ * lists. Each scatterlist is mapped to the nth destination buffer for the
+ * batch. Depending on whether the @req is used for batch compress/decompress,
+ * zswap must set the @req's source/destination length to be
+ * "nr_pages * @req->unit_size" respectively.
+ *
+ * An acomp_alg can implement batch compression by using the @req->unit_size
+ * to break down the SG lists passed in via @req->dst to submit individual
+ * "@req->slen/@req->unit_size" compress jobs to be processed as a batch.
+ *
+ * Similarly, zswap can implement batch decompression by passing an
+ * SG table with "nr_pages" SG lists via @req->src to process
+ * "@req->dlen/@req->unit_size" decompress jobs as a batch.
+ *
+ * This API must be called after acomp_request_set_callback(),
+ * which sets @req->unit_size to 0. This makes it easy for users of
+ * crypto_acomp to rely on a default of not opting in to batching.
+ * Users such as zswap opt in to batching by defining @req->unit_size
+ * to a non-zero value for use by acomp_algs supporting batching.
+ *
+ * @du would be PAGE_SIZE for zswap, it could be the MTU for IPsec.
+ *
+ * @req:	asynchronous compress/decompress request
+ * @du:		data unit size of the input/output buffer scatterlist.
+ */
+static inline void acomp_request_set_unit_size(struct acomp_req *req,
+					       unsigned int du)
+{
+	req->unit_size = du;
+}
+
+
 /**
  * acomp_request_set_params() -- Sets request parameters
  *
diff --git a/mm/zswap.c b/mm/zswap.c
index 811e240d71c8..1def7fdcd800 100644
--- a/mm/zswap.c
+++ b/mm/zswap.c
@@ -829,6 +829,12 @@ static int zswap_acomp_req_init(struct zswap_acomp_req *areq,
 	crypto_init_wait(&areq->wait);
 	zswap_set_acomp_req_callback(areq->req, &areq->wait);
 
+	/*
+	 * This should be called after acomp_request_set_callback(),
+	 * which initializes req->unit_size to 0.
+	 */
+	acomp_request_set_unit_size(areq->req, PAGE_SIZE);
+
 	mutex_init(&areq->mutex);
 	return 0;
 }
-- 
2.39.5

