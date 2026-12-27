Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370570;
	b=ywNgTYDa+MdYzPXBIlcG7ssHxQEBTASsackLtMHx4+ctn5TSHQBosRte6SCTfw1Ia0Vj
	 mjgGJITu8eq8+6iRFIsO0UuSV7lvNsRxiGGf5eaVCzn4ghjC9F8EGV7oVjwGqjKr1b0tb
	 lz8rUO/HNFFQP8rnrhwAffKzpi76Mwdq51I1ibiVKpXFZBK2m9vUCsL83/DFJT1louScS
	 oj4mfYq0O/K0hzXn2limWDKZcWeOU/U4S8VkT0l0qR/KkKhcTUZa98mR3jxEix6YTLfqL
	 ha6NNyd8x6GEg+lMLoMZDmaZ452LK9OPd6WrNryNP90+R7V+nFf9pKdDrZB6wkHKZWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4lJUqrwd7pNpV/q+ZMr2+rIN+oapA4TcgyBEEIVMAb4=;
	b=DYBU3pdSAerlyMsMwRc/M9q7vOt9WtUVHbz9MW6aXyJabLgXRpjlJLFdxAEVm07EXZjr
	 o7G3s+O3w4na6ifYQkQqojVA6UaP+OWPO3XDiwnDG5kP5vd54E/lSunAygaOPzOdPODcG
	 7UxBu9PgKalglvN8Ar4dnlJAfmkV+L/pOR2Lma1+P2CtgW3fm4m9TG4qpksTuOza6q9X3
	 x2lo4hQqV2f4F5/NfxK9DsTRxL2YjRIHlAIH9ADqnRKLoVdj8JVUwfpp68K/evskFX+xx
	 eN90+bxXZec6FwxzF2qgTVKIgX8ugbjV9lNNQ3I/i1D8r3Gg4bNvuglW3xj4D0J5rzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGGy9UGv;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F603606A33E
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 11:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F603606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGGy9UGv
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a2a394335so5977142eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 03:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370570; x=1798975370; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lJUqrwd7pNpV/q+ZMr2+rIN+oapA4TcgyBEEIVMAb4=;
        b=EGGy9UGvioTgx/PTbTVYzLQnHAE9lHMEHLZ78nxVCRHmVZ1dpXGf2P2eO8JWsKoeF8
         AHUWedVjG6UY9K7FH63sOx72D4FqsI7nikUTo9ctLSPCyCAaz6JrBomkHlx5JwE6dfZJ
         Ni71dfkq8169nMtglsthOgwJbqB9atz7pD6SfS0lp6JHX2hnNfaH7ehRGmxiMlAD7Bas
         qKlrYEeO6XVhv+14dFlBY1rHiCpw6pJBPC8LipJ9be6cZYyaJsD8U7bkFhQWQvQcwy+0
         ZUA4pfpuFRP2iZGJrS7BkYxs5lJcix79LRpfovb7xRVllFIkZK3Hk+e+2yn76AI1SXsj
         y2YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370570; x=1798975370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4lJUqrwd7pNpV/q+ZMr2+rIN+oapA4TcgyBEEIVMAb4=;
        b=UXbYEP6OZqMrPiYZ9UeNCvj1DH+Eu6vemPLjzS9scpwqfhDMOHEaebpxUhj7hAbis7
         nA2jaMhd37n9yMt/THHaiVAHCzM+zYt+iLULHEjf5IPIOqoRFc09286pNYkUNCvSLHxp
         56PfpIhO2hxOmQTJTd5wI+QVz3PtIY2yS9yQHr3eatNg158zhdEhKGhM+T6A8Ok6AGND
         ewsg1IdC6sWll30qPyjXgNH1yelq0nhfqcgCYrCpsF2YOjYlW+2WYMoKKJTK9I0N+G4d
         Dljm7Mdwfu9GC+hKdEBrp7XyZWayJbiUNYmCwBnfAV9KDUdjqnPF33LQ7gWeYzJq3GOp
         K5NQ==
X-Forwarded-Encrypted: i=1; AL+hErGX61JH1dRIuzzum2beQX6ojJnKNk+37eZA25d9QHVr5bWS1s8C76N7sXNsEXX2WBuSYnogvAUdli7IvE8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhRcZjbTJS6Tk5T+nWsrd/wDHa9YBAS/nLyvVDUa47SgX/vvgG
	gaOqi/YPuQTwFqAsop/tMyoFE1DVZjm3ZNYKqurPMujgv1tFSWxdZEDN
X-Gm-Gg: AZFdTZdl/F8ip2RS7Dfzl8XhjuWjKbXpkjg7yuUX+7fz9cp5NNjfIhMR0KPC53opmVW
	76h3Yycnc8u9KNgz9v6nrbpSbzsC7qiFN2MOl5MQOa2BSEWa2rPgQ/4Bbjz2G5rRtDMKPp8QT9w
	019ydaJZ6zvCcWcLuj+svccxYTHXRfeCK2K4Ryz/Di11IQ0vrnB2KMOimgX3r5aCiG34Zql/agZ
	fPg9v/QnZVbgQesAilUPL3xcjdnxXdb1rvH5KMW9FgGBStjjcsubOB3dRMjCGkkPTqJp0vSMn9u
	TJLn2TCkKiw6gN4OfjcgtdzQ4WjbCqSLmzAKLjsjP3HnaJ4MMQ1lIiSGCwC6fbDMrSFkyAY3rrg
	Hrqwf0n0RUeO/qkw6Ae9uNf+taw0D+5Qw38T4KNP4R4d56TlDpqKSS6k/6T6SS8CZm0FN5m8NTb
	3ih5iaSjA4ePOQmVnj8KD7zvUoZgV+9YjkrERH6+8i8Q9scZ5X0kXXUFoa5b4/fTkx8A6gGJeCD
	u/R9W/cGDBWrPp0zwmVBBS+kpzIOIy7DurLGEg2rfPZKw7D8/7Oz9y69RiYU8EpGNeTcIM0kCoL
	PQHHSVrgv+8ungrtNFyLXuZ1jA8ffLLQo4HCgdrIcRYNbB6rF/2CKy0xNx4SlOSe8fZW+QqEW4i
	umkYa42fy
X-Received: by 2002:a05:7300:5b88:b0:387:4c40:b7a0 with SMTP id 5a478bee46e88-38b182a9d4amr23274094eec.14.1798370569590;
        Sun, 27 Dec 2026 03:22:49 -0800 (PST)
Received: from penguin.lxd ([12.187.136.98])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm74371157c88.1.2026.12.27.03.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:22:48 -0800 (PST)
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
	senozhatsky@chromium.org,
	baohua@kernel.org
Subject: [PATCH v9 07/10] crypto: acomp - Add bit to indicate segmentation support
Date: Sun, 27 Dec 2026 03:22:22 -0800
Message-Id: <20261227112225.32140-8-kanchanapsridhar2026@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
References: <20261227112225.32140-1-kanchanapsridhar2026@gmail.com>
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
index c50697b7052f..3020b670ce00 100644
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
index bfad00a1339c..f06441c8310d 100644
--- a/include/linux/crypto.h
+++ b/include/linux/crypto.h
@@ -138,6 +138,9 @@
 /* Set if the algorithm cannot have a fallback (e.g., phmac). */
 #define CRYPTO_ALG_NO_FALLBACK		0x00080000
 
+/* Set if the algorithm supports segmentation. */
+#define CRYPTO_ALG_REQ_SEG		0x00100000
+
 /* The high bits 0xff000000 are reserved for type-specific flags. */
 
 /*
-- 
2.39.5

