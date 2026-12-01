Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116038;
	b=UxEMV13mpMhC+v6RESxxB3SjwA7ptegvv4FDOH7R/bYD1VYOvuXar29L3KiiNqrkPQzI
	 j0KIhmc6aqNPiYLx4nMEuX4UZ1gx5GeOrxPMQIgLo/CgoVpw5gFxY8AHEqnxkcSPYTW01
	 MSrVlv8GBPWXev40CewJ4wNpS7LbYPXjHaurAGhf7rIBuIdtaTuaULKWlT+zQYUtO7Pxz
	 ZMVk8iUq8TlUvSlO7mS7Mpg4AKRi6lYV1cgUGtJ0DPFXN/dRGefNc88aBKXIO04MbVxtS
	 b3nQWTjKCWvwFwgTF2fFGBnyP3DC+Gtoq7GNOVmi/oW821mbekjipPz6yaXz360ssKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zUxYcqv7fMM98JHKxsZdpe9x6fezVvP135kFeASS5Oo=;
	b=F/HWONIi/9g+xLUuwFqMw24fsV3ruhTr66p/cfwkKDQqHRlbh2CtN2K9ScpDs5hbY66X
	 6U5pvpb9fkTGAO3FtrhEDmRUlJvNVBNhwC0qQ/Rcqzrz8Du0/8GRC1uBLRE9YIOw6bQsr
	 cuGUlcaWVNs8iIHHPrshcvoBfNzpQmsfWYv3JgL3hpPtOmbPYAe2+1tH5z3lDsWvkm9Q+
	 k/VGW5Yji3bNm3QyJh/Gw/O8D7ul+hubLcYPDNIOuqM8Ri+synnNkSPu9lvCkqCVXbqwP
	 XMLPITe16oUU0J4ATHqtc0gH5nyX4xb9MKML0iM1zsUSGF9ZJxJH7BTiLUsnI+5qxRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Cm1pQTZl;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F974606A687
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 09:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F974606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Cm1pQTZl
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4021b572dso7070084a91.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 01:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796116038; x=1796720838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zUxYcqv7fMM98JHKxsZdpe9x6fezVvP135kFeASS5Oo=;
        b=Cm1pQTZlAQL0M/n1vYJ82FmIwap2Mq2miPu8jjobCH4IjuiwdXoxxYzJGuSjtEPl4k
         dwzOJfPuuCUVTKGUYmWehJ+KlrlepH2n2l8ElbML6jeaGrYNCnTg2YY9e1l/McX03IJd
         9kmLnM1wFn1uZuHYmEAT12dmo+D/Tu5wV1yv4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796116038; x=1796720838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUxYcqv7fMM98JHKxsZdpe9x6fezVvP135kFeASS5Oo=;
        b=wviUbYDzektpJpyPfg//DQxIqkFIHdR7zBb9zaLMNPc5N9FR5NJumerXGCWVZCBmf9
         0hxH7GFDKLpYHiZXUe1ezIDqJgRqgLHtzd95bvYgfq7OTd22VmSFbxREHNC78NvNmYI/
         Vrv0q8Bn6oj0sRbslF9RYZTxkGpKxuL8xXRFCrGtYPiU7h4AY9hIYYhrY7w+3YXVvq9L
         8aTuOoQL3ASr95tmRUyRLF8rRLgqHVQkwaWYy2K07tDfs0No76uRsf1aM1HQ6SYR2BRZ
         d95epscJobqNfZVuLMtUeWGSttjL8XRbgE6cGb+U/n6l4yIaZpjEr79rAM1w9NIFYMmh
         LT1g==
X-Forwarded-Encrypted: i=1; AL+hErFPSsEmRtgYOm49ZsGbR+VHtsDgzOii0RQGcNDYkY1flIRJLqK9alIxk++De/JplmeExxa5vyRnMr49Osc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bRXEC9uVtOZd7c3sYeu3nbW+qdJcns83+qa5rOmmWBXP4mZ8L
	QOeiwCQHJaPhvkLHXqwppz6Ny9wLggwV6nFBNhBtigwGsP53Vpk7LNVYReBtj38nDQ==
X-Gm-Gg: AZFdTZd2VBnXz7kC8AC+tvuILoMJlMGVLXaXmx8ECzDeJ1IuzUGE6YOiMVKsS6+x7tg
	bvbh54DmlE+kvunFfFUkPoqM+HTa++vMXeY80jHusQ6aYjf4ZEiUc/QxSOm97ekJywB2wM0MAwk
	VG+oS7debOv158HUNqrXs52n4OKLIU9SC1nRyd/TdNNhbbZjkPaXPOwFGkeYBNsJ57smHI1IQ5f
	pLsmjAYS7pZhH3RFF9sEwYo6duNXOHnkAi6JG3gN8BFX7LHLQwB7ajQ7BmCuXteFAorI1kBXKZc
	R2kF8Kylfhdk3bz1wPPdMTuQ3bJGXzfN1nBi0BdaRoeCwwdn0jQeY36k7uvOkZHoAo2QCE77UNw
	h2dVNMHmFCx+HNRzOiB1Osu/xL3Q5XHfy2LceejB9C5/46xJWnF/R3VP/gY4/phfQJ7SsfcJiGJ
	4ZSH+Z2SALBr2xgG0Lcl17hkW6L4DXVq7ccX43TdjIn1AsEj4MAcMks61iTZKVxXxgV8G6FMVln
	2b5b8XAr2ChyRw7SaAqHAzfc5mTHVdANGFpORpuq78iBi1/3ROiPPm34OpC/garG+1EdO8M8DId
	fGaG07wnuLdVrRDBcIfKGJgheyOFaWGp45nYkFqn8AkrTWe8JDeZqwyw8xm4Dn/wxe+kxZ+6EmM
	/k5J8kefp7pamw/umogyZPFXXNTOeCizntMTyT3ym
X-Received: by 2002:a17:90b:2c87:b0:3ab:f2a9:cacd with SMTP id 98e67ed59e1d1-3b41c94df73mr38017149a91.49.1796116037735;
        Tue, 01 Dec 2026 01:07:17 -0800 (PST)
Received: from tigeriii.tok.corp.google.com ([2a00:79e0:2031:6:b627:1570:b7a8:70e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40f4312dfsm58688302a91.3.2026.12.01.01.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:07:17 -0800 (PST)
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Minchan Kim <minchan@kernel.org>,
	Richard Chang <richardycc@google.com>,
	linux-kernel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: [PATCH 2/7] zram: validate level before allocation in zstd_setup_params()
Date: Tue,  1 Dec 2026 18:06:35 +0900
Message-ID: <20261201090703.1040645-3-senozhatsky@chromium.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
In-Reply-To: <20261201090703.1040645-1-senozhatsky@chromium.org>
References: <20261201090703.1040645-1-senozhatsky@chromium.org>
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

zstd_setup_params() currently allocates ->drv_data before checking
params->level.  Validate params->level before allocating zstd_params
and compute zstd_get_cparams() only when a dictionary is present,
so that we can drop the error label.

Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
---
 drivers/block/zram/backend_zstd.c | 24 ++++++++++--------------
 1 file changed, 10 insertions(+), 14 deletions(-)

diff --git a/drivers/block/zram/backend_zstd.c b/drivers/block/zram/backend_zstd.c
index d55615f34300..824174815ddf 100644
--- a/drivers/block/zram/backend_zstd.c
+++ b/drivers/block/zram/backend_zstd.c
@@ -60,47 +60,43 @@ static int zstd_setup_params(struct zcomp_params *params)
 	zstd_compression_parameters prm;
 	struct zstd_params *zp;
 
-	zp = kzalloc_obj(*zp);
-	if (!zp)
-		return -ENOMEM;
-
-	params->drv_data = zp;
 	if (params->level == ZCOMP_PARAM_NOT_SET) {
 		params->level = zstd_default_clevel();
 	} else if (params->level < zstd_min_clevel() ||
 		   params->level > zstd_max_clevel()) {
 		pr_err("invalid compression level %d\n", params->level);
-		goto error;
+		return -EINVAL;
 	}
 
+	zp = kzalloc_obj(*zp);
+	if (!zp)
+		return -ENOMEM;
+
+	params->drv_data = zp;
 	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
 
-	prm = zstd_get_cparams(params->level, PAGE_SIZE,
-			       params->dict_sz);
-
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
+	prm = zstd_get_cparams(params->level, PAGE_SIZE,
+			       params->dict_sz);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
 						  prm,
 						  zp->custom_mem);
 	if (!zp->cdict)
-		goto error;
+		return -EINVAL;
 
 	zp->ddict = zstd_create_ddict_byreference(params->dict,
 						  params->dict_sz,
 						  zp->custom_mem);
 	if (!zp->ddict)
-		goto error;
+		return -EINVAL;
 
 	return 0;
-
-error:
-	return -EINVAL;
 }
 
 static void zstd_destroy_cctx(struct zcomp_ctx *ctx)
-- 
2.56.1.839.g22a8290db9-goog

