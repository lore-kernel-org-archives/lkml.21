Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324154;
	b=e3VKsqu1PuwMo2zinjaRdVb2BO+VxwXo1WzNFiOb1VZqDl2Ix9DOzZw04+/kpqqx5Rnf
	 upDRu/FUiSoWHs384AKAuWcYijp30FC42L0PLYeLeXwQwINtu2R8MwMrabi8xrZXp4Ief
	 Sj84KQlhGDsRsFxs9+9/wsMDPkMAYL3yxs1ohNo1+qyDtITqkFmyiSCPozqI6UV+WnnPz
	 yQcRbrIZMPgUL9Eox5L/SdVnIOUUVTSNnOoCFio+5TX5Na5TQk0oBQTMAEUeANQT6jYwJ
	 tnNbnB6dQf91ceu63036enYLUT/VFMNC40ZZqbZ9gi7fQ2yy28hYQCkWbFoVsANwyoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
	b=wepJ6C4ZbW+knlS9OGPncugqkT3bzoxxrZL1IzaV7Pd2zs3yMwmN3HTJmKLtWdpdYaMI
	 4G8Y6Z7AWU15x85A1Ac+YEcfrL9S6mjOixV9PqaVIt+K7nf/uBVk7NmwIttFQbKuJ6gHb
	 IWdaTAURdXV/57bYPvgtHIttzlXQK+mi5xNZUPfBEq7IVYgSeEdtMfUWoHMZ6q3j9a+Ik
	 IHR/G1T1/Tmi2b9G3D3r9StVZIipdzUZFA4/s4n5ejZJqOUpDUoQViSGHMowQv8Y4K6eE
	 TramyYUI1X8QNHbP+cGjn9ua1QZkt2g1KJ1L2JW4VtgUVeHfxIlDnmyfMOARUAQuiow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRQZheTx;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD60B606A6B2
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:42:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD60B606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nRQZheTx
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so640398c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:42:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797324153; x=1797928953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=nRQZheTxIpwFT9juM/0mHZUZArxEKdKRiDBq6C7sZxv5apsIvlrnyIphAdO5mtxha5
         GaT4EBd/cNKPU4OUKe9dx+icT4O9CFTO5zo3leqew5ZMG3TUoIU2/LS2S/d0bTGhnLM9
         y/mAqYtvmMyQalV5NO4+EeEG6ZiZqPVoC5x2+wzfPE8w/IwZqGGOp4po9EcAxFFZbs3B
         Aen/ICyftUPLTcrfcI54dMzTEohbdknGigijhrPgQ2vKvjv6FdEW2Z08tzYlYRvSboV/
         PqgWUd1caoPBsWxg/e9cYLt1Kuitq9mpB13fGbmWec5PlwMUhrhDEpUNEKTThm3E9W4l
         XUVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324153; x=1797928953;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utdVWrZ7wDvsHiY5NKnbSY5PtnmQf+otNqNinuRgHkM=;
        b=Wx94toRQ3xbaKAohGnHZZqtBNevHzf/60bU9xLj4Hif0EFtx/SQ0WHF4ibbBm1sEWi
         3IViB/swS5HdBPVbvsiTtZtN9G6lAPlISgsscfk9FR/bpUa39VrwBoLe9cdnsX7KRDJd
         1WAUAjoTa9w5VTojzEaHuPF7EL3Rgwr5c6DymgKgc3U9WOYa9D00/lrVQFgnSE7FVU2Z
         12c+Q386deMt2Z3If8jyGoR7WgxDF8rB1vlmHqMDUJ1AjxMc/u+HuOUbip76mp8QbYhV
         mjBUOMNrkfLtDjtDNgRG62w1ikoQA3R4xqvCb8ImD3OpV+M4p1BPDE+tImopkwOZHdsO
         cpOA==
X-Forwarded-Encrypted: i=1; AL+hErH6fWEF8/fGNm80+iIRm0Tko65Ubj5UFOByrvVtPjH+E3GRERoabpVhFdiZ4J1kzLYTWvrBXTYl9S7S8rA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AO6xhUQDo5nPP7LFgUwjJ6/XTZVV4U2MqdeZhdE64OPUPWnP8
	xNrH8fa0X+WHdavrHrNpK/ic25hCst/7wViE9xJ0g8KH2PwBSwbgotba
X-Gm-Gg: AZFdTZf3oOZaUuq4UiBGPFgr/mkrzsf0YzGI1V+HQZy1qwMCEbElCaCl1ZbJVZe1VoD
	xmUAg/UaSWOKbAJJLHvQctunPURBwHbV7hjPlWjlqAGOnRouRPMjf2VWxIzUP39/fzVosRht53h
	iOc00ucQJTlHQbpXiY8IMKISkYuMttlB4HKqXs7TwuRU8gBHqo+ct/1YyPufCVLjWmMGuSYGcHf
	ThMmDWhE2VIYIrN62HPAfuIECBW5VgX8ykiNdbHkKdjmSFi/8zPnW0BK0D9EwIlfUWiWX2Zn/r/
	rfpMDdaj0nw2+oGmCaB/fW/iCLpNaEkshynijFvUJoHM5a7PAm7AbZodhEFxhjCStoV24nj9xYX
	OsTubvV2xlQvmajM49bOCmYUiHNyh1BcRB/R/ozV4znu7cerrrX2BEI8z3rnZhAusMq3ps8NjJO
	wVeVRzUCOPRrLcCajC3HRrztH4fQafobkRcq870uV2UcubWrL4VuLVmdnuEoOg9Q+zxNtHdrWFg
	F2CfuJZrcrjLPumYDcXUkfB/mbQuuoi6KkgjPxtdnfrNwTwkHuMSR3/v6TE3VW5Vf7KJ7HMeDR2
	sbO1O1vb1e9SrF/0OK3UxhuwKRKjW1TDuZF/6eCMHg==
X-Received: by 2002:a05:701a:cbe2:10b0:1b5:dc3:209b with SMTP id a92af1059eb24-1b6252bb8e4mr6773861c88.22.1797324152808;
        Tue, 15 Dec 2026 00:42:32 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm2702177c88.5.2026.12.15.00.42.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:42:32 -0800 (PST)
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
Subject: [PATCH v7 07/10] crypto: acomp - Add bit to indicate segmentation support
Date: Tue, 15 Dec 2026 00:42:13 -0800
Message-Id: <20261215084216.426-8-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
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

