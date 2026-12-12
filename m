Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797073575;
	b=y+wk4Q3rTQvUJvqGTe73k5ZJ3+LlmI1Vu6Nw+MqhmQ4IRt7ZqeXmz2RHOCvwRgukDBX6
	 7raEpWPkJ/1xc2iIQASk5j3kQquQqe89MelT0wa6ic6QPjWhj6UlAce/womI0M1UDpgd6
	 P+f2qgHck9bjA5tf92Y3UDL0qQH3LynFhp5fnk+YbF8DafRPxrXkKoVHdgFBLK6uCuxkb
	 WCznmG2gTCZSRXeA1V0+do5GtP8YwhAEKztWdJjpIQOgP2+DUg5r8JMenD8rllHAU9po4
	 e5TDRCp2YXG1VyRTFBF4AYar2cLzJnvbmSkTCzkmkCKIOv+d3CJOV3YvpV9j96vanMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797073575;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KV8Ek9nLMYO0aNIIqA1vUz7zCtf6Q8tONGAECKpRB4U=;
	b=09DsCLLMoLt+pCmBoA0Fo6ULN17UZ0/WsYyZy38Dhpi22X6cIXDiDPTRnCM6T6SE1yva
	 N4OQPJ4TA6fKwziqFgAdS+bnocK99oTGgl3PtUNfDms77o2hhRq9YZL0JRSiYV8BBT5ZH
	 n1PLR7xLlWRb5BenbncvqrwII+JY128asC9KocoUhZoIJO0klMbhAbb0H9l5H1w+kQRww
	 V+GnpzY2KsT1S8W47lG2GS1hXSyqK44lZRfZFttmTYPFSERMTYGWhIsSWmM5racqOVtod
	 2tjvJtNVEpaRjgM/6N6knitT9GxXJY26/EqUNIrBAAV/9IBoBu7CQEjinivNHrSe5Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl47mr+K;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB4FE606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:06:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB4FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pl47mr+K
Received: by mail-pj2-f4.google.com with SMTP id 98e67ed59e1d1-3b426133d98so604562a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:06:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073574; x=1797678374; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KV8Ek9nLMYO0aNIIqA1vUz7zCtf6Q8tONGAECKpRB4U=;
        b=Pl47mr+KeTJLu052LaFiJjVxDOu27pZx7gRwy88KCfxhn9wnCnO2qcc/z24uTKy+2V
         qIT/O8IlsWJf5KRxRx88WaCIRUCu5e9g86RFqAzRTfpWZlT6F9L7l+nq5iJUSexQskoa
         nJ0Zqu36RhCrRzRjO3Yknk1c7ChRyxhiSD/IHbcq31TzZLYDbezvlsCRUPfSPb/NDSol
         zkTR/lQsXJC1kccqSd8dFuoGacmfIk070NvRm0PkuPoT7l/+rpf/+KAcNLy9P1nZ926A
         f8I0+x3R1vy8lzZlee7s/uDquAUOKXvoDF19fOUStylxPuMooaVG3lceBL1vo7/hUBoE
         vX8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073574; x=1797678374;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KV8Ek9nLMYO0aNIIqA1vUz7zCtf6Q8tONGAECKpRB4U=;
        b=SOMbR2B27dx3hf6r+SiDacnDWrugB7AND9uEx1igh77dv/sQ7bQqOlMgRAAFykQ1SD
         x97E/DcrJ1dXc048UiqFk0+SNM+twkV65hIHh5Q1WIVmt6r/BO/FVRYOTRP9bqPxraBO
         moSleRlMAWNQp2vN5JaEW1fI7IRCqtrAv8iRQgis5M9vHqapc/zBZuftXlimBxXqIPe/
         Ffnm3XXMEPkwnhJVcToV1S+ErAl2shQww7SC3HbYOgrBpfW/ceXwThWdGLU6UyHXbb3P
         vR2iU7rkqXNC8ErB3DxnMJhW/761aZxlDj+UJI29/0bliF3binp2LPHz+3tirVgrvwP8
         vtAg==
X-Forwarded-Encrypted: i=1; AL+hErGKqc5IrZ51w/XeOMBtFhTQumFqmCqsYD5mBj6L/aIA9uj8QyD5cXSgNVTSs4JhFil2cwclf9FaU/Svl+A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWO37Lt2o3DqcXy00cOVvHintwAPbaSokMc8b9BnGg3KpvfLMr
	JGZHw45PJ5F6JaB/9oSBEg/KiiJ4B2XX5Z8yOcsGtSg2W2VKvmza4Std
X-Gm-Gg: AZFdTZfIrcjtvXtM1vkiAJLVNs9DtBRAQrSXhMKw2kTha6o26Le6Hfl4ieX/+nXRhrr
	JFVdAbjWqZZa90L8DBnof4ReriTb+ClwHmWXeoTQY/07lH9/GFsGbYKTz6z+8Bl00Br2g1qlMoz
	UxB/B8gxlhZs2MUK2usTvOpm1V93gBLaPoUdDWIFCFu1/x4pL0aRBIFGDT5m3udLI/z9oNPcnSH
	Q2JzMrbvWuUjrWvh+MOhB/Z2CJt4GfY86eER7k9X4FnTx0Ii1LVh+x/3fA/mllpczuf6nrJvxDS
	+jzeVEZT1Mve4EfNHmeTG6b90OdD6d9paGut+phkpxV84AeYMJCzdDAxie2HqZJfJCPIFio1vUm
	2xynPDb8831ys1LDW1WP1b8YrnWYJndc7A4wKvjAQt42Y14GxyiEa9oncB1+v0e03nyGyCxwB41
	t+tXQN1gPrSkKUSnaU3XbxuAT4PnU2Pd5I1lc72Yk8NLsgIiMOaP4JpCa7qZwx44KpFNMCd38Pq
	TWT6dc6M6bXcjzTBC0PKgNbsUBkX/tZoaM0gon8mCWt/LgoTzUOG5UyRV0PwvOMPIkZRJtqbqUb
	1k2/JJQeBBspq8Kdd7YNkz58wruNOyZCl8k3tQCV2XDn3ijA5MdzyzJqHz6Sh7GmRhxGoys40zQ
	GXjD7VqtcvRok
X-Received: by 2002:a17:90b:568f:b0:3a2:b16d:928b with SMTP id 98e67ed59e1d1-3b8ea02f374mr355073a91.46.1797073574158;
        Sat, 12 Dec 2026 03:06:14 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm964145ad.51.2026.12.12.03.06.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:06:13 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RFC PATCH v6 3/4] zram: backend_zstd: use multi-page size for zstd parameter setup
Date: Sat, 12 Dec 2026 19:05:47 +0800
Message-ID: <20261212110548.2540976-4-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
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

From: Barry Song <baohua@kernel.org>

zstd_setup_params() passes PAGE_SIZE to zstd_get_params() and
zstd_get_cparams() as the source size hint. When multi-page compression
is enabled, compressing 16 KiB blocks with 4 KiB-tuned parameters limits
zstd's match window to a single page and prevents it from finding
cross-page redundancy.

Pass ZCOMP_MULTI_PAGES_SIZE instead of PAGE_SIZE so that zstd configures
its parameters for the multi-page block size.

Signed-off-by: Barry Song <baohua@kernel.org>
Co-developed-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
Signed-off-by: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
---
 drivers/block/zram/backend_zstd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/zram/backend_zstd.c b/drivers/block/zram/backend_zstd.c
index 824174815ddf..63f133fcb4b3 100644
--- a/drivers/block/zram/backend_zstd.c
+++ b/drivers/block/zram/backend_zstd.c
@@ -73,7 +73,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 		return -ENOMEM;
 
 	params->drv_data = zp;
-	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
+	zp->cprm = zstd_get_params(params->level, ZCOMP_MULTI_PAGES_SIZE);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
@@ -81,7 +81,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 	if (!params->dict || !params->dict_sz)
 		return 0;
 
-	prm = zstd_get_cparams(params->level, PAGE_SIZE,
+	prm = zstd_get_cparams(params->level, ZCOMP_MULTI_PAGES_SIZE,
 			       params->dict_sz);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
