Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797476418;
	b=qdhHnbLg6Ku/jAiJFb6Ih8IGtSDajtjNrXlumdV1YI2SbthdoSaY+G15Hc4sS1/0NVwF
	 5XKNQwYUS3eRESsXux6h5ArEp2ZlG5MgptIxHOnanJKAkJHyd58dtr3J6kZz1kJQjvbrd
	 gY328c9mTBE4QFEA47LOCnfJTkX6098lIu4svORALSZHMqHJOl4bfVPCTUaXB5k9sTLF4
	 3K1vXTnrF0Konh6V8+ijHBPhkK8DAZRGcCQ6G49qFDr0F/Lfw7d324Bto6eZdKlP/bjVX
	 EtsrpnSwlQek7KWJdTpUi0fmws3He3H+evONbgtivflRMXvIGQUXIKeGmLN7Gd0pCXg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
	b=gRIKzZXiWi3GZ+n15GuxhUNekQIhAP1npZRzj8nAW36+2WhUXlU8hg481myPjcpfT0J2
	 ls9nL9/8TZHez/28yfzNVEDXWsiz05lMedwZPnVnDsbSMIpTxHHpViGWfaJ7CyfTztz96
	 JzbpjGOUYaOCiniom070yjOlsCEIiuVoMg/hlgK9pFzHTh1jPvX2QNXqj62LBAcW8ubHP
	 UL8jMnKWyZ1Evx+r8+00sbXC9U2405Pm9ANWsHxcV5jKYTQujYeReBdIbY7OxSPEHxUgb
	 3cEed3Hw4nEtj0HfctREK2steJh0hMuI1XpdvIVmX6aZR7R5AlrLWjV4wM2EBn3gBug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1+2D9xD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F36D606A321
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:00:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F36D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1+2D9xD
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so2703055e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:00:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797476416; cv=none;
        d=google.com; s=arc-20260327;
        b=T3IFrICaC3F8akL7vCV4A63/QDT0Vcow1BbP0h0QaAEYbRfrrjAQJSUzJfCnP6ZFpC
         6kpEeucPiOQ65v4+8Byd9ckdmZ4J3UMZC5M99Nbdx/3zvdyE0iTTdWAic4798jdgq/uO
         A6Tb33eugSBmdkt3P5k9TNP/JGW6vnKGVccfqXaEEgThY+tXEExCfBVFNQr11nwTsv9G
         vQLPj2xNnvmZP/0OA1aOqbB/c5NGyOpDEBBVmdLOeIfc4Vu4rdWq5vl1QiJK/d2NoVoQ
         PdnpR2pOTyOCehCZPdIWpPQo7VFBY6p+afi52NN6DAifJ6ELBrgllOu63TN93iQ/QnfV
         HTeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
        fh=NTb36sTsjbxTiY2pZAbdo7/964JzC+t78eZ7G2FDe4g=;
        b=K7pwRNKQu8x3HrJG6cdnNMvbqRah9/A8xWA+fryZsL71VMMN3wJYfnjEm7CbRzR88m
         oQQGHWuVb9YVSHYpshxkxYO+aDtV6m5yHk5a3N36JCt6jVEwO2g6SwcwroBPGNunMWE2
         cuzqmnNTaBpY/Bfna26FmxChxsUHlG2XcrtXuQ1zkE6QvZN6SM1s5yk0KwVlYDq+L5S2
         OA3+cVEHK5gkWVRMTSXQlWfYaQULZpfSJokaCcmUpkAC7MW1mKHGkuZST8e7WRt0Z3v3
         0q6eKF/xsLDj26n023FSXkk5f3Zkq0pvkGIurcWCkMIYgfhqzMy+BkYcRYXKljeBEg5Q
         VyVQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476416; x=1798081216; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
        b=g1+2D9xD330ObFR6S9WHa8ouJ1Q5SmKm5fTHYBRDXzuJCqmF0I9EdnoPvt55PDfQfy
         iM/IvsYRZ0a/a4NjZH6snsCD+fJ9Afc3Mm/7xCUux9IfusfEN3yRRsZ6hvRnHkkFqk5q
         mIjSu9ua3ynk2dyoE1nITsYgPjIbWuaal3YygD4KvtNg2vvxBU/tw1CcuT7rqM1NAAUU
         ljT8V3QwTZ/rlEW+qKa8aXx2SkLL0db4N+1xFOIuef1G4hs+S+Zz0vdX42HtQwxjp3sl
         3U4VpU6vx28bbXNw6bdqtbl98pxpYc+QZ3SRvqheJdaRZ3ku+Yg3svqhdExGs9bjxNlq
         O78A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476416; x=1798081216;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTU9svmsfQNFJN3/rx4x4oleGlhKqP+LJGIDqJ0i7rU=;
        b=sH5zXCVVStdj9Sl2ISuuZEb5nDPSEpCBh575Wx/XKuBBbynxUKJVzc21hcv8f46GHq
         BYxWLxOXZIU5+wxeEulcJGVajX1MV+/XBRwCG4EwtRz5VZvz7UOYx4Ip/z4HOyV5O9V/
         pKc5qiD5YjNIkrHMZMqxIDWRMbvrmzMSHKi6uqgcayNq+F3oIhUEA8l1nw6I1zPkemuA
         17FG7FKMwHir0+dENzk54VjYbtQIRdV+b/j4LXqr5dpkvazFTkcxm0bQ+LGwkXSfZsTN
         m09cEJN8psPINWYlIYUlzHal7iACQjyBg9hC9gBdkvYJ6msRdL+tRuoCac9AIQMoTQKY
         zefg==
X-Forwarded-Encrypted: i=1; AL+hErHAzUj4Py7rTxq+v9KWcyJZ7itT5YVhtv/HB2BiFm8yz1lFWqqskXt6kxq3TuXPST980pZs3yIJY1zdUsk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2a2oYFqfsz1ncOueIpDn7/ueNITiiVw+zaUrUYlqFqSV07Idv
	EvJMvGD7cK+cDenw1Y8sSM7LJ9A3XocsDPe0+8D2HwRWlIZ8EqwwBNGvCF2Lam9EwZfpou353TX
	3g3ZjHRsxz6XO9HbY3Di4Is5cXWx4P08=
X-Gm-Gg: AZFdTZdMH0W3C3JTy5KT51vW6lzW2TipB3PB91X8d2Spn0BQhiJCRM5xF+hcyYZ27sj
	4pXN81qrxKxUDFjUukFVvkNnBpUufY76Dw1nemVBSGiGlQWxJHkN4UDo5GcX7EaFjMzLQrfaPGI
	CzbKmqWWcGs6st0wEfVcstXsmRALUcNEvveQ2bz5bXQkrFMghjYMo0jfV+OPrvI4TpKm4PDPTLU
	FIt6pzFa/+X3XLi6JIrvLJk9+I9VxTjkeabMFFkbSpPuOPK2ZIfaEK67vzLdsEM7NMFLygWIZ1u
	kaCs7xWm+LKa9yf/Qy960U0LsudmZ0+2Hf2xPC+rBg0awXKVelSzn2myY9CkYhkHmo7G+0rmtMs
	U47pTT1MDqu0kc9mpGMC7pDC+fr/jx+92aFUpZ9z24CUGlx5R/GeLsIAje5AI1qEIgpoTvJ8X63
	gO4SAHY7Ydv9jO//yts2F9ubkqjirev1ROwARRM5mJHakVDG5T2AeAUKCcQYRnnLCxloiRrty6D
	AE4L0uxfPOONyQAhcwo5i9c
X-Received: by 2002:a05:600c:6209:b0:4bb:6a2d:b438 with SMTP id
 5b1f17b1804b1-4bd9dee265fmr8559355e9.0.1797476416366; Wed, 16 Dec 2026
 19:00:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 10:00:05 +0700
X-Gm-Features: Aa3M54rnWhrsqh01bT7bmTDDSskSUr2hVWvBySL0oizbUfo_two2j1Z7SZwq1o8
Message-ID: <CAKEwX=NFxOfv8Z73h6YKNg-RRjAr9OejDO1r2g6J87FUUnoCBg@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 3:42=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
>
>
> v7: Batched zswap_store() framework with compression batching
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> This series is a spin-off of "v14: zswap compression batching with optimi=
zed
> iaa_crypto driver" [1], and focuses on the generic crypto_acomp and zswap
> compression batching enablers. Resuming work on this series following a g=
ap
> since v14 (January 2026). Please note that my email address and affiliati=
on have
> changed from kanchana.p.sridhar@intel.com to kanchanapsridhar2026@gmail.c=
om. I
> have retained the original Intel sign-offs on prior patches for historica=
l
> attribution while signing off v7 of this series with my current address.
>
> Prior versions of this series unambiguously demonstrated the latency gain=
s with
> the new batched zswap_store(), that includes both, store batching and com=
press
> batching, through accurate zswap_store() bpftrace measurements and co-rel=
ating
> this with the higher usemem30 workload level metrics such as Sys time and
> Throughput. The bpftrace data also established clearly that store batchin=
g alone
> was not sufficient for the latency gains: compress batching improves late=
ncy due
> to various optimizations such as reduced locking, compact set up of SG li=
sts for
> crypto_acomp_compress() batching API, consolidated/localized error handli=
ng with
> minimal state unwinding, caching of folio's writeback enabled status obta=
ined
> once, upon the first compression error on a large folio, for reuse in sub=
sequent
> batches of the same folio.
>
> The main focus of v7 was to address Sashiko's and Yosry's comments, and s=
tress
> testing to quantify the performance improvements in workload level metric=
s and
> zswap_store() bpftrace latency incrementally, using usemem30 with the Sil=
esia
> dataset [2].
>
> This was done using an Intel Sapphire Rapids bare-metal instance with 48
> physical cores and by running "usemem30", i.e., 30 concurrent usemem proc=
esses,
> each of which allocates 10G for 10 iterations at scale under stringent 2x=
 memory
> over-commit constraints applied via cgroup memory.high.
>
> The environment was set up to minimize performance jitter so we can under=
stand
> the system-level/workload-level advantages of zswap compression batching =
when
> running workloads at scale.
>
> To summarize the main contribution of this patch series: Batching is intr=
oduced
> in zswap_store() of large folios: we carve out a large folio into batches=
 of
> ZSWAP_MAX_BATCH_SIZE (4 pages) for software compressors, and store each
> batch. Moving the fundamental operations that need to be happen to store =
a page
> to now work at the granularity of a batch offers opportunities to optimiz=
e them
> from these perspectives:
>
> 1) Allocate all zswap entries for a batch upfront; do objcg and pool refe=
rence
>    count increments and objcg zswap charging in bulk, for a batch. Compre=
ss 4
>    pages at a time, store 4 pages at a time in the compressed pool.
>
> 2) Hence, we keep the working set for each of these core store functional=
ities
>    to be focused on a batch, thereby minimizing cache evictions and benef=
iting
>    from cache locality.
>
> 3) Along the lines of (1), we obtain the comp_ctx mutex lock once per bat=
ch,
>    compress the batch, store all pages in that batch, and release the loc=
k
>    once.
>
> 4) Any zswap store functionality that works on a batch can potentially be
>    optimized via bulk-processing/parallelized as a next step, to further =
improve
>    performance.
>
> Performance validation methodology:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> Validation was done with ZSTD as the zswap compressor, with mm-unstable a=
s of
> 12-12-2026 (Baseline: commit 596355856fa1) and with this patch series.
>
> These settings were used to minimize variation:
>
>  - All cores were fixed to run at 2.4GHz with "performance" scaling gover=
nor.
>  - Turbo boost was disabled.
>  - CPU power-saving C-states restricted with:
>
>      GRUB_CMDLINE_LINUX_DEFAULT=3D"intel_idle.max_cstate=3D1 processor.ma=
x_cstate=3D1"
>
>  After booting into each kernel:
>
>   1) Enable PMD mTHP (only).
>
>   2) Constrain the cgroup's memory.high.
>
>   3) Run 2 warm-up iterations of usemem30. Don't use this data for benchm=
arking
>      since sys time typically skews higher for initial runs.
>
>   4) Next, run 10 benchmarking iterations of usemem30:
>      - Log these high-level metrics: Sys time and individual usemem throu=
ghput.
>
>   5) Benchmark summary data includes Sys time and Throughput components f=
rom the
>      10 iterations of usemem30:
>
>      - Total Samples
>      - Mean Value
>      - Std Deviation
>      - CoV (Variance): Coefficient of variation (relative standard
>        deviation) measures spread relative to the mean rather than
>        statistical variance.
>
>   6) zswap_store() bpftrace latency runs were done separately, so as to n=
ot
>      allow bpftrace overhead to skew workload level metrics
>      (Sys time/Throughput).
>
>      a) bpftrace script aggegrates nsec spent in zswap_store() calls.
>      b) bpftrace script uses lhist windows: Much better accuracy than log=
2 hist:
>
>         PMD folios lhist:
>         /* 10000 us - 25000 us in 15 us steps (1000 buckets) */
>         @zswap_higher_order_folio_store_ns =3D lhist($lat, 10000000, 2500=
0000, 15000);
>
>         Order-0 folios lhist:
>         /* 0 - 500 us in 500 ns steps (1000 buckets) */
>         @zswap_order0_folio_store_ns      =3D lhist($lat, 0, 500000, 500)=
;
>
>  All experiments were run without the zswap shrinker enabled, and with de=
fault
>  vm.swappiness of 60. An LLM was used to help generate the benchmarking a=
nd data
>  processing scripts.
>
>  Validation platform:
>  --------------------
>  Intel Xeon Sapphire Rapids bare-metal instance with:
>  - 48 physical cores
>  - 190G RAM
>  - 200G SWAP disk partition
>
> Performance validation with ZSTD on Intel Sapphire Rapids:
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  100% memory over-commit, 2048kB mTHP enabled.
>  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  Workload: 30 concurrent usemem processes, each allocates 6G, and copies =
the
>  Silesia dataset into the allocated memory:
>
>  The original usemem creates synthetic data, which compresses to one size
>  uniformly, which is not representative of real world workloads. To study=
 how
>  zswap compress batching works in realistic scenarios, benchmarking was d=
one
>  with a locally modified version of usemem that does the following if a
>  --read-silesia option is set: it reads the combined Silesia compression
>  dataset [2], which is ~202.12 MiB. After each of the 30 usemem processes
>  allocates 6G, it fills the allocated bytes with copies of the Silesia da=
taset.
>  Hence, we get realistic data being compressed/swapped out and swapped in=
.
>  This helps to quantify the realistic performance benefit of zswap compre=
ss
>  batching at scale.


Or, can we try something else that's not usemem.

Usemem's access pattern is also highly synthetic and simplistic, not
just its data. It can show worst-case overhead - I use it a fair bit
in my vswap testing - but for optimization I think it's not very
relevant... Sure it improves per-zswap-store operation by 1%. How much
does that matter?

Hmmm maybe some sysbench, kernel build, or sth a bit more realistic?

(I thought I saw kernel build, but I can't seem to find it in this version)=
.
