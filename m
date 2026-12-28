Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478434;
	b=Wq50bpBJqWdZi3F4CeaaHAz2FLN1sqqGKrnc+/b1PRHy6xmxAHUIa5tamvibWjVY/FTn
	 XqjFtzkNm2tvxjbnuRNU8qdCyHpdyMWfn+1ONdBT4RwR9Ws3wePbo0d58IBcwxuqTTL1T
	 ayHdnClmqjljE093I8XoEBCoIEZhbTubZBHB8S5Oq1H5mLgL0Ub7A9gU9jlrkPk5sqO9q
	 Jdh3drgO1irZRlcoDQZSGhs55ye8NNdyZDN/XSlOWKynhYVv6sDhSgnuFa8DpH1pTiVBY
	 g3rz7gsYJhPgkCjGxzjer/4yH10+qW1BlbDnXOeFeBIOEzdqt0f44mORfMKqmnNftHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478434;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jkW/d1ITWPCr+lyhWGggvah7HmUfjOrjGW9/mwMByAY=;
	b=h6p12KoYfiLayuem2bVsYQ301gzZmMIfpMTjv1YC+LtL36hm0WL+c3ehyuOapxdm3D3B
	 Bn+k+AyOtKgwTmAvEyVj0C3goblWsdOeHruoRflGK98VmKDBlfOOpj6h5ntKENnct/71s
	 CsvF3FNGMoY4pAsyBPrpqbrLhc7ntgE2lC+MTCUGYMzZHtUci3yZnKoPeAFP/o11+WWis
	 zBbwq6t1aB6A6WoE0WaCBm+EoK/Uf1IzxQZjxgnGIWanDQXIcvhfpYsnQUCLXPCVuQpb1
	 FR8idNgGSA2iX3EGiSwanI/OL18KCEA/8UP21eji7Sf7YcoAbRjky04+xQtMpFVZyVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ife7IDpK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A33D606A682
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:20:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ife7IDpK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80F611F000D9
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 17:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798478433;
	bh=jkW/d1ITWPCr+lyhWGggvah7HmUfjOrjGW9/mwMByAY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ife7IDpKZLxUjYAzFZEDKxmbvfxAg2ju8HOFBEKIvarjBLgfKXeKm2WWIeHYjPuN3
	 nkMg8vzAQ6fMwaaq7rbnn2Dz6nr6UTNo6FLTkR9Hb+GG0KCGH5Oyo3Tam9tYOE1wV3
	 KXRgLUdrj04MQKeeL9S/LwcaxKrK89tZiutjOLC1UD78GL56DOIrico0kAfXeD0dQM
	 W7JqwOvTfO60m5MF0kdplgZg4vCuhZ6qL9yGzuarCx72dCS9hqkW+HfaRI8E+Ul0W2
	 ZDTF4/bCLY93XBe5htQBNzluOPJdp3xMdWzX3O2tlhMRL+soVVZhJekdnLFLOVcomY
	 FbaY+6TBMZZYA==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c598afac7ebso693783766b.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 09:20:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEY0Vb05wTA8Gpqsg8oUpYBx7E8fuUtbspiXRBKcSrtaJNObjIVm60H30V4BQ64FwvDrOfVcPKKoCCLLfw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJyzleQYe39Dj3N0VnPG2ZcyV+6qxnk2+j0JNvPwKbG+fBzQkd
	EMhqF/cgbwUxDrJCNnd5whaFioLJ1oNOysF21+PFGoS+3/90mdJ9XKBSMS8b7QWdcDUk/skQydw
	fr/L2+rksrSonSgJf+B1jq5OhIwB8SDk=
X-Received: by 2002:a17:907:2d2a:b0:c55:8652:d134 with SMTP id
 a640c23a62f3a-c59ea7ffca3mr1214555366b.13.1798478432461; Mon, 28 Dec 2026
 09:20:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211163954.2782889-1-yosry@kernel.org> <20261211163954.2782889-10-yosry@kernel.org>
 <CAO9r8zMOJBNzSiPiitebqAFU0_DqNpciGFdszmBA+7jPGcZO3g@mail.gmail.com> <20261227013729.3076264-1-chenhongfeng0212@gmail.com>
In-Reply-To: <20261227013729.3076264-1-chenhongfeng0212@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Mon, 28 Dec 2026 09:20:20 -0800
X-Gmail-Original-Message-ID: <CAO9r8zNtXnVJoXU_42NxOX2RRu30z5AiRwDCvWB77Os-h0_aqQ@mail.gmail.com>
X-Gm-Features: Aa3M54oxZE9rPpNMRvBrzGPGkMyUj5rdGrM0e6tKI1Z0g7vkTB1yEe0TPCO7_r0
Message-ID: <CAO9r8zNtXnVJoXU_42NxOX2RRu30z5AiRwDCvWB77Os-h0_aqQ@mail.gmail.com>
Subject: Re: [RFC PATCH 09/10] mm: zsmalloc: batch size class locking when freeing
To: Hongfeng Chen <chenhongfeng0212@gmail.com>
Cc: Barry Song <baohua@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Jens Axboe <axboe@kernel.dk>, 
	Johannes Weiner <hannes@cmpxchg.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Chris Li <chrisl@google.com>, 
	Kairui Song <kasong@tencent.com>, Lian Wang <lianux.mm@gmail.com>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 5:37=E2=80=AFPM Hongfeng Chen
<chenhongfeng0212@gmail.com> wrote:
>
> Hi Yosry, Barry, Sergey, Lian,
>
> Sorry for the late reply.
>
> The test uses 662.35 MiB of anonymous pages captured from Douyin (the
> Chinese version of TikTok, a real-world workload). It copies them into a
> fresh anonymous mapping, calls MADV_PAGEOUT, and measures munmap(). The t=
est
> program is:
[..]

> The kernel patch combines these two series:
>
>   [RFC PATCH 0/4] mm/zsmalloc, zram: free swapped-out slots in batches
>   https://lore.kernel.org/linux-mm/20261211072047.1868714-1-chenhongfeng0=
212@gmail.com/
>
>   [RFC PATCH 00/10] mm: zswap: batch entry freeing
>   https://lore.kernel.org/linux-mm/20261211163954.2782889-1-yosry@kernel.=
org/
>
> Only after combining the two series can zram call zs_free() with multiple
> handles.
>
> The baseline reverts Yosry patch 9. The comparison retains patch 9. Tests
> run on RK3588 with 16 KiB, 64 KiB, or 2 MiB mTHP.
>
> Test results:
>
>   16 KiB mTHP, A55
>
>   process     base      with-patch9  speed-up
>      1     132.563 ms   144.425 ms    0.918x
>      2     166.806 ms   178.430 ms    0.935x
>      3     201.675 ms   210.344 ms    0.959x
>      4     230.460 ms   244.270 ms    0.943x
>
>   16 KiB mTHP, A76
>
>   process     base      with-patch9  speed-up
>      1      51.749 ms    56.273 ms    0.920x
>      2      67.671 ms    71.372 ms    0.948x
>      3      76.370 ms    77.853 ms    0.981x
>      4      86.570 ms    89.550 ms    0.967x
>
>   64 KiB mTHP, A55
>
>   process     base      with-patch9  speed-up
>      1      93.516 ms   108.696 ms    0.860x
>      2     128.179 ms   143.041 ms    0.896x
>      3     162.247 ms   177.160 ms    0.916x
>      4     193.361 ms   204.946 ms    0.943x
>
>   64 KiB mTHP, A76
>
>   process     base      with-patch9  speed-up
>      1      39.240 ms    45.066 ms    0.871x
>      2      52.877 ms    58.139 ms    0.909x
>      3      61.929 ms    66.584 ms    0.930x
>      4      75.471 ms    81.044 ms    0.931x
>
>   2 MiB mTHP, A55
>
>   process     base      with-patch9  speed-up
>      1      79.622 ms    97.110 ms    0.820x
>      2     108.788 ms   124.620 ms    0.873x
>      3     142.355 ms   158.969 ms    0.895x
>      4     169.331 ms   186.760 ms    0.907x
>
>   2 MiB mTHP, A76
>
>   process     base      with-patch9  speed-up
>      1      34.751 ms    41.953 ms    0.828x
>      2      46.205 ms    51.839 ms    0.891x
>      3      55.735 ms    62.377 ms    0.894x
>      4      66.787 ms    73.708 ms    0.906x
>
>
> Class group distribution before and after sorting:
>
>   16 KiB mTHP
>
>   objects/class  before sort  after sort
>         1          88.66%       83.62%
>         2           7.33%       10.91%
>        3-4          4.00%        5.46%
>        5-8          0.00%        0.00%
>       9-16          0.00%        0.00%
>       17-32         0.00%        0.00%
>
>   64 KiB mTHP
>
>   objects/class  before sort  after sort
>         1          88.51%       70.43%
>         2           8.05%       16.63%
>        3-4          2.13%        8.48%
>        5-8          0.76%        2.98%
>       9-16          0.56%        1.48%
>       17-32         0.00%        0.00%
>
>   2 MiB mTHP
>
>   objects/class  before sort  after sort
>         1          88.50%       63.14%
>         2           8.14%       18.48%
>        3-4          2.14%       11.01%
>        5-8          0.70%        4.88%
>       9-16          0.35%        1.70%
>       17-32         0.17%        0.79%
>
> After sorting, over 81% of class groups contain only one or two objects.
> The results above show that the sorting cost exceeds the class lock reduc=
tion
> for this workload.
>
> Leaving patch 9 out of the combined series for now may therefore be
> preferable.

That makes sense to me. We can always revisit later as needed. Just a
note, if you drop patch 9 I believe we can also drop 4-7 as they are
just prep for patch 9. So basically you'll be just taking patch 8 (and
possibly 10, depends on the ordering) out of my series, right?
