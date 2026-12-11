Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796979928;
	b=Mc31G7zYnWXFCw2EYsUFSHijtLKurz1M5ElIZDP4XUyl0JdIYRK/O8lS6QG2FLDAshuy
	 ufTsRak3Cf6doLmlgf7UVGXSonhmHiwyrTLH5dVZEc1sNuv4bo/nOXalj382jR+ghoZXI
	 6omBf6WVlBvfY1Kp38EtTjYMr34KGyzDCIFFAFYhcYwm9ANEXDMExZjakDzIWCHK2n3ZI
	 KS6s6pJA/oQQ+21Gn6iz5ThAm7D73/6vuOEsXazPM3NDQ2gfvEfW+y2lIQ3+XhmZSmOsU
	 KfN4850/TzBnyK3uRUkNVlKs0otf0OHW5VhBkXaQkqeYsdCSx8//XGbyRe1FX99oYUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796979928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DNgtnjp8B38Quun28G5wvJlkasJwsMYLgs77DU2bRHI=;
	b=sfUzEpTlm6i1XVY+MVoPzx7518oWMXdW/x1J/xxQTeECizKhJHC9vAQCXYve5bdlU++1
	 sQtmllszR5KEm+HytuPa8Epo0Joj0Zx1nNgaNdhxBLhDrCoDORbc8d39ZYpFhuxJ3B2/l
	 CH2TOpJH+DZEToo41vWg844F8Ey3gGtdp4rUuRwThS2gRP0wuVO+0sgl12dPQZGg5pJ54
	 G0RBKKtD0wcxH85ZPKTpLwhK0BE1v2D2O9GvQgsEupSGjcpSXoxcEjqEVzMVhsFoKpOfE
	 qWGzZGnruBwLCV3/mZJZUR3kaekPj2d3L1KryAm6Py8XKFdVcnHIJw56Rhj+O6SjoCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3oY02+w;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE51606A681
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE51606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3oY02+w
Received: by mail-pj2-f0.google.com with SMTP id d9443c01a7336-2f07885a616so199745ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:05:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796979927; x=1797584727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DNgtnjp8B38Quun28G5wvJlkasJwsMYLgs77DU2bRHI=;
        b=Y3oY02+wdJqbmyfJcMia3NGRsVoT4ltDOZQS4zJgjVtAxpgc3ajN7012C8w4wGGiMO
         C+uKlk4YYvNxv1HCTf4BZSkloGIMQUgPebHUl+kV7bBlwsPbtdCvVgIK5y8EyIlnwcfH
         LAkgpqoey4L/zxnc5RkAusUNNIpxmlAsrA8LGZTgNMLZTN+jJGx3hPoeIiK4w1BhiMr7
         nByQF4d953ksFxFLmTe22g8zEtoujhqcLjUEzC18tWuVPz5p+bWzla0RTbzm3cn4olox
         w10vrHcae+ccZSvkm8MVn1NZmaHjBa4916TCLiTUmaMbLcJ+mSnuo5c+awGW2DM7vRsV
         W+6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796979927; x=1797584727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DNgtnjp8B38Quun28G5wvJlkasJwsMYLgs77DU2bRHI=;
        b=V2u6ldP3Murs5GLe1rS0mvTfRyYBARnE3PwceGHzApgr2xGpu8YnZfZuIHfyubbSe3
         aHjXy9ZV8G4puQUrRSb2gNzhjVH7XpUhV4GSJ2bLog3bdcZIxno6z+0dkuJ36nI5MgYU
         MJS5bnYWCplFPe4XGy61QiVf/B6RG2z1ejldjMVEClVaH6/5+Nj/9iLsWniakCdp+JyE
         w430PnApiLhxQKcVelwReJKY398m1LAdFjc3PZRvoM+wSOphSTrbzvciDELQUL+PinWS
         SQ2Nw2kDgjgUHpgU1tXJ53ZseJEHvmSmnwUp8kALHi1+WiKzKc7zweBqUz9wYKSsIPHv
         /ttw==
X-Forwarded-Encrypted: i=1; AL+hErEDAH/7P87h54sWLSGsIXMOJOHipORN1lyYj0+bHnqU1lL92q/5vo2veY6HH2WPPPvFcvRugFnu0Dh+0Ow=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbeG7aTtdw18EGHeEk8dok633Oi1nKX7RxJvi/Wm4NS4iN5boS
	rjTKw70ArcjRlgbT94N1Ojs6bNlDyFNQGfQVEOHXg8I95TA9R1MX9t0A
X-Gm-Gg: AZFdTZedo5T9IptTY0/qvrQDCfnrgg9UEc2Y1WyuWE4htFl5v/oRYukbFJ/dYeTu/Ym
	wgOGj30RCce0w3XuVf65/LrqitOiADS4Ryh4eiyaBLRJgaVSdX4K/2dnNSzD/MSPtgLGiJSxBZ3
	fFWYe5tzdG/oGKfCX/LESXF+YJvYLQWH/SkGz0p8tjIb5RlGozfWLCruGyqd772pZih1f8NNnHU
	/S6T0uPqaFIH5xzCHjoV58snF2R6/r06ZkfaX3fajU8w8CPBLfoKzn9qRgGlb9OLtDg1sx7PH6l
	EvqXn9Krfz2frHXK/gL64EE7c32yBT81BAX8eVBBzgMZt1qhGCzGKUp0/wVL0Wu924c4d01lf1J
	UcFwKgxTUsEXST8TxRghjccfvzQSXN+8sdaUtwqpV1ie0hEOAkHyhL7nQjrRM1h41wCuPvtWClN
	OHl7xC/eCQRiaVE4pj6Nd2k1mJyOPIjp99oVYxAfn2kV/MPuRsIyOURIKx8/o0A/O6XKAL43DJa
	qZCFgcs1u2LW66IwcXumXg+xHzEGXM8yn8t2otwXFwO4U2HErHnry1n7yorB1gB6PGxGq9sLref
	n4T7X0+dZUCmAx7Oql2PFOovbZPBYtIPeGNx//W2ceP2Y06QBeoncDIjXzF3zJyU2fI=
X-Received: by 2002:a17:90a:74f:b0:3b8:b72a:f171 with SMTP id 98e67ed59e1d1-3b8c2f673ddmr405698a91.16.1796979926787;
        Fri, 11 Dec 2026 01:05:26 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf508c5dsm2600469a91.15.2026.12.11.01.05.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:05:26 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
X-Google-Original-From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
To: sashiko-bot@kernel.org,
	sashiko-reviews@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
	Ying Huang <ying.huang@intel.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: Re: [RESEND RFC PATCH v5 2/4] zram: support compression at the granularity of multi-pages
Date: Fri, 11 Dec 2026 17:05:13 +0800
Message-ID: <20261211090515.771622-1-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261205023024.3718932-3-zhaonanzhe@xiaomi.com>
References: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com> <20261205023024.3718932-3-zhaonanzhe@xiaomi.com>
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

Replying to the Sashiko review of this patch, which did not reach the
list.  The quoted text below is from that review.

> Can zram_bio_discard() free slots without holding their lock or destroy
> live slots preceding the discard range?
> 
> In the prologue, if index is unaligned and the window upgrades from
> single-page to multi-page before slot_lock(zram, head), head remains equal
> to index while page_size becomes ZCOMP_MULTI_PAGES_SIZE, computing a wrong
> offset and advancing index across the next window.  In the main while loop,
> head is computed locklessly and never revalidated after slot_lock(zram,
> head):
> 
> CPU0 (discard at index=2)         CPU1
> head = zram_slot_head_index(2)
>   /* multi-page -> head = 0 */
>                                   slot_free(0)
>                                   zram_write_page(2, PAGE_SIZE)
> slot_lock(0)
> page_size = PAGE_SIZE
> slot_free(2)                      zram_read_page(2)  <-- unlocked free
> index = 0 + 1  /* moves back */
> 
> If the window instead upgrades from single-page to multi-page before
> slot_lock(2), slot_free(2) frees table[0].handle without holding
> slot_lock(0) and destroys live slots 0..1 before the discard start.

In the next version, I will change the locking scheme so that all slot
operations unconditionally serialize on the naturally aligned head index:
index & ~(ZCOMP_MULTI_PAGES_NR - 1).

But I want to clarify the scenario described above cannot occur under the
swap subsystem.

First, a swap discard is only scheduled when a cluster becomes completely
empty, and setting CLUSTER_FLAG_DISCARD happens atomically under ci->lock:

mm/swapfile.c:
free_cluster(si, ci) {
    VM_BUG_ON(ci->count != 0);
    ...
    swap_cluster_schedule_discard(si, ci);
}

While discard is scheduled or running, any allocation in this cluster
must also acquire ci->lock and is strictly rejected:

static inline bool cluster_is_usable(struct swap_cluster_info *ci, int order)
{
    if (unlikely(ci->flags > CLUSTER_FLAG_USABLE))
        return false;
    ...
}

Under ci->lock, if allocation runs first, ci->count > 0 prevents
free_cluster() from being called (moving the cluster to nonfull instead).
If free_cluster() runs first, the cluster is marked DISCARD and cannot be
allocated.  Therefore, a zram write (which requires an allocated slot)
and a discard on the same cluster can never run concurrently.

Moreover, swap discards are issued by discard_swap_cluster() in
SWAPFILE_CLUSTER units.  The start offset is always aligned to
SWAPFILE_CLUSTER, which is a multiple of ZCOMP_MULTI_PAGES_NR.  A
swap-driven discard never starts at an unaligned tail slot like index=2.

I understand this race sequence was constructed by treating zram as an
arbitrary raw block device.  However, the call stacks provided were
incomplete, and the prerequisites were omitted.  Please provide complete
concurrent call stacks in future reviews, as kernel developers always do.

Furthermore, zram is almost exclusively used as a swap backend.  In the
next revision, we will also explicitly guard multi-page writes with
REQ_SWAP.  Please consider the swap subsystem framework comprehensively
when providing review comments, rather than analyzing zram in isolation as
a generic block device or a filesystem mount target, which is rarely done
in real-world scenarios.

Thanks,
Nanzhe
