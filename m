Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103446;
	b=sIBFyJCVgUUQPcVsgyQoB2SM28IkkbLP+85JFqqKIK6WAvC0VY1iy2VxIS+eJKOdvF9k
	 pm+rlmONO/tCUWErSKAmOhKHFH9lKYOIdnUtsTc3z9IdV0t0umPbiidxSss4ZFbpoKgls
	 coDO7/3WnkmEFAkU07vrPi6lfzKAaHxu+kTyVQWrJHh+KCDzypBYpjma4UsBOEsazpKFW
	 0sQAWEKORRNSLgpg99Ek4ZA+nNJHAwYpDygotPwdGUEvMeCn+4AenbWUE4bQNxzCKDCKW
	 PFN4F1VVcbuYRdLIW6KsbiNOhPurPoKm2uA/q0sjyMTI5YUmBiUcehy5Y820LiLiIYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
	b=EUE6KjtZC/rFjpA+IWYVDyesSnoG/qJeSiDqWtUwwT22RBEApw4wRgsSTXmPOwkckQ2A
	 PI6oWh20NqsfbXN88md5EHNaoqhtVrxmra0jAt/7DNYNzdJctZjhbjXG9tjY0vxCU6ajK
	 kg+vLKr0niMOCMJTV4jAUFweCfbKLfkYjhCCwSShp/p+i42k8zyM+cn4XiCdj4YOsg3Eh
	 U5pHP9UpEQk66b5uyNMe0cyFgVnY3u7fqOuEHwJ42aIhnTe2LaBRSd+6sZjYTKb/iv9vQ
	 NANnm/oHsdexcD1xa2g/HLnbcRXrYI2BfAFr4n5Xm099WOCrm6pUM2+CeSP6srSEhKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bl2D5mSP;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ECE3606A33F
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ECE3606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bl2D5mSP
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so17299754c88.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103445; x=1796708245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=Bl2D5mSPDVQrH3/Fmg5sIQlBzE06zfgVKZHVXUmF3qA58g17kHiTC1SBf9N5axps10
         oiRl0R9LOch+psu5Vn08oIdoCdhFZfuFM1+EVWPCV3r2OnKYjIWpXgNQ7cUh6IdsvW3v
         P5Qfh3GqS61qeajvKOvbZ4YRbpnKmJfw2SKw3k0sYJarb3uOCfCfBKZ10XjeHmmMyS2Q
         5R9hwpbE8aTE8A6F1ozXNEBmVorr6+gFaGR0PfixT/rzv4loHuC5T2fy7/QH+kCHc/66
         Rs6XZeQTEfID+wvsdZ5ACguSZn6H7cX8PyMvVL4dcGLint1pz8SizUEwHbJHP546PhNl
         KI+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103445; x=1796708245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=XE9srs0OWSwjsxoAhYP+FNSQFq+ND+ayuw33WjzDRuKzMBLsO0PqEaKJU2ZbCwyrIh
         /CMcuBc321e91shicDBAnSFqkKxQLK+UQZVbOVriEpi7melWWx0aOt054UdpN86cJfx3
         kG+okvOi5+VQuNWuqIkE7ag/a+pS7WM62zhydoH2fIlQMJOQGbyB5AxEsDdUsy81iVHH
         tVQXNDOleVxI141dZ449l9755hrKEBAO+XLdefoZ6V9S3TGLFt9XbDw1UZRBoEkecDiE
         XZQzCckBJMXXojst28VtFkMd0bFz0zMg85gVEt4aI/NjLEKDSsAJKmi/Q3tjQridg9K9
         yumQ==
X-Forwarded-Encrypted: i=1; AL+hErEZP/5roOQQuBj9+4X1UYeR1VsjUu+InpwPHr0gIf9Yv1obOuK0DYWUaggdfirg9liNMjjwmOJ5Ez/oEgo=@vger.kernel.org
X-Gm-Message-State: APuU4Z89JoOMfKJDppv4VS2OdTjVi1DacwShtGYAByvZ2qGGuF1TmNBt
	2IOs4MuIUg+PKsWd/ukIJ84zkI0RStSTtfGcsC3b+8U14gj9Dh3WZBDt
X-Gm-Gg: AZFdTZeN+l4QFXCrljeBmOPBWXUs4RGnhVsW/K8/Ly0vV8eN59x3iiiKBmins2dqD5P
	L5qqizamVBIhNyyMeuKKaX4nT2iC5fWmJcsv7g1qZjTVUeFU4Ec0p0lwPy7XCD6EsqQ4Ut0TD14
	IWxrvJ7a7LJNJ6YKYaZsqvFmIT6IV7wheoDwUxXvF2OywMSV+AmiQxzVhRJKnmCjIuj+6U1h/2Q
	YumoqwvSZdgCIfAvw9wnmNJFiHnQQm86cL71D7TGG5HbMAMB3md7g6SdDblBBbPQ/IzdxUeYzs7
	nW68S+TNQNdZMJ0Qtx8PfzBQHcfCSyqPqHaSOYyYCLMEadFCdH0znw2EVL3Ie7mfWgeZCh9xTrr
	kzIYTmd51L2TQ2KWFWJARbmgSINchriIXj63SyN6cfZKDAWT8KWW4ukcOZbGzllnCjy48ojoVVc
	VU93rj7Mocj+2yN5E9pp5GaVTpUp8RxdUayL+CK/jdBbdFCZaWkhKFoammBdAqS8PV530+t4UHA
	n4tljyBrEqyGL+wsQSJR5+kS0DxcPVkfyMIPnhp9a7YhC0WjtNH8nCTuHP2eTuYvzx86jWHH1Oe
	YsAJ3OxnYD4QNFbArLMqMpd6BMqMIQJM6A+RFg4JxA==
X-Received: by 2002:a05:7022:62b:b0:14d:3c0c:79e9 with SMTP id a92af1059eb24-1b55686d67fmr47456389c88.11.1796103445276;
        Mon, 30 Nov 2026 21:37:25 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm81183292c88.1.2026.11.30.21.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 21:37:24 -0800 (PST)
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
Subject: [PATCH v5 2/9] crypto: acomp - Add bit to indicate segmentation support.
Date: Mon, 30 Nov 2026 21:37:04 -0800
Message-Id: <20261201053711.8090-3-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
References: <20261201053711.8090-1-kanchanapsridhar2026@gmail.com>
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

This patch adds segmentation support for compression.

Add a bit to the crypto_alg flags to indicate support for segmentation.
Also add a helper for acomp to test whether a given tfm supports
segmentation.

Co-developed-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Herbert Xu <herbert@gondor.apana.org.au>
Signed-off-by: Kanchana P Sridhar <kanchana.p.sridhar@intel.com>
Signed-off-by: Kanchana P. Sridhar <kanchanapsridhar2026@gmail.com>
---
 include/crypto/algapi.h             | 5 +++++
 include/crypto/internal/acompress.h | 5 +++++
 include/linux/crypto.h              | 3 +++
 3 files changed, 13 insertions(+)

diff --git a/include/crypto/algapi.h b/include/crypto/algapi.h
index 05deea9dac5e..7d406cfe5751 100644
--- a/include/crypto/algapi.h
+++ b/include/crypto/algapi.h
@@ -280,6 +280,11 @@ static inline bool crypto_tfm_req_virt(struct crypto_tfm *tfm)
 	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_VIRT;
 }
 
+static inline bool crypto_tfm_req_seg(struct crypto_tfm *tfm)
+{
+	return tfm->__crt_alg->cra_flags & CRYPTO_ALG_REQ_SEG;
+}
+
 static inline u32 crypto_request_flags(struct crypto_async_request *req)
 {
 	return req->flags & ~CRYPTO_TFM_REQ_ON_STACK;
diff --git a/include/crypto/internal/acompress.h b/include/crypto/internal/acompress.h
index 9cd37df32dc4..93ae59623f13 100644
--- a/include/crypto/internal/acompress.h
+++ b/include/crypto/internal/acompress.h
@@ -189,6 +189,11 @@ static inline bool crypto_acomp_req_virt(struct crypto_acomp *tfm)
 	return crypto_tfm_req_virt(&tfm->base);
 }
 
+static inline bool crypto_acomp_req_seg(struct crypto_acomp *tfm)
+{
+	return crypto_tfm_req_seg(&tfm->base);
+}
+
 void crypto_acomp_free_streams(struct crypto_acomp_streams *s);
 int crypto_acomp_alloc_streams(struct crypto_acomp_streams *s);
 
diff --git a/include/linux/crypto.h b/include/linux/crypto.h
index b7c97f1c47c9..78c699ac3f82 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -139,6 +139,9 @@
 /* Set if the algorithm cannot have a fallback (e.g., phmac). */
 #define CRYPTO_ALG_NO_FALLBACK		0x00080000
 
+/* Set if the algorithm supports segmentation. */
+#define CRYPTO_ALG_REQ_SEG		0x00100000
+
 /* The high bits 0xff000000 are reserved for type-specific flags. */
 
 /*
-- 
2.39.5

