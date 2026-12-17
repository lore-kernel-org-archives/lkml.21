Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482354;
	b=VG/FvrOlSpilHnuy3NuF+ZX3h9EmNCo4XK+UPELZHv54ihBJQMqpEojy2PoTesYR6OzM
	 RUb2LemwBjLpKGiVQFL69G36p4Hd830U7vr5yt+QhSQb5MMO78J7eHBb/fsJzTlKmmjFs
	 hrZS92MnBHupcgIatX5SF55nyMM8g+QM7EVMyNdrjNPoARtVGjO+/D/sLpKhzo3wyCUCS
	 cxDHbEkSv9orYUqaPBI7UvIo3R8uVpa3+ijhdafEB/Cge4GcSZts7m15WoK+WnKuZ5Nml
	 KlYc0sAQY4eOveIovTknsxLFsPZDY6vF9CfUJ38JHe8FxaTmC0ZZKu9OCkUBw/V4Edw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JkJItnVOzLWa34+Is9041t77gBHz6ogH11RaP7rP070=;
	b=ymT9ynsDYllH/P0axrLu8sEnxXLBCXg6Wgm+X/jVCoZnVcLZlq7pSBbYw/ZiIzQr0b0W
	 zfdqxKvCahHxGeabkImr62uDs4gj6jSNhC5YNwCRTN8IFzPMKLMOgC4IZqltFbsVVUBs5
	 6mi+WmhIMSZxnhq0JWeLbLxdMXK2pG4TsgrhJgUfqUgWbTZl4TCJoNKueJR6Bk53iv/6i
	 eomSmu++MYrJ+LzSRYuzgj20vzRAZt5d/I9Tb0V4NqHNZ/FBQT10ifAxZ2UKEeguY2FjT
	 iWr9c5t1iNy37LaZTw0WVks9H08jHA8RFcPI6gugy66Y4LROClBl5dLdMKtSR3kPTeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VR6LqTs0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2C9606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2C9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VR6LqTs0
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c344258d79so792177e87.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:39:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797482352; cv=none;
        d=google.com; s=arc-20260327;
        b=D+DeLVDFcXl5KQ5vKNQk2wFw+Xz70r3/tQqn3Hu+gXqIYLk1K1Ut7UM75eczwh5R8P
         H7ZGpMJmHPcBbqIV4//ZE5pHhtoBDpR+BdHJhEkPUw7nhUKyMNDP91HxQUX0cwmx90nL
         V5N3R8YTEtjgTfsU5RkaZKofZmUIfZnZ7HMiDY7KTTPP/q9QJga9rXb3GQhKYCGq6bq6
         xaX4Hvx0tXAgOMHlVXIM8SaTlVoQcMhlCbExxRM6iasLqNHc3g1O1h1RM3L9xuvol8XU
         aoUJWB67cSiAzI21hcEQs6auQ52GGWeTexbKc3Tlf7ugk9yRZu2MqFd7XbpyjeBmXWKo
         c4Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JkJItnVOzLWa34+Is9041t77gBHz6ogH11RaP7rP070=;
        fh=bucsdQGS4jW2cpb71q/2WIhhTyT9VMmeh1aDkP8tzMk=;
        b=OUtCleChF+t0hx8KJa/sqNzg2gqWJvU433s7/jrqXdbdqAjNDBV56y7EtRQhiWEhOg
         xElIVb4+eb2HfWJ1Rgid1mV3NqkCqoKEL22Yq9k0SMT3P9F0JXtnoY5nvzCraXGRbZnt
         sk1eD5eCAnvXIrSEYk2x9NV29qVRzgRqD0fr7zNrkZNB5I7beEtxyImAGWATI/qUQbTl
         kNyZNnNtw1pmqkwSWNIPAkeZNaNo2H/nwOL+57CLgrSVcQZq7k49h4tU4/ciJkHY99XA
         IMrkvzEikMMhiudgHovFtdcij0ZJEHh2McqggSgtGW4PejuC+zNuGdDccdn3GdCg0XAh
         At+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797482352; x=1798087152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JkJItnVOzLWa34+Is9041t77gBHz6ogH11RaP7rP070=;
        b=VR6LqTs0Lb8EJaxj9jjmqKOMvMRPlKfkCFZzXn6x8y6TzO3+p5iPlwCkMAAWl0aYLD
         hyTBf6C8wd8o7GoUk3UoOSaWXXUF5JN+pUvybIpx0qTFTsqKanXmyDwe6XIrVaB6cwf4
         VFzgQtOV4aHUhtZgx43NS9W1kkQaCdMrttAN6ajwr+G9vfPvivLH6os1l6D2x8lbfO4H
         T3FF3/5Tkd7dUxw6wwbs7FCw3FTJvtZ/x6hhjf9NbR8fO7xFITDzM1pOs7EQUyEB8nXu
         hdUKtelNDXZGuzizlqGOIkzMrddNXTvXUd3yn4UmtAx98EWlFOAwA1/e/z9XNVqwNl77
         kNPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482352; x=1798087152;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkJItnVOzLWa34+Is9041t77gBHz6ogH11RaP7rP070=;
        b=NVoj+KuP7Z1bwgYttFgPG4tpPdMWZkxe3nzXD9VrrVteY+734hZ90wVVRzROlIekvY
         e54zE1p7duvMBZ2isrIOqqvbOjfPoaiM9UWCPktnlrwz7mhH/gy/Ki6TDSMsswlp37pe
         1WhVksF4hNGhjJjqZECvcuVRC1Jn+UjGDfBrxmvuSjBX0RJojwAksS176pRaJ9scMiFK
         RV8hXo8vaqClif0zys9VlcjRq6x5BmhQjsVAbBdUgjzPDp/MOE+q8ru97iMS4hL1CnJn
         0fhbb/5AmrODIGU7hjaISAPP5mw9rVzsFCbrKFt/mzw8hIXDtCGnxHg/+dZWh0zwQz2a
         TJHg==
X-Forwarded-Encrypted: i=1; AL+hErGAedKdXhxuXW3evZxU93SMFWuPtLIPrmelj/0hNrBdOnfJwsTQoN4oCEESs2eMMc8tsEqnSkGVBmNbLYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2lD2m/Bys33Bu/3MAn5ro7wHd+xkAkwlwMNe6KjlLSSntYuo6
	xE/T4NDcPu15N+dsbisxvmO1V3eJHNPJCnLZWj14w0IAcAz+90COeeGALmOBlyfRm/yTYn3fbZQ
	fZ4UO3yn2EOZ2NRut99YCoE0GzEqaAIc=
X-Gm-Gg: AZFdTZedDkdj//Gt9LwdLd263qwmbmtBzvAyviawOb/gNjrPezbUmi1GiZCe0w2bqs7
	qkM2FAdYwTNBETeVXlwsw8TN5EwyOzHmP9qyaQgCedc62NWlWt6EXGh2VHqKlbKGnA6fliYAhDp
	QbtlT6zBkfBVIWoD6F+iTX5gvBK7pknWT847itkbP9F2M53bKsHV/5JT2KRC3l17n3J8NMNUVzU
	AKzj4D4Xw+i38iJY3si7vI7v6Q95wkZCyFWfZEicqmz3Ek6rySdT0foOY2Wwk0SvKg/ycuNsdNf
	1DTeujUEhaLAqE2S9wan0SopI94+idyPA+a0akmiB6Z4v1ExjtU1gL82VeyF1UxaiaqaJscLE4q
	94UdtF8brGd3bS1H32d92LCdrwwFND2tTRCEEumvBij7+n0Bj0Qu6uVriXqIE4Bh+p6FZ/oKaEm
	r5Ws4=
X-Received: by 2002:a05:6512:1242:b0:5c5:6b4:d822 with SMTP id
 2adb3069b0e04-5c55ad912d6mr130559e87.23.1797482352154; Wed, 16 Dec 2026
 20:39:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com> <CAKEwX=NFxOfv8Z73h6YKNg-RRjAr9OejDO1r2g6J87FUUnoCBg@mail.gmail.com>
In-Reply-To: <CAKEwX=NFxOfv8Z73h6YKNg-RRjAr9OejDO1r2g6J87FUUnoCBg@mail.gmail.com>
From: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Date: Wed, 16 Dec 2026 20:38:59 -0800
X-Gm-Features: Aa3M54o8t38A18tmwnJqE42fQskRtYLALDkRRL5Mek_3qcN0_U46PWtRUb0_yxs
Message-ID: <CACpmpodD1_09RpxD1UaWc9kcnEyuBOBKBz2m0gzb0_WS0XKyDQ@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: Nhat Pham <nphamcs@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, chengming.zhou@linux.dev, 
	akpm@linux-foundation.org, linux-mm@kvack.org, herbert@gondor.apana.org.au, 
	davem@davemloft.net, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rientjes@google.com, willy@infradead.org, 
	senozhatsky@chromium.org, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:00=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrote=
:
>
> On Tue, Dec 15, 2026 at 3:42=E2=80=AFPM Kanchana P. Sridhar
> <kanchanapsridhar2026@gmail.com> wrote:
> >
> >
> > v7: Batched zswap_store() framework with compression batching
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >
> > This series is a spin-off of "v14: zswap compression batching with opti=
mized
> > iaa_crypto driver" [1], and focuses on the generic crypto_acomp and zsw=
ap
> > compression batching enablers. Resuming work on this series following a=
 gap
> > since v14 (January 2026). Please note that my email address and affilia=
tion have
> > changed from kanchana.p.sridhar@intel.com to kanchanapsridhar2026@gmail=
.com. I
> > have retained the original Intel sign-offs on prior patches for histori=
cal
> > attribution while signing off v7 of this series with my current address=
.
> >
> > Prior versions of this series unambiguously demonstrated the latency ga=
ins with
> > the new batched zswap_store(), that includes both, store batching and c=
ompress
> > batching, through accurate zswap_store() bpftrace measurements and co-r=
elating
> > this with the higher usemem30 workload level metrics such as Sys time a=
nd
> > Throughput. The bpftrace data also established clearly that store batch=
ing alone
> > was not sufficient for the latency gains: compress batching improves la=
tency due
> > to various optimizations such as reduced locking, compact set up of SG =
lists for
> > crypto_acomp_compress() batching API, consolidated/localized error hand=
ling with
> > minimal state unwinding, caching of folio's writeback enabled status ob=
tained
> > once, upon the first compression error on a large folio, for reuse in s=
ubsequent
> > batches of the same folio.
> >
> > The main focus of v7 was to address Sashiko's and Yosry's comments, and=
 stress
> > testing to quantify the performance improvements in workload level metr=
ics and
> > zswap_store() bpftrace latency incrementally, using usemem30 with the S=
ilesia
> > dataset [2].
> >
> > This was done using an Intel Sapphire Rapids bare-metal instance with 4=
8
> > physical cores and by running "usemem30", i.e., 30 concurrent usemem pr=
ocesses,
> > each of which allocates 10G for 10 iterations at scale under stringent =
2x memory
> > over-commit constraints applied via cgroup memory.high.
> >
> > The environment was set up to minimize performance jitter so we can und=
erstand
> > the system-level/workload-level advantages of zswap compression batchin=
g when
> > running workloads at scale.
> >
> > To summarize the main contribution of this patch series: Batching is in=
troduced
> > in zswap_store() of large folios: we carve out a large folio into batch=
es of
> > ZSWAP_MAX_BATCH_SIZE (4 pages) for software compressors, and store each
> > batch. Moving the fundamental operations that need to be happen to stor=
e a page
> > to now work at the granularity of a batch offers opportunities to optim=
ize them
> > from these perspectives:
> >
> > 1) Allocate all zswap entries for a batch upfront; do objcg and pool re=
ference
> >    count increments and objcg zswap charging in bulk, for a batch. Comp=
ress 4
> >    pages at a time, store 4 pages at a time in the compressed pool.
> >
> > 2) Hence, we keep the working set for each of these core store function=
alities
> >    to be focused on a batch, thereby minimizing cache evictions and ben=
efiting
> >    from cache locality.
> >
> > 3) Along the lines of (1), we obtain the comp_ctx mutex lock once per b=
atch,
> >    compress the batch, store all pages in that batch, and release the l=
ock
> >    once.
> >
> > 4) Any zswap store functionality that works on a batch can potentially =
be
> >    optimized via bulk-processing/parallelized as a next step, to furthe=
r improve
> >    performance.
> >
> > Performance validation methodology:
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > Validation was done with ZSTD as the zswap compressor, with mm-unstable=
 as of
> > 12-12-2026 (Baseline: commit 596355856fa1) and with this patch series.
> >
> > These settings were used to minimize variation:
> >
> >  - All cores were fixed to run at 2.4GHz with "performance" scaling gov=
ernor.
> >  - Turbo boost was disabled.
> >  - CPU power-saving C-states restricted with:
> >
> >      GRUB_CMDLINE_LINUX_DEFAULT=3D"intel_idle.max_cstate=3D1 processor.=
max_cstate=3D1"
> >
> >  After booting into each kernel:
> >
> >   1) Enable PMD mTHP (only).
> >
> >   2) Constrain the cgroup's memory.high.
> >
> >   3) Run 2 warm-up iterations of usemem30. Don't use this data for benc=
hmarking
> >      since sys time typically skews higher for initial runs.
> >
> >   4) Next, run 10 benchmarking iterations of usemem30:
> >      - Log these high-level metrics: Sys time and individual usemem thr=
oughput.
> >
> >   5) Benchmark summary data includes Sys time and Throughput components=
 from the
> >      10 iterations of usemem30:
> >
> >      - Total Samples
> >      - Mean Value
> >      - Std Deviation
> >      - CoV (Variance): Coefficient of variation (relative standard
> >        deviation) measures spread relative to the mean rather than
> >        statistical variance.
> >
> >   6) zswap_store() bpftrace latency runs were done separately, so as to=
 not
> >      allow bpftrace overhead to skew workload level metrics
> >      (Sys time/Throughput).
> >
> >      a) bpftrace script aggegrates nsec spent in zswap_store() calls.
> >      b) bpftrace script uses lhist windows: Much better accuracy than l=
og2 hist:
> >
> >         PMD folios lhist:
> >         /* 10000 us - 25000 us in 15 us steps (1000 buckets) */
> >         @zswap_higher_order_folio_store_ns =3D lhist($lat, 10000000, 25=
000000, 15000);
> >
> >         Order-0 folios lhist:
> >         /* 0 - 500 us in 500 ns steps (1000 buckets) */
> >         @zswap_order0_folio_store_ns      =3D lhist($lat, 0, 500000, 50=
0);
> >
> >  All experiments were run without the zswap shrinker enabled, and with =
default
> >  vm.swappiness of 60. An LLM was used to help generate the benchmarking=
 and data
> >  processing scripts.
> >
> >  Validation platform:
> >  --------------------
> >  Intel Xeon Sapphire Rapids bare-metal instance with:
> >  - 48 physical cores
> >  - 190G RAM
> >  - 200G SWAP disk partition
> >
> > Performance validation with ZSTD on Intel Sapphire Rapids:
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  100% memory over-commit, 2048kB mTHP enabled.
> >  =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >  Workload: 30 concurrent usemem processes, each allocates 6G, and copie=
s the
> >  Silesia dataset into the allocated memory:
> >
> >  The original usemem creates synthetic data, which compresses to one si=
ze
> >  uniformly, which is not representative of real world workloads. To stu=
dy how
> >  zswap compress batching works in realistic scenarios, benchmarking was=
 done
> >  with a locally modified version of usemem that does the following if a
> >  --read-silesia option is set: it reads the combined Silesia compressio=
n
> >  dataset [2], which is ~202.12 MiB. After each of the 30 usemem process=
es
> >  allocates 6G, it fills the allocated bytes with copies of the Silesia =
dataset.
> >  Hence, we get realistic data being compressed/swapped out and swapped =
in.
> >  This helps to quantify the realistic performance benefit of zswap comp=
ress
> >  batching at scale.
>
>
> Or, can we try something else that's not usemem.
>
> Usemem's access pattern is also highly synthetic and simplistic, not
> just its data. It can show worst-case overhead - I use it a fair bit
> in my vswap testing - but for optimization I think it's not very
> relevant... Sure it improves per-zswap-store operation by 1%. How much
> does that matter?
>
> Hmmm maybe some sysbench, kernel build, or sth a bit more realistic?
>
> (I thought I saw kernel build, but I can't seem to find it in this versio=
n).

Hi Nhat,

Thanks for the suggestion. I will run sysbench/kernel build and share
the results.

Thanks,
Kanchana
