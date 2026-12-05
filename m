Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796435800;
	b=HrhsWdkSchkk6HObATzuCtxq3AOtmRjoBB6FtiK/Ia5i4w+VJDHIym+DJjJ3XDgHzImR
	 paBeQVzl3tDxDsuWakzkec5OYlv9AIppwfB+b/p6EPtaDduF9ZGRtE1SK+jpSHSKNEVor
	 hQ6noOe+xZFKZHb2ftaz6hr/d+srV+vzq2FamKM1ufotfx6yvgvcZavvkmdao57AxfNdN
	 I6jm/rNUjdE9yyhqQ/KuKBD5+ACCIg71JiayEXiiO1TS/CaXgGglwWpSHrDkPocmhB8v1
	 1PX7A0Tub7OszqPbIYln63Dy6/ReN4QG1BbPSrDuxndkRhZYc6jE+5bVEkhRxZWIYyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E5xL6f8cEPskyReXLV7UpVCsM/OWROtXCD2SJXmC/yQ=;
	b=F9ff/4hg1qka0nThah8+Kumtkmojxt8+3X8eL83m7ilhNHMhW91LNmHoxQ+wh3JdAFjd
	 8WbqNDEYAU51Y8NEvcA6xzj4VsEMuQvrOaMDiD17vgwvIcRWD8DcP3YLDCK6uBWKr7CUl
	 UA1erflhy/LCr/OKmgvmvrCsNGIW0zWR4GH6p9u/oAPI630dIUqrmwgqxV/3OjDR/zl2r
	 Z5t41bdTqcy8B6fBPxwsFEf9NotIWl8bqkRmGyiuPR0KCrMHF5frtM/39RWNGi3MOzJFz
	 bpBxUYMQRqSkErRHc+FmA+CycenhFRc742JDl5liBRnUzB5TSVkOq6gBNQgiKJlyFjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E01L9pjs;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7102D606A32C
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 01:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7102D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E01L9pjs
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f048476ab9so12880875ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 17:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796435799; x=1797040599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5xL6f8cEPskyReXLV7UpVCsM/OWROtXCD2SJXmC/yQ=;
        b=E01L9pjsJo3oF5Gf8qHRjbHYhrmlhwjG2H1KghfCTJKzeBkw9C0mD4Qcd+YiIdBqep
         wMN1I+zKsUfmRvrOU1x+jkoUB/AeGaDizq4HbrUOHjdqfGRODi2aUrin8QpJHDwYELRM
         kGV6n1+hr7P+DUDC5yLH46vHnMVJd2Y14tBOIO/VPv46+BKubA5L8dXe5uduOOLE+Z7R
         hvmhkSVPZb87cc6jD6rvEeMRScWUAWnmONaRXnCyIHkle/V5P/tDyApwFgNBpaLqu/Xq
         GtVghLdVZuez8dvHCAxJ1r3i/xHSBeVDvZTtVCU2FJd4l16LRUJtEkGyLodHqgwegZaa
         uyag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796435799; x=1797040599;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5xL6f8cEPskyReXLV7UpVCsM/OWROtXCD2SJXmC/yQ=;
        b=pNlQCxOTkMN/5hXGW19crwC/9kAAzJWeD4XUIB/wFfSRUtfIa1ODaAUD6yPXtNB1aE
         oBt5nxkjYV4wMDtwmf+yVfbJr/+XdzPBvNvKhxh33BMRNaaJHIrC4BblNnWlzSB21uo7
         XC1vch0s6zQcyGruCjSxdC2Rhv96s3aI/bMrfn84Pbu/fIgJGhS2jDfQYBxHNSGqbECR
         M4uRMl6mkRM8EfXvHE3i4STVLZ2Yy7mQeXDN4SaKHHQdsOIOt5xAAj8PfNXtbxYBW3TN
         pEKt6GlWXUaaYLXAu3KnbAz4bzYj5pCWsWwuK+wY/WvH2MqIzYHf2b+NNEr/ARJ/H38V
         xIzA==
X-Forwarded-Encrypted: i=1; AL+hErH6q+zwKmLApjO9tTIHXZZO5Xh7zAidggHECYMiaiQMNydEySM4tHCK0DKrZ/VcDswmPro4VU40F1vbyc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgIqJN0Ty5s/nNGE6LC38Izk+7FneajVMQs2PePDCznGDdr2lW
	YHn99WpdAgu+LcwW1KptnS3ALex2FGszHonGnJfhSuyb8/mR7kaw0sdc
X-Gm-Gg: AZFdTZfzJcUaPVitbQBIVmUO3dLqcBj5/UWHfcMJqOturyWysdoXQYCpfA9ZSyz+8tU
	ad/9PfwbvYvMVt7i90j/9tM5d9WYCZ2kj3bJ/c12PNfxy4bvRzRUo2JiSpa2JsExP1lD0+1DJIZ
	H04mfvgcTBuioYrp7yJCia3NX6QW8OA6hpdFv3JDtok/zAn2XMhuYw1bIS9qsTyla9F0ndxIYNv
	VdlkBk20xFAwkQg/vStjBmCoAVuryYyUbgGO2hdqUW0SFLVxGwVUK38Z9Ubdlya807ZYfAHur/d
	N8Hc2cS6pJsqc2c1RIm6w/nHsX8r0Ko0A6DXHNM8KLnCuwI3Bu5gTfmws7gY+Il972wPTxYEfhN
	r2tUpgLOCPhrGU7Veo4yl0MY3BFO8LLqIRPK0c6pfi9f0DTUhrqTuFK/MwqQQPZ3A9wnEBDSIU7
	E90ErABWHHxrJvqAe5aPRGbovemtbixMXt0w8bM1/HXxct0CI2B1dtjm05dzPA3ZI1f2zfuaool
	uUkZXOdsIVk5ckKi5xwPXnXCuDKveeYV8Vxo8Ur9xEAXxzitB3Ffql+ig8WxOBw33Uzs85Z/ewj
	RNO8GvzVPANZY+iYzwwLtLsNPjt8bR8exiZ2tWW5uOdDUAG77oPkEw==
X-Received: by 2002:a17:90b:4c4d:b0:3a8:59d3:5317 with SMTP id 98e67ed59e1d1-3b5e067af58mr3229544a91.32.1796435798468;
        Fri, 04 Dec 2026 17:56:38 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm12056097a91.0.2026.12.04.17.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:56:38 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: crypto4xx - fix double-free in crypto4xx_destroy_pdr()
Date: Sat,  5 Dec 2026 09:56:33 +0800
Message-ID: <20261205015633.1478657-1-0xbeac@gmail.com>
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

In crypto4xx_build_pdr(), if kzalloc_objs() fails for dev->pdr_uinfo,
the error path frees dev->pdr via dma_free_coherent() and returns
-ENOMEM without clearing dev->pdr to NULL.

Its sole caller, crypto4xx_probe(), jumps to err_build_sdr: on error
and invokes crypto4xx_destroy_pdr(), which checks if (dev->pdr) and
frees the same coherent DMA buffer a second time:

  DMA-API: crypto4xx: device driver tries to free DMA memory it has not allocated
  Call Trace:
   check_unmap
   debug_dma_free_coherent
   dma_free_attrs
   crypto4xx_destroy_pdr
   crypto4xx_probe

  Trying to vunmap() nonexistent vm area
  Call Trace:
   vunmap
   dma_direct_free
   crypto4xx_destroy_pdr
   crypto4xx_probe

Remove the redundant dma_free_coherent() call in crypto4xx_build_pdr()
so all PDR cleanup is handled uniformly by crypto4xx_destroy_pdr() on
probe error, matching commit 746c908c4d72 ("crypto: crypto4xx - fix
double-free in crypto4xx_destroy_sdr").

Fixes: 5d59ad6eea82 ("crypto: crypto4xx - fix crypto4xx_build_pdr, crypto4xx_build_sdr leak")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Cross-compiled for PowerPC 44x (ARCH=powerpc) with W=1 (0 warnings) and
verified on v7.4-rc5 in QEMU sam460ex (canyonlands.dtb) with
CONFIG_KASAN=y, CONFIG_DMA_API_DEBUG=y, and fail_page_alloc injected on
dev->pdr_uinfo allocation: before the fix, probing fails with DMA-API
and vunmap double-free warnings in crypto4xx_destroy_pdr(); after the
fix, 10/10 failed probe iterations return -ENOMEM cleanly with 0 errors
or warnings.

 drivers/crypto/amcc/crypto4xx_core.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index 5b5b76882..83f9938e7 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -172,13 +172,8 @@ static u32 crypto4xx_build_pdr(struct crypto4xx_device *dev)
 		return -ENOMEM;
 
 	dev->pdr_uinfo = kzalloc_objs(struct pd_uinfo, PPC4XX_NUM_PD);
-	if (!dev->pdr_uinfo) {
-		dma_free_coherent(dev->core_dev->device,
-				  sizeof(struct ce_pd) * PPC4XX_NUM_PD,
-				  dev->pdr,
-				  dev->pdr_pa);
+	if (!dev->pdr_uinfo)
 		return -ENOMEM;
-	}
 	dev->shadow_sa_pool = dma_alloc_coherent(dev->core_dev->device,
 				   sizeof(union shadow_sa_buf) * PPC4XX_NUM_PD,
 				   &dev->shadow_sa_pool_pa,
-- 
2.53.0
