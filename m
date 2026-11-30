Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065892;
	b=M9BluEOdGI+vMSksHa52xdNFcz1eyhlR52ES1zmEnRHULkGqTnRx8/BEz0Y0vpfUE7wI
	 VYNAh/mQFiD/XJ4nz1I0x1Zgsy3+5ig3VriB8IEweh+oMEVK1/IWSANB3fsBasynXqOYa
	 G/J3fKBFaIZsWXIJPx6vBA3dHOMn5Uki2Ke/WStkkSoaNJjJ0TBbxDD7a1e7hseL2Qa1U
	 n/vCQ6L4eir4Wb/i79JI4WyHYVXDaRCytEL91urrJgst/DaQ5f/imNGWWM0nGiAA3ocXX
	 bYsQJi913E+xDfIEHcwy1QzeSXgiCrqHBp2yZdoL0OXMihnuGOlVi5zsvEZ1FxWv7GA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RVwf4+aWSaz6MoVk4X7FW0Zwmq8EHAs7hRYGCg4wKI4=;
	b=iLkvzdkSXQEtzIPFultetvNG4JG3DwaVfzAB0g1UlAe77jii6EBv2YXwKdy5Tdwv8q8Q
	 DpwFVuHtioh7cxBo0KErO1q7EWOeaBM9/yk2s0kRCaDKEupTXX5xSXfEX5plf374LFTJ4
	 SacXHu9xtjxxtJZ2D3KZ35vDFIx2KQvQ9wfLN36s2rITum7Ky87ltJV2aqEvqql1SQcwq
	 iQjHJRUKHmLhrP/8c/yQotkfGN7Eap7NGqcy4pQVJ6USN9n2GrZ4GCFKp9Iz7EHOLm2W+
	 5af/buumGgzDwt8KJbFf8w6FhCnZh9Q+HoFC7k23Ujnl8mZOcqq8kbWA10OkoyZbNCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmlvyy5c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C69606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 19:11:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C69606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pmlvyy5c
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so7403768f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:11:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065891; cv=none;
        d=google.com; s=arc-20260327;
        b=E5ZZESECisUG8Hlh3ck5XQNlM4X4dNuIHMfxHpyvx3reOKamgQmp5Qo864rp1H6fJi
         SK+qHSril/AKuXS8uXft+CxyPwB0cB7FVnidV3pPWrwBMPvszUSJJiWEvJQ/haU/skvO
         69tnwEiL7zKPLqqkCgPqTXspUTpL1+A9dmufk5cUvni3kloWKJeDNLUHusywe3YDkS0B
         XK1UDfiZnhbWMTNVkwHeEFVv+Df4AZdmA+g+JByPwZ5fgLapKg4e1TZnKU6PQueFWwAJ
         jNVrOQPsqqshk2UmNLLSvYerBLxr9+aPI5Ef+lil+SBSYihQd/THrE+IENafKfk/zEXl
         p7PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RVwf4+aWSaz6MoVk4X7FW0Zwmq8EHAs7hRYGCg4wKI4=;
        fh=sU3l7IDRRgMBT540aWB6jrKsDAt/kf3XvNQmVZo/D3U=;
        b=tBQkdaui+A2dCiMZyWl6ZsWtbWw8I7uVYfsI/aZcCrC0PfJegpdxu+T0tuB+8+VuII
         X3JBCxBs1fm1pfXC/jK1W2KLwKElPGwnRHKeyeEQivY9vM5UI5odYrH6KVkVqOfv4DsH
         VDB+o4D/wSHMvTbCqstBeCMMsU1NbBHlTX2OylIM9yp1Z7R+BPfmJ/KUYb33/CrR5s4B
         Rt9I5m9JaUbv7YpUohQT81O2qfj08Zv2z42jlrzRruLnX/zMi3FAZ6DkTcRZKvgVckdO
         +qnj/pEheFTyyGRlT5hsKKLU541EhBtJvDTJWoY+OlFVH8rHNly902+yV4djEuQhWx5T
         IfIQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796065890; x=1796670690; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RVwf4+aWSaz6MoVk4X7FW0Zwmq8EHAs7hRYGCg4wKI4=;
        b=pmlvyy5cyZezwwAgfGenN7LioGr3fOqHBj2JZf1fqAkGbIqCkHRL1zLWWZbflsIwfx
         gQT++9Rs/EtEtizSCtbzRmb935x350wmqxXWQVyaWvgQu9tfIAnT2pgjwoKHkIeS8svB
         tjULD9GNJ4Ki68OD56s5I6Aaew4X3H0gKQ1fjUjmAYuYzpZ36/CcodkSUH61PtI13y83
         xFsRLHB46xHT6ZsjjauF+abBhUxfaRRx0rXdn6nNcwBZWoD1Ep/OFh9Qjjgwdh2MLP8Y
         +BvTeBkZKYEjpdQIYhAmxyZ5jKrS0iDoNGXCPOmCbmw5VHlqqupjSh35V6QkesG9gei+
         Bvsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065891; x=1796670691;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RVwf4+aWSaz6MoVk4X7FW0Zwmq8EHAs7hRYGCg4wKI4=;
        b=J2CRak593YMN+lmLcVg7xw4LXGQEF4ouv0gM8+AARaTr1Dhs3awTTcfrU3vCcE95nu
         sc5Iog1ceeGWhrOoiuSGcFo76ESBbKgldqJDO0wZmcQgDyjKAjANnuPJft3ZQc2fNVf+
         i86wcZXEUSDReksROQaLPQUhMeyjTbsy9Q+PpWvgxIRQ3MOwjKWsltRWdiZgs/nRSZNa
         60QTd/0G8QqPzc8IRwMxAk4rLplCsNNHBx4wTkAY4U/5zsEdPHyy0pcJqJ6dZqQUbYz+
         tgrgBVlgFULKoH8lakYKlLZnmfIKqueNfHJ79wkte3MCDsyGq9EUynMiYwJ9vTl+xVW2
         FoCA==
X-Forwarded-Encrypted: i=1; AL+hErEs2vFTwtwmyD/c0J1MLpx6G8fhv2R0iBjPhvGiKLRK8K+Z0sQ2P6xV8nBblcMetgfOnkyhmZ9CYw3TgHI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+M1ZUBpTXw6u/LsVw6FnqG3Bjf+NM1dwhuuLu2mYips3MFYckL
	TDbW6w/vgYhEkyzgKZUWWgXZnM/y0mcIOwkqvPm56pYJw7FxPRIuAnFu0m20DvhrBPUAyXdkKtE
	aOW6ZJ0Q3HrtcqQ801Vl4jjLlVCDilb0=
X-Gm-Gg: AZFdTZc58oe12g909dw1S9Oiq6aVuRsuZZsfdLisEoITwSOu5thBFJlaiibn18nwIYY
	5eqX/Y8jXLVGYJFAIIbkTFMZ4zQdJHfi+AWFEbQlytUAkwUtWX66sMXG/SztKwZjoHCOtoUM9dG
	gMj0I0MEGXhoMzKcsuudnGMqrBg9W4BHNIQBQb2d9/8bSpnrYQw3xfl0YdKSH32jnG45nynr4zV
	A9v/NCC2+/FH8JhqWhly+FVpEiWpRuJXqAEEcByP+ja396Gt9+3J1THasDoS4GUjcLhJDtrG6/v
	/CoMdxBEmG/QGmW7n1zLvBcwAtLp0ioqaJujqCzsf51dhhVmdkHD1Qg/OTMC0PE9VwHYHHUXPwB
	KvQxpzE/NA+ByjvnSK2q+BrRrTHPxG0c9f474wZzEzsuQCr2yBwH6dZ/6ZUo4XlTdKIJncThDd0
	DzeSEjzCslaiH3OlJdiZ6xKIknRh2hk/0AyqcEFXbjP6ooS+PyolQ/
X-Received: by 2002:a05:6000:2685:b0:4bc:9b4e:62c7 with SMTP id
 ffacd0b85a97d-4bc9b4e64ccmr27019685f8f.45.1796065890114; Mon, 30 Nov 2026
 11:11:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127142357.1112193-1-alex@ghiti.fr>
In-Reply-To: <20261127142357.1112193-1-alex@ghiti.fr>
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 30 Nov 2026 12:11:18 -0700
X-Gm-Features: Aa3M54owpMxkDuTPY9B9LEg4-aM65egNKlKYPX6ZZYTg5coGJLiPCEH_w697e2w
Message-ID: <CAKEwX=NG4CVrqcab8qs7_rOeX-QG2HsOtByG9KfoD-ZCw42g4Q@mail.gmail.com>
Subject: Re: [PATCH v2] mm: free the swap slot of a dirty swapin folio
To: Alexandre Ghiti <alex@ghiti.fr>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, Barry Song <baohua@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Kairui Song <kasong@tencent.com>, Chris Li <chrisl@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Yosry Ahmed <yosry@kernel.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Baoquan He <baoquan.he@linux.dev>, 
	Kemeng Shi <shikemeng@huaweicloud.com>, Youngjun Park <youngjun.park@lge.com>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 7:24=E2=80=AFAM Alexandre Ghiti <alex@ghiti.fr> wro=
te:
>
> do_swap_page() frees the swap cache of an exclusive folio on a write
> fault only. But when the folio is already dirty, the copy in its swap
> slot is stale: the slot only reserves swap space until the folio is
> reclaimed again or its owner exits, and the folio has to be written out
> again anyway.
>
> The common case is zswap: zswap_load() drops its compressed copy and
> dirties the folio, so every zswap read fault leaves such a folio behind.
> Without zswap, it only happens when reclaim bailed out after adding the
> folio to the swap cache but before writing it out, or when the swap
> write failed.
>
> Such folios add up, and they are expensive to free at exit: on a large
> production workload, the exit time doubled when zswap was enabled. A
> third of the increase comes from the folios left in the swap cache,
> each costing about 3x a resident page to tear down; the rest comes from
> freeing the zswap entries.
>
> So free the swap cache of a dirty folio as well: folio_free_swap() only
> releases the slot once no other page table references it. The only cost
> is a new slot allocation on the folio's next reclaim, which write faults
> already pay.
>
> On the production workload, this patch removed that third: the exit time
> decreased by about 15%. On a simple microbenchmark, 4 GiB of anonymous
> memory in a memcg pushed to swap, read back, then SIGKILLed in a QEMU
> guest (mean +- stddev of 9 runs):
>
>                      base            patched
>   exit time    989 +- 24 ms       502 +- 28 ms   (-49%)
>
> The cost is paid by folios that keep cycling between zswap and memory:
> each reclaim allocates a new slot and adds the folio to the swap cache
> again. On a kernel build in a 600 MiB memcg (-j4, defconfig), this is
> not measurable (mean +- stddev of 5 runs on bare metal):
>
>                        base            patched
>   time (s)        592.4 +- 1.1      592.4 +- 0.9    (+0.0%)
>   sys (s)         256.6 +- 1.5      257.5 +- 1.4    (+0.3%)
>
> In the worst case, random reads over 4 GiB of anonymous memory in a
> 3 GiB memcg, so that about half the reads are zswap read faults and the
> task spends all its time in the kernel, throughput drops by 1.1-1.4%
> (mean +- stddev of 5 runs on bare metal):
>
>                        base            patched
>   reads/s, 1 thread   37310 +- 182     36889 +- 77     (-1.1%)
>   reads/s, 8 threads 291937 +- 802    287954 +- 373    (-1.4%)
>
> Signed-off-by: Alexandre Ghiti <alex@ghiti.fr>

LGTM FWIW.

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
