Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797906769;
	b=3fBeSWCiD12cmdvPGF/wcZF0zoqrYyGTIal8KZ9BzP7euzw9Kk6MPJ5p3shz5inWT95a
	 ptGS/PkVd0TOoCcZgHvOZqckpMu04zzbcpbrB3GaLQFgQkCJPiFIx19M6LSKHfpB5bf9R
	 f4I7tdZM6lAc3lAhLrSAsVhwTe3XfuwxcTAs8rTOcAUrRyoCd9X8NCtkFTTWzavoCuGAy
	 Un0ZOCb8vUeoDQCdt1lz6g4H74lH632xkyJwyU69orwROexhhANgPpL9n+MVVYKd4LMnR
	 Xxwu7BHbTPEpTlTKF1Ccub/m9tDWBxFKLJJ7craljA2cfySXxVQlgmKqFNqOGju2QUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797906769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LB/I02+pFM5Lfs8XzhRD+FOQW0IGnvDIhFZ6Y+OdDdI=;
	b=3aOe9+98v2psRP2UxXMFsG4iUkPSLs2i7Wu77G4YUX2GgLAd0F3qIVGZPswWuDTkKDtK
	 lstXIdf5GJxyH+YvKEr0tBuTBgY6W6Ivf084aFsYPdNwnfPab/bQVSsEGtLj7ehM6rwOY
	 dwg2GZYzl7A7hBeHhPCdmRNT9M/kBKQJPywskzzCyggZdSHFGCagvVv5wNCNjoB3DiMnx
	 WcAphmhmA38yYKppRX9jQMBIiOgmFWYFyClCdwrv4azwbJ3yYzpSmP/oOOt9tlYznvdwX
	 Xnz76u9DZAGMPWefTRCImwgstZmdL6wMkE0kDMOcG4/Huw5RLI6au/VIh0B6Ky2Kfzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VGo+lT/0";
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49073606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49073606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGo+lT/0
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b324c772so138596a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:32:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797906769; x=1798511569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LB/I02+pFM5Lfs8XzhRD+FOQW0IGnvDIhFZ6Y+OdDdI=;
        b=VGo+lT/0W3s5UJb8sZKWVZHJtH6pq1XL7owjHV8nkUyQgfep7OsRNht9H8feQAImAN
         Z5Ij85pHG783+xyxngxphNczhrCMkLj8hesQhOO1nijyVWyyokudt7nTIu5lYQexOCR9
         5SP3HSEOLBwyZWH9QMZIGq1b2iCl1/XhuIJWgh5w0F0ZegWhnMQtaPy8rIEN6oPRf4we
         zP4r4+y60pgtC8QPoO0ZD3vDkgk4CDfnZSL6LyVeAQHDMrYm44WjxsCTlcUw1x4fS6mD
         a/+1qXY1QNik3rAixeia/UHdOpdykNxcq7W3dg+wy92+/HMJdAAI5RcPcaTi8exPXTOq
         xc+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797906769; x=1798511569;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LB/I02+pFM5Lfs8XzhRD+FOQW0IGnvDIhFZ6Y+OdDdI=;
        b=Xa4N53zkDN5esCsVIAUZCEVS9i5jEiEJ1XBbZ895nM+ai2/pnqHQq9z/jTivLf0+DQ
         3lBQjB1XN7aNOlzkQ52LUoxOWaVrKZlW/3vGRqaLxd5tywAL+gyGtQ2z5X8OKTBZIYLE
         915OLChwm2Q5JoJlaXuaouBwNbR0OCcWjs7A2ett2c8cuwBV8qqImcBf0DuUlQzw7LG5
         dyfe96x3gwdx6j9E0uZnKje0fCSuMUcZV+W7bdXED1JToAuXyP2ts4NOxRabFjEgzOP7
         cudFAgkohiTdRVgzF3UfBEHbrj3Ih5s4ZHKi4+NRdpr5jUNmFzggrMeW2KdbpixMt2WR
         JZZQ==
X-Forwarded-Encrypted: i=1; AL+hErF6JS1xelBx7+bewzpI5kM1XusFAJpOL5Zz8pIzKnzt4t5Gr3T2bklgQJiDXLtMMgFz135I3Z8EMJpzu3g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIjh0+rlKUKe0iLufP7oXyhwFbseBn6hPJ/oWU7dfyiu6d8wrN
	t87TtUKesSTQxIzGWpBeH/bJeZvNUHGc8ahyIpTWWI027c7Ci4lm7KUJ
X-Gm-Gg: AZFdTZfp/sG6wDUNK4xA3Sifrcj7L6sL6dgjuwFtNCUaBxmuHEUFOy/Uzr4dYTACgNu
	HxluapG3qa9oCQDaXywE4kzYTtNjvnaYY1b1wqqSZdawW+rGfkUzTE5a2/bfx2celc9jWZI+pm5
	c6ZQP2KMfvlUcFJ0RxMhts65lnG+gkCTWaMbh1M6tfCEAhs7RRKqwLLnACyURQEyOo7mGVNhz3R
	RJ7BHThi2u8Mqh34nxsuMIb5jkEDUbzD86A8R2B/j6Ya0bAa5NxrinY/Px6ceYePm9bBezhWt0J
	8iC82nUkxd77ryMXFiN0I5OMrqlPnmcETNJPzdZldiEplcr0A9m9Y44U5Z+pB1lD1oqNkBSZ9Sl
	bim6COgMJMLOAsPWof7w8+au+j07nMxY3lptJB6/dKwd9H827u5Kj9Lv8LE+vlQOPbHphOHM8tx
	yGNeqnQvzEAV9w7MyscLIFnYZSEJu8coRU0X3EfU9Ei7SdH5ZkMCcSB/gsikF45OxhH4iUXIrT2
	OXLoJ4Rd95BD8zK72LjtI7Pn5MrIXH4erljOugZqYYpEzRZ9jyenr1k5iUuwfDS7gq9k92Kj4tu
	EoZvINuCrbvrRRVL5V8YdjCwakmsc8YxU89G8kyuTCInIy0dJMtelIHlWtP7S5F7N+wJ9JKDd5O
	Rzcw62SY=
X-Received: by 2002:a17:90b:510c:b0:3ae:6fda:78b1 with SMTP id 98e67ed59e1d1-3bbbb7d2593mr650322a91.43.1797906768428;
        Mon, 21 Dec 2026 18:32:48 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939a3casm9480473a91.0.2026.12.21.18.32.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:32:47 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Minchan Kim <minchan@kernel.org>,
	Hongfeng Chen <hongfengchen@xiaomi.com>,
	Hongfeng Chen <chenhongfeng0212@gmail.com>,
	Barry Song <baohua@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
Date: Tue, 22 Dec 2026 10:32:12 +0800
Message-ID: <20261222023229.57936-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com>
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org> <ayIjmOQFqxfKdU8x@google.com> <20261217114002.82045-1-lianux.mm@gmail.com> <20261219080037.83640-1-lianux.mm@gmail.com> <20261219103917.15356-1-lianux.mm@gmail.com> <CAO9r8zM8N2mNL3kZnATcUSKhGbbOhFn2SAs=2tA5i+p4TKd8Cg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

Hi Yosry,

On Mon, Dec 21, 2026 at 12:35:21PM -0800, Yosry Ahmed wrote:
> I don't understand what Gaps allowed means? I thought it meant
> batching class->lock acquisitions from non-consecutive slots (i.e. via
> sorting), but the previous email has different figures for the sorting
> for whether gaps are allowed or not.

Sorry for the confusion. I was referring to gaps in swap offsets
when forming a batch.

IMHO, it helps to separate how we form a batch from how we group
objects by size class within that batch. Please correct me if I'm
missing something here.

For example, suppose we free the following slots from the same
zram device within one swapcache_free_entries() call:

    Swap offset       100   101   108   109
    Size class          A     B     B     A

If we require consecutive swap offsets, we get two batches,
[A B] and [B A]. Sorting within each batch still leaves us
with four class lock acquisitions in total.

If we allow gaps in swap offsets, we can collect all four
objects into a single batch, [A B B A].

    Merge adjacent objects     [A] [B B] [A]    3 acquisitions
    Sort by size class         [A A] [B B]      2 acquisitions

So even without sorting, allowing gaps can give us additional
opportunities to batch class lock acquisitions.

In our production trace, only 0.60% of objects were in full
32-object batches when requiring consecutive swap offsets,
compared with 26.26% when allowing gaps.

> What is the tradeoff? How much time do we save from avoiding the lock
> acquisition? I guess it's more nuanced because contention reduction
> has effects across different threads while the sorting is just local.

Agreed. The 84 ns figure is the estimated sorting cost per
additional lock acquisition avoided, based on the userspace
replay. I haven't isolated the time saved per acquisition yet.

For the 2.34 million objects in our higher concurrency production
trace, allowing gaps gave us the following estimates:

                              Adjacent merging    Sorting
Fewer lock acquisitions
compared with freeing singly            20.8%       47.5%
Grouping CPU time per object          2.27 ns    24.62 ns

Sorting would avoid another 623,722 lock acquisitions compared
with adjacent merging, at an additional CPU cost of about
22.46 ns per object in the userspace replay.

Over the weekend I also implemented a local zram prototype
using ideas from both your series and Hongfeng's, and tested
it on bare metal with four zram devices and 32 workers.

I replayed the swap-in and swap-out rates observed in our
production sandbox workload using memfd and MADV_PAGEOUT.
Each run lasted 60 seconds, with about 18 GiB swapped out and
7.3 GiB read back.

                         System CPU   Pageout P99   Refault P99
Original                   102.74 s       7.12 ms       2.43 ms
Collect and free singly    106.31 s       7.62 ms       2.42 ms
Merge adjacent classes     101.55 s       6.99 ms       2.40 ms
Sort by class              105.61 s       7.51 ms       2.45 ms

System CPU is summed across workers. The latency figures are
per 1 MiB operation. This was one run per configuration. The
replay approximates the production traffic rates, but doesn't
reproduce the exact sequence of size classes or reclaim decisions.

I also ran separate burst tests with 2 GiB of mixed pages.
Here are the median changes over four runs when adding sorting
on top of adjacent merging:

                         Refault       Discard
Throughput                -0.53%        -0.22%
System CPU                +0.37%        +0.19%
P99 latency               +0.77%        +7.55%

> We were looking for numbers from production workloads. If
> sorting+batching is a net positive for most workloads, then we
> probably want it?

So far I haven't seen a net benefit from sorting in these tests,
despite the reduction in lock acquisitions. In separate tracing
runs I didn't observe class->lock slowpath hits in the batched
free path either.

That said, our production sandbox workload can put a lot of
concurrent pressure on zram, and I don't think we've exercised
that level of contention sufficiently yet.

I'll repeat these measurements at higher concurrency, comparing
individual frees, adjacent merging and sorting, and measure
class lock contention alongside throughput, CPU time and tail
latency.

I'm particularly interested in whether the tradeoff changes
once the class locks become heavily contended, given the
potential benefit to other threads that you mentioned.

> The plan is basically to merge both (and separating the zswap-only
> changes). I would coordinate with Hongfeng to make sure the work is
> not redundant.

That sounds great!

I've looked at Hongfeng's series. My understanding is that it
passes a contiguous range of freed swap slots to zram, while
your patch groups handles by size class within a batch already
passed to zsmalloc.

I was wondering whether there is also an opportunity to batch
frees across non-consecutive ranges from the same pool when
the caller already has those entries available. Does that
make sense to you?

I'll coordinate with Hongfeng to avoid duplicating work and
share the results of the higher concurrency tests.

I also have a few other ideas for reducing lock contention
that I'd be happy to share in an RFC once I have more
measurements.

Thanks again for the suggestions and discussion!

Thanks,
Lian
