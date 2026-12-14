Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257229;
	b=An4SUWm6ING9gU5zQ1GAxVuYvSkoB38JIxWRt5JnHXC9QranD+guWmSamH4MTfZdeqcq
	 iB6AElQKcVstJ+vGRfLL4Qewgbhxe7IHTiofWHbFPuH633t6nYGcJ4fj2MQDkTg1jBl0+
	 TTC9kfZu7VLir+YCfSVfovPt273XhfT7O+6DAI2e61l4Os+KJl8XA0IJdzieEM38ziL8V
	 jHwoHJJl+sQUA7gUOAqY3bdqZm6BbR7kOx7X7/BGqygKZmeBeWAnpqHhJd5ZF85iRHRTC
	 pk7Q2h5TxjsRIyij8HsOJE2ubhVxYmRR5WUgVWKYb3ujLviXKlazuDt8qyzinKkjMBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hlE0PQBSrKZM4CI5doh4iG5i3J1vfiAWqZ9SsS0jJxM=;
	b=kIN88oYmUmJgSOHFlJaB7ZLEqYK3uYg/5LZJkxbzINXdfm0gPPf/2vhJd6yYrFM8jR+z
	 Z6nww8AtFxG3598mLA5eJSmM8Zxbz9LX8R0wFwuE3b2VHI2OTWbJT+guVGwfxy1D7Irei
	 SnMh9DJ7kKlv0OqMNI/5TzTdYVssax9N+68RMz6JbpATL6ImsTLENaXfRukWzGVI5Ic3a
	 Wxadr5WdJiFutK6sQi5htbLzHHSoh4fv75W6N76DL2d+L/fAh5QVwL0L0dqQ2YsAmKzfF
	 jt0UUdlJzqptwpXT4lfmulWX/JU7RGTzNNRYyjRZDYX3CzgRXmpu7NlBJ9uBiKZHW8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCLgIqtF;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE6E1606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:07:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE6E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JCLgIqtF
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e06f5f4816so198890b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 06:07:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797257228; x=1797862028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hlE0PQBSrKZM4CI5doh4iG5i3J1vfiAWqZ9SsS0jJxM=;
        b=JCLgIqtFd6IiGl5L4COJXisbhxrwXmERMJbj5T7+mt8KrbWPtgHjlZF9lAk6Fm6nYF
         Ql2iNE8TUXzLeP9KzV0/3m49D2G0bLFCXj/G+DcETexaFdf2ykby2yrcpON4RZ6QJnN7
         75bpp2akIoeYIhv/2uuAt6JvjloYRLRWr3nyhXNV3m2ssNfrHLoqs0WMQ9iNrqe/faYS
         QmnFXWZd2jxfxL5gy8pIlkweUh/oowYcx0o+2X05csn+jdQCvYUNk70R7OY0yILGVbbK
         UXWfD+YODsx1HLQgfvVFpvGbrav1nIaLSl8++nwTuBd7dTYIUrN5y3XwAm9vQ1iesEIJ
         KXeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257228; x=1797862028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hlE0PQBSrKZM4CI5doh4iG5i3J1vfiAWqZ9SsS0jJxM=;
        b=ZdVj/oruT2qbTI5KjzRPqhziNhztzB4Fm0TLX+aHsQm4XMM3L/26hCMB+OSdFWBv9l
         awcuZl6OEyf7/G/ybmRs6xrMstqbks3FvfuUcteVhSpCEMteGAu0+YFcKP2Dk3QeacvA
         BzjtdUnpgPKdDA91mVpepccH0LHylg+7Tijn6qQnWWngGe6LFIwvSmQyYHpgOEKmvJL5
         6UZM0p4l1SIDfzT37kfzyql4uGPmcX1IxKB36QTfz1xt8nCvXlK/BaM9njsr/rpwxa9N
         bRAIk4GXjjBz8o/vERk/S9uaJ0p862d0eQZSY2Gv5s+ujQ0/WHpQu93vLhE+zz9J3bvy
         dYcA==
X-Forwarded-Encrypted: i=1; AL+hErFJO8AllsU2xjdVI/BtvNX9okcmAZY/G38ELZ0G0Frc8jjDPNQy5AX/yytAcFtyoTku3M3bl1TUdyF1K9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvOOrVV9Sv8S8u6WUhWCwH2b8113mf41tvvtDbx2rGldcseeAj
	Mn+2AdCioWpmvR4Voa75s5GVrwQfHzH6C32iiEO7btUFmKufCAX3N9HW
X-Gm-Gg: AZFdTZccMUp6Na5iIefkrz7EWT6ab3T0xU8MFeKpJe1L5CMsmM+xa/hfynJPT1wZiPG
	QasB4ox/eQ0At/vRPQ+KPge/70JF+vdS6Idd5dUppsgxvDfJh8FZiREEVIXWf6ZXxdvClheBX5i
	rj+xyRGW/Ngm6ShWZkeHA6vyIDuFZI8VVUZfd7tO2tOaCdWKkkx40HN5dl/nm7G4kiH3B5L/h/u
	1kJeLX5VH+Xl1RRcGDp6bysHqbSp8ROl6irUmAXuP9wmA82B0Iu8KPmajZAfI4o/biUkvSm8rRk
	ZcPXiYEIyNyzozpgA8lZr8KDcYrBN+s+Lm2IAbJe5llBkpl+eXhjTRp6fKHYAMg1y+zEsagUWIe
	94/jPV0I167ig4p50F1iCX2Yr78UuHoFIfs5B1o/+UnMhHdNOpHNdQsFy4I8qhEkdM24XaSHliO
	Eye+i378P+rbOiybqmEnjc4OeRufBBRN6cFiZCY8mwEIno9WFRL7aZ/qtT+Jq+oePSps+NO95sG
	wVQ+SgGHXhRhm1PwPR28RgW+ydKdZR9JwCg9b/Cn+FFjVOHk14kKc8qwmAih/BOsxbPns/ehhr3
	Q9gkDVofe9gsoognJm5g7KUMZfvg5onwj8niLC/rTPDZ04CY5er7QgmDUN5cLxMHpC2BTRmP4eN
	x8lVPOrABL/+qKeVcP4SbJWhvIksVIPoZvzaWvrfaDx28DZn7iT+s0cUB+g0Dm6w=
X-Received: by 2002:a17:90b:1fcf:b0:3b7:e55c:187a with SMTP id 98e67ed59e1d1-3b8dcdb783bmr9693666a91.2.1797257227792;
        Mon, 14 Dec 2026 06:07:07 -0800 (PST)
Received: from localhost.localdomain ([123.116.41.212])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b5ee3ebsm50387a91.10.2026.12.14.06.07.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 06:07:07 -0800 (PST)
From: Junze Cao <caojunze424@gmail.com>
To: nzzhao.sigma@gmail.com
Cc: akpm@linux-foundation.org,
	axboe@kernel.dk,
	bala.seshasayee@linux.intel.com,
	baohua@kernel.org,
	chengming.zhou@linux.dev,
	chrisl@kernel.org,
	david@kernel.org,
	hannes@cmpxchg.org,
	kanchana.p.sridhar@intel.com,
	kasong@tencent.com,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	minchan@kernel.org,
	nphamcs@gmail.com,
	ryan.roberts@arm.com,
	senozhatsky@chromium.org,
	shakeel.butt@linux.dev,
	surenb@google.com,
	terrelln@fb.com,
	usama.arif@linux.dev,
	wajdi.k.feghali@intel.com,
	yosry@kernel.org,
	zhangbo56@xiaomi.com,
	zhaonanzhe@xiaomi.com,
	zhengtangquan@oppo.com
Subject: Re: [RFC PATCH v6 3/4] zram: backend_zstd: use multi-page size for zstd parameter setup
Date: Mon, 14 Dec 2026 22:06:56 +0800
Message-ID: <20261214140656.40383-1-caojunze424@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212110548.2540976-4-nzzhao.sigma@gmail.com>
References: <20261212110548.2540976-1-nzzhao.sigma@gmail.com> <20261212110548.2540976-4-nzzhao.sigma@gmail.com>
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

On Sat, Dec 12, 2026 at 07:05:47PM +0800, Nanzhe Zhao wrote:
> diff --git a/drivers/block/zram/backend_zstd.c b/drivers/block/zram/backend_zstd.c
> index 824174815ddf..63f133fcb4b3 100644
> --- a/drivers/block/zram/backend_zstd.c
> +++ b/drivers/block/zram/backend_zstd.c
> @@ -73,7 +73,7 @@ static int zstd_setup_params(struct zcomp_params *params)
>  		return -ENOMEM;
>  
>  	params->drv_data = zp;
> -	zp->cprm = zstd_get_params(params->level, PAGE_SIZE);
> +	zp->cprm = zstd_get_params(params->level, ZCOMP_MULTI_PAGES_SIZE);
>  
>  	zp->custom_mem.customAlloc = zstd_custom_alloc;
>  	zp->custom_mem.customFree = zstd_custom_free;
> @@ -81,7 +81,7 @@ static int zstd_setup_params(struct zcomp_params *params)
>  	if (!params->dict || !params->dict_sz)
>  		return 0;
>  
> -	prm = zstd_get_cparams(params->level, PAGE_SIZE,
> +	prm = zstd_get_cparams(params->level, ZCOMP_MULTI_PAGES_SIZE,
>  			       params->dict_sz);
>  	zp->cdict = zstd_create_cdict_byreference(params->dict,
>  						  params->dict_sz,

Hi Nanzhe, Barry, and all,

This is a very interesting piece of work. Nanzhe mentioned it to me a
while ago and pointed out that the current bottleneck is L1D cache
misses, mainly because zstd's match tables at 16 KiB far exceed the
L1D cache capacity. Following this direction, I found that simply
tuning zstd's parameters yields a substantial speedup. Below are my
measurements on Pixel 6 (4-app anonymous memory corpus, 795.29 MiB):

Metric       4K (13/12)      16K (15/14)     16K tuned (13/12)
-----------  --------------  --------------  -----------------------------
Pageout      3.626s (1.00x)  3.039s (1.19x)  2.577s (1.41x, -15.2% vs 16K)
Comp. Ratio  3.967           4.444           4.438 (-0.13%)

With hashLog=13 and chainLog=12, the match tables take only 48 KiB.
Since most platforms where zram is widely deployed have 32-64 KiB
L1D caches, I think this could serve as a general optimization for
16 KiB multi-page compression.

I also noticed that if the kernel sets default level=1 for multi-page
zstd under the same parameter cap (shrinking the single hash table
from 128 KiB to 32 KiB), pageout time drops to 2.385s (1.52x speedup
over 4K), with compression ratio dropping by only 0.062 (4.444 -> 4.382).

Below is a minimal diff in backend_zstd.c capping hashLog/chainLog
and defaulting multi-page zstd to level=1 (while still respecting an
explicitly configured level via algorithm_params):

--- a/drivers/block/zram/backend_zstd.c
+++ b/drivers/block/zram/backend_zstd.c
@@ -10,6 +10,17 @@
 
 #include "backend_zstd.h"
 
+#define ZRAM_ZSTD_MAX_HASH_LOG	13
+#define ZRAM_ZSTD_MAX_CHAIN_LOG	12
+
+static void zstd_cap_cparams(zstd_compression_parameters *cparams)
+{
+	if (cparams->hashLog > ZRAM_ZSTD_MAX_HASH_LOG)
+		cparams->hashLog = ZRAM_ZSTD_MAX_HASH_LOG;
+	if (cparams->chainLog > ZRAM_ZSTD_MAX_CHAIN_LOG)
+		cparams->chainLog = ZRAM_ZSTD_MAX_CHAIN_LOG;
+}
+
 struct zstd_ctx {
 	void *ctx;
 	void *mem;
@@ -61,7 +72,8 @@ static int zstd_setup_params(struct zcomp_params *params)
 	struct zstd_params *zp;
 
 	if (params->level == ZCOMP_PARAM_NOT_SET) {
-		params->level = zstd_default_clevel();
+		params->level = IS_ENABLED(CONFIG_ZRAM_MULTI_PAGES) ?
+				1 : zstd_default_clevel();
 	} else if (params->level < zstd_min_clevel() ||
 		   params->level > zstd_max_clevel()) {
 		pr_err("invalid compression level %d\n", params->level);
@@ -74,6 +86,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 
 	params->drv_data = zp;
 	zp->cprm = zstd_get_params(params->level, ZCOMP_MULTI_PAGES_SIZE);
+	zstd_cap_cparams(&zp->cprm.cParams);
 
 	zp->custom_mem.customAlloc = zstd_custom_alloc;
 	zp->custom_mem.customFree = zstd_custom_free;
@@ -83,6 +96,7 @@ static int zstd_setup_params(struct zcomp_params *params)
 
 	prm = zstd_get_cparams(params->level, ZCOMP_MULTI_PAGES_SIZE,
 			       params->dict_sz);
+	zstd_cap_cparams(&prm);
 	zp->cdict = zstd_create_cdict_byreference(params->dict,
 						  params->dict_sz,
 						  prm,

Would you consider folding this into v7 (either the 13/12 cap alone,
or together with default level=1 for multi-page)?

Best regards,
Junze Cao
