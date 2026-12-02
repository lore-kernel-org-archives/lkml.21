Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796172415;
	b=1qK2EWWykL+0kYLmNBMJ2XQxROjBmpOgdNHTtFElOLJYsct8s5lRWdj2oY47GA30jv8A
	 fypQPRgwIJhBCiAW4KLvLxTMa7cUVc0CpX2kwip3k/b0KBPL/XYVtdFwRjPPu3iqybjAy
	 +vOwQLGXGfG0P48KnDshkmHI9vutm2yK1WwLphY6CYVJ1zgVdr1eKd0BgRoj6dF54qv18
	 yuFOecVCYkrN16OkilqDkqw7u8BF1dioK5wpjAWuyDUIvoXE+sut1k9PXJhOW/FTCWrMl
	 +UYT8sdiQPoobspVf1DPchmMysGANGMX/j+Fs2RejAF/NvlMNTMVMK1TuVLi8jbaBKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796172415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=URAVPnTob0i9dBxyjUFed2iDrMYVnSKUOXIxKjlPS1U=;
	b=03QFab9OnynKs3hUFYk0eukyg4k8x+BaBT+1NIshAp7boUxPwrAyd7xjkdj+EFEIOoHd
	 50V5NDPTBMd0hkvfI3viEYEeps1pBF2hnEIWmtV9/GGZj4X/GN6WLEsRUCqYDGl4qcra+
	 cOY/O1I5yuBKXdQEusx/a58vVBIW0AqzFnTUgAL+NMe2kdzlmghMTky5NvM53KDa3aVvZ
	 HYerW07fHmVKOlGQ5Cc+6BucRNb+XNNTesNcoiXVCB5dD67la0kOBdPb70nbE1Snq9MDo
	 iIdR4wT4hI8SuPWYvD2AGS4GBxkdf2U9v2JwkxuP/QpEqCU3wtaKZmwZp/WWIQ93nlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBfkT6Qr;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449E8606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 00:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 449E8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BBfkT6Qr
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-386d822a548so873756eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 16:46:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796172414; x=1796777214; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=URAVPnTob0i9dBxyjUFed2iDrMYVnSKUOXIxKjlPS1U=;
        b=BBfkT6QrlZwFUkmB6CRDLbf1sITlQZ08IPRqW8+isO8y7n8NgDo9aq8tGuP+ncaByE
         Z4LcErYiGJ6ZDhiF74c1QZHBW9Wyw3nH4598W3mGZed5uzzewjX8X9eoq2Izw/gKOqqJ
         dBRSvDM/ygBkwAuhrVey7kzibH1mb8qhYqpYPqOR84a0YtIMZWezl8iRIFs0rBM/iby8
         3iTG4XlAfwTWngLYat6c3guDlGEqmh+Jg6+XfC6PWp1C6c6ep49rSGCMSZpgqocPKMk2
         NpLsS2r6QLKp6+E4c8jHIf6JzUez6lHUfqpax6friWBIUoLCJvTiIXZnl/tqpPIfSK+c
         Ryow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796172414; x=1796777214;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=URAVPnTob0i9dBxyjUFed2iDrMYVnSKUOXIxKjlPS1U=;
        b=eqRCjT4/pKDO1Q1skoUGiNjl8SWjYDl2/JWPWM9tsCF8LAWFvp5rBEgG/Y2dYxydGX
         /cSYzp40U3TPSrjV5N9Keg/wKN6LrmLG+ucN+Kp6hAqmjjUkK0r0n/gsqkbH0C8Zu9MJ
         J2w64bz/ScJusTnpTAfkRV20DQE3xGrhX0qpjizfM6IeNe3RH+CqINIdUks7qzY1h1KU
         eWziGDfzluLOK0Y4JHCBRXdxnf6KAhuxbQ2P5ZzixgT0WrMVreHl1fEQ0t7dEIP1oXKv
         CEugmuCdrpt2Jzyju+dJku+fkjbto1nenLAljNaCtJS2RH5o8Yi1YAPxIqe5Z6kVLwoN
         98Tw==
X-Forwarded-Encrypted: i=1; AL+hErHhdQ639ss2u3qhUB+sIPps9mbhX62o/ENjV7xOTlNPQhJqgib8xXOgftsXJ03M7jbmkziP9RYxhyWQPUM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+isXzhdqlWP1KI2pvJjNnWK/jgwR55IEY9S2l6vAWZt37ub+tn
	XNrVCsX3NNYVZ06m66mPC0FBI/aZrHrnnXf+8lFRP3v6H6082D7O/mo3
X-Gm-Gg: AZFdTZfxkPsj7ZXaBavMR+uYjCQIrdnEE0eLJMf7NOn5boeTWkBbHW9K2xkttG7VI4h
	KhAj3KOzCWgSTLfHZUgU2rmk8lfHK8JNHh+mvweKVg7+13tR1cVmEQu1V+PerezW4hcERBOK/8F
	Xr0d1c4fwiKBcLVGcX2z4Dy/pgcuYYc2BE9+8K8H8ZHWrOXzj0tWeF4G22kHAIDfn9oajR2o3Td
	oZFXEjHy9PVn3gjMi86C49yr4URFBbLhhdl5IPS+r9hrUvrMyghB4z4JxfSPHJiLQz47xlGtutY
	fwdePDduLL8Ealbmd6ATeK+jmtFtgSKADoNIV8TJJAm2MuDKQXOjVpcoa7nDWIOMU+DeVTbNICa
	7vYVjVCPT/kPs6ZU8jesMfR2kIRkb23DbocGVg+Z9iynBezaTrBkviWM/WX+7iYNxSW9cYo3HsI
	BS9KBKyyWkh4CJ2tcuheLsaQq3JJKAT/nQQd25s2pSxL7RKx494IgFJfNQZzIaL7aFKuM+PVGoU
	kyaOr/RYxrE5/7aVZymW8XgM7tGq1uG2gvjPnt7Yc9R0HyiZzsSuu/CWwLCBc/mg5MCQ85slrhw
	HDoPkrALd2g/mhcFmdGoYIAm9qMZNsMyvkgSl/BSG71ZWfHjEgZmy8v/hdYnGUdFFf8=
X-Received: by 2002:a05:7022:f516:b0:17f:641e:7f6b with SMTP id a92af1059eb24-1b556850c86mr49698871c88.1.1796172413957;
        Tue, 01 Dec 2026 16:46:53 -0800 (PST)
Received: from o6.lan ([2602:fce1:44f:115e::])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5566c3052sm87300204c88.1.2026.12.01.16.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 16:46:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] mm/zsmalloc: remove shrinker
From: Xueyuan Chen <xueyuan.chen21@gmail.com>
To: Chris Wiseman <chriswiseman@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Minchan Kim <minchan@kernel.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, 
 Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
 Nhat Pham <nphamcs@gmail.com>, Chengming Zhou <chengming.zhou@linux.dev>, 
 Xueyuan Chen <xueyuan.chen21@gmail.com>, 
 Xueyuan Chen <xueyuan.chen@vivo.com>, Barry Song <baohua@kernel.org>, 
 Brian Geffon <bgeffon@google.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
References: <18ed2967f99a2eff.3137322e32332e3235332e313736.2c2157.0000sendgmr@google.com>
Date: Wed, 02 Dec 2026 08:46:47 +0800
Message-Id: <179617240731.1264751.12816850511510649606.b4-reply@b4>
X-Mailer: b4 0.16.0

On 2026-12-01 15:02 +0000, Chris Wiseman wrote:
> zsmalloc registers a shrinker to run automatic pool compaction under
> memory pressure.  Because zs_shrinker_scan() calls zs_compact(), it
> ignores sc->nr_to_scan and compacts every size class, taking
> write_lock(&pool->lock) and per-class locks (dropping them only when a
> destination zspage fills or pool->lock is contended).  During active
> memory pressure, swap-out allocates concurrently from the same size
> classes, so physical pages freed by mid-swap compaction are immediately
> reallocated.  Incoming swap-out refills free slots on its own, while
> shrinker compaction contends with page faults and swap-out.
> 
> In the RFC discussion, Xueyuan Chen reported compaction stalls up to
> 269.68 ms (p95 38.86 ms) on a 12 GB Android device.  Testing on ARM64
> QEMU shows that removing the shrinker eliminates mid-swap compaction
> churn without increasing active pool memory usage for either zram or
> zswap, and cuts zswap page-fault latency under active swap-out:
> 
> ARM64 QEMU (Linux 7.3.0+, zram0, 16 boots per config, ~240 MB swap-out):
> 
>                                        Before      After
>   Pages compacted mid-swap              2,218          0
>   zram mem_used_total (mid-swap)     121.0 MB   120.9 MB
>   zram mem_used_total (post-compact) 111.2 MB   110.9 MB
> 
> ARM64 QEMU (Linux 7.3.0+, 4 vCPUs, zswap lz4):
> 
>                                        Before      After
>   Active swap-out pool size           95.9 MB    95.1 MB
>   Active swap-out p50 fault          3,262 us   2,414 us (-26%)
>   After swap-out stops (holes held)   44.2 MB    65.1 MB (+20.9 MB)
> 
> For zram, userspace can still trigger compaction explicitly via
> /sys/block/zram<id>/compact (zs_compact()), and mm_stat's
> pages_compacted now reflects manual compaction only.  For zswap, the
> shrinker only reduced pool size after new swap-outs stopped; as
> discussed on the RFC thread, reclaim-time compaction hurts active fault
> latency without reducing active pool size, and any proactive compaction
> interface for zswap can be evaluated separately.
> 
> Remove the zsmalloc shrinker callbacks, registration, and header
> include.  Because zs_register_shrinker() was the only remaining reader
> of pool->name (zs_pool_stat_create() passes the name parameter directly
> to debugfs), also remove pool->name and its kstrdup()/kfree()
> allocation.
> 
> On arm64 defconfig (4K pages, Clang), this shrinks struct zs_pool from
> 2128 bytes (34 cachelines) to 2112 bytes (33 cachelines) via pahole and
> reduces mm/zsmalloc.o object size (scripts/bloat-o-meter):
> 
>   arm64 defconfig (Clang):   30684 -> 30127 bytes (-557 bytes, -1.82%)
>   x86_64 minimal (GCC):      12584 -> 12169 bytes (-415 bytes, -3.30%)
> 
> Link: https://lore.kernel.org/cover.1786003779.git.xueyuan.chen@vivo.com
> Suggested-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Signed-off-by: Chris Wiseman <chriswiseman@google.com>
> ---
>  mm/zsmalloc.c | 76 ---------------------------------------------------
>  1 file changed, 76 deletions(-)
> 
> diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> index f263bd2b8d46..17ef924f748b 100644
> --- a/mm/zsmalloc.c
> +++ b/mm/zsmalloc.c
> @@ -38,7 +38,6 @@
>  #include <linux/scatterlist.h>
>  #include <linux/spinlock.h>
>  #include <linux/sprintf.h>
> -#include <linux/shrinker.h>
>  #include <linux/types.h>
>  #include <linux/debugfs.h>
>  #include <linux/zsmalloc.h>
> @@ -270,17 +269,12 @@ struct link_free {
>  static struct kmem_cache *zspage_cachep;
>  
>  struct zs_pool {
> -	const char *name;
> -
>  	struct size_class *size_class[ZS_SIZE_CLASSES];
>  
>  	atomic_long_t pages_allocated;
>  
>  	struct zs_pool_stats stats;
>  
> -	/* Compact classes */
> -	struct shrinker *shrinker;
> -
>  	struct dentry *stat_dentry;
>  #ifdef CONFIG_COMPACTION
>  	struct work_struct free_work;
> @@ -2115,62 +2109,6 @@ void zs_pool_stats(struct zs_pool *pool, struct zs_pool_stats *stats)
>  }
>  EXPORT_SYMBOL_GPL(zs_pool_stats);
>  
> -static unsigned long zs_shrinker_scan(struct shrinker *shrinker,
> -		struct shrink_control *sc)
> -{
> -	unsigned long pages_freed;
> -	struct zs_pool *pool = shrinker->private_data;
> -
> -	/*
> -	 * Compact classes and calculate compaction delta.
> -	 * Can run concurrently with a manually triggered
> -	 * (by user) compaction.
> -	 */
> -	pages_freed = zs_compact(pool);
> -
> -	return pages_freed ? pages_freed : SHRINK_STOP;
> -}
> -
> -static unsigned long zs_shrinker_count(struct shrinker *shrinker,
> -		struct shrink_control *sc)
> -{
> -	int i;
> -	struct size_class *class;
> -	unsigned long pages_to_free = 0;
> -	struct zs_pool *pool = shrinker->private_data;
> -
> -	for (i = ZS_SIZE_CLASSES - 1; i >= 0; i--) {
> -		class = pool->size_class[i];
> -		if (class->index != i)
> -			continue;
> -
> -		pages_to_free += zs_can_compact(class);
> -	}
> -
> -	return pages_to_free;
> -}
> -
> -static void zs_unregister_shrinker(struct zs_pool *pool)
> -{
> -	shrinker_free(pool->shrinker);
> -}
> -
> -static int zs_register_shrinker(struct zs_pool *pool)
> -{
> -	pool->shrinker = shrinker_alloc(0, "mm-zspool:%s", pool->name);
> -	if (!pool->shrinker)
> -		return -ENOMEM;
> -
> -	pool->shrinker->scan_objects = zs_shrinker_scan;
> -	pool->shrinker->count_objects = zs_shrinker_count;
> -	pool->shrinker->batch = 0;
> -	pool->shrinker->private_data = pool;
> -
> -	shrinker_register(pool->shrinker);
> -
> -	return 0;
> -}
> -
>  static int calculate_zspage_chain_size(int class_size)
>  {
>  	int i, min_waste = INT_MAX;
> @@ -2216,10 +2154,6 @@ struct zs_pool *zs_create_pool(const char *name)
>  	rwlock_init(&pool->lock);
>  	atomic_set(&pool->compaction_in_progress, 0);
>  
> -	pool->name = kstrdup(name, GFP_KERNEL);
> -	if (!pool->name)
> -		goto err;
> -
>  	/*
>  	 * Iterate reversely, because, size of size_class that we want to use
>  	 * for merging should be larger or equal to current size.
> @@ -2297,14 +2231,6 @@ struct zs_pool *zs_create_pool(const char *name)
>  	/* debug only, don't abort if it fails */
>  	zs_pool_stat_create(pool, name);
>  
> -	/*
> -	 * Not critical since shrinker is only used to trigger internal
> -	 * defragmentation of the pool which is pretty optional thing.  If
> -	 * registration fails we still can use the pool normally and user can
> -	 * trigger compaction manually. Thus, ignore return code.
> -	 */
> -	zs_register_shrinker(pool);
> -
>  	return pool;
>  
>  err:
> @@ -2317,7 +2243,6 @@ void zs_destroy_pool(struct zs_pool *pool)
>  {
>  	int i;
>  
> -	zs_unregister_shrinker(pool);
>  	zs_flush_migration(pool);
>  	zs_pool_stat_destroy(pool);
>  
> @@ -2341,7 +2266,6 @@ void zs_destroy_pool(struct zs_pool *pool)
>  		kfree(class);
>  	}
>  
> -	kfree(pool->name);
>  	kfree(pool);
>  }
>  EXPORT_SYMBOL_GPL(zs_destroy_pool);
Reviewed-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
> 
> base-commit: d2e5fd43304200927d92c50ffa8bbe8420753f88
> -- 
> 2.47.0
> 
> 


