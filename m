Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796711843;
	b=RV0YkiwVLAUzgksGCdMyGLB+1W+jZx9JvT+3evysHPYKxLnAHMUb4rvVyzEr/Vj3+Mvi
	 jjd24KBPxJLVdKYrfmF1eBbZitm1rH7i+Gb3zgBAElIsmg+yvgcbxtSc+ae+hX3fU90Qj
	 B69q9O3BJj6RPTDNJ9GBWk4PFcuhQaUc3bTx4UjYSqg9CyPuTvwOJsfMs01wUXg2rqIDo
	 Los/oG5nFNFeJlp0leMzb6E+Nv05I448OFvum/3KJtcPj76tHj53w+CbsTT01q74pLFD8
	 JwAmYjoQLwZ2sbKu/1pEDtEHpCs5I2dDgoHYusK/qdJ6aG8xTvEzhrhBDVtKRT1lFSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796711843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
	b=CeXfyKhTh31AJEZ9lZymUnzO1jVj6tsemeV0qTZRfbJ01iRHLogz/P9G/mWv3reDtV2q
	 YuChyvUy11mpj2231W+IJOP0n4jeZqGBK3s64lTGJCv9wXsk8kCgnswZ98+kp5EGAeH7K
	 NcttDXxa7/bjJfearcnZzmdNf5628d9TCNBGNz0CapymQpGwBPsaDrht1T/0YvCSq3eVZ
	 DozlLYa0MUq7mg3Z15zg/mQzuK2oNRUuS2MM3Z402c4byH5oplkTu10rYAaSqRJDJpcXq
	 pVjxEHfuGukymVIcnNlz2UC4Fm9EXVhaTg2/go+LxQ60wGzcAfg9WAGczhqodjOOaiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M72c7Nz1;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A30606A339
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 06:37:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27A30606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M72c7Nz1
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38431138772so5898242eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 22:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796711842; x=1797316642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=M72c7Nz1fBzm/95iThsX0fMhGhSZ876k9WDQA/xSYnEzhq3io1a8EcmBHVpS+V4M3f
         sshWkWnSzAvYfg09/XvtabFj1mh6ps/bGkO5tT3Ijsgw64mt8/IPTRB6PeFyABbzOCJE
         b4hRGgTdbGjNAQ5+QjiQq1g3UTVbL+2OsxoAYAXqt6Rm6fJJ21m1OhHSkcK18J3jxesC
         SmjcshoMik0PyxtOXUPbZwg1WFhQ9Z7n4jaOsZVnc/x/kdIahl5xHdJihSIIy3OUebDX
         pE8kVAlE4RYpOvZQrXeqCI67uRTpxvBCPuGvJgp3xbUe4wPhrzIJbZWfvi9OQGuGjYtz
         gg8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796711842; x=1797316642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=ycp2Y1oPjiaw9krtUxrvQ0RroqBiZ75mxd1JnGE4X2a6aKWjVGRHCALan1xX6d0tnw
         8EYbEsHzBbxYEQbTi4ZgsqAp6wWxJkba/yyRIRJ3rgGsbL8QOKNU0YdFVHP7j1muM70L
         ff+5R6Ti4An5bD5xXgpbwAxEK4qJETINbXDqGiU+l8LZk9iprazxYFhJ+bV99YMIvsdr
         DpN59rm0JnA28XyEp4Umkd4ygRRCanig3IenQcrpfbdky3mFUIvEZ5cErWB5EnxrdoNA
         XgHb+7W+QJwiRfaYGevuryKp789CEWFunvKlPnTULZE/ByjbpSR3FuZyHaMYtobJjcEE
         WSIQ==
X-Forwarded-Encrypted: i=1; AL+hErE8BeLC2S/CSiUoU7oK7auBiC0UfhuTH081vr65Tnl+mMv4uFER+f0omHfB5fSv01kiWr0m3H3JadITmck=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4vFEOqMuyn8oQir4Ea08PePNhIss4dPCi0KRhBL2OmpnKTBuE
	jA7TmNncB8dbK7Ue8A71lS7ydPou3sTxqOxxe5kD+IfPQvEXpiSh6lkE
X-Gm-Gg: AZFdTZd/05ZR6Dj8Z3AraME6pN3DRDoG1AaXgF0nmvqzhH2Bgri+x1NQ386yItlwXOL
	STqWlelNTfwJhf4bLJNB8FIqn8ou/cXV305mA7Zt/nfunEiSpdJGbCukaqynFhPq8VXGVpLjs6l
	SZGwUYN7DMrBZzrgT2PXMrCpViJAaGE2f53PHiURN1+0gWQOIPHqlavylpZwWPelfQioG7kM4oZ
	AxJuO5OIzWCT0DHvKpLYPcZ9QVVLWk4xuQMEvR2/ZICffu3BSxvoGFqqBMRuEFn06OgszTCnwxx
	mhSHk7wKlFPCDboLtI0oWsnntvds3F2Y1So5LTdi7Sa3fEeoFe7XIsEPM30lzgST0E1hIYwLcZn
	lS/FqeIMHqSkN4k5QaFc6tnnAXtS0GtXD2GdY/qdTmGvJRt9oB0QARoYoyye98UYr70t7UYe68Z
	gX9PbE0QUd1nIzSgNFilJd1ahod2qY0atu6mhpgfpvohqgAJhRab2fjE3aMY8Fi0F02Sq4RENMo
	ohVR+lHZdHPWu9P3J2CvtqyLEtJml6OXKPrJBe7E0sv0HBGyGkKU3eQ2u+I9CQi1GmUlDhhFgKU
	BLV5QOnsu8xYTk28LJVoWqB+mY+vCAG9QkOf0OwzXw==
X-Received: by 2002:a05:7300:599f:b0:368:7c2d:a612 with SMTP id 5a478bee46e88-387521552e5mr12183482eec.10.1796711842319;
        Mon, 07 Dec 2026 22:37:22 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5068867eec.10.2026.12.07.22.37.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:37:21 -0800 (PST)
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
Subject: [PATCH v6 2/8] crypto: acomp - Add bit to indicate segmentation support
Date: Mon,  7 Dec 2026 22:37:08 -0800
Message-Id: <20261208063714.20814-3-kanchanapsridhar2026@gmail.com>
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

