Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797237275;
	b=Cv53rLrULMdhKhhXojhLsN/Y2PvA11uH99ZdxjgDL6J+6kmNRxS78e1oXanN++6G9f54
	 q8t/emt2am4pMbXTRS0PWphHUOYagVYNifgnN1fxXFuj6xCY6CNWFya89E8AAwfhBhzRD
	 Ldqi4w9IRvvypt+6CjmMiEVJ7Z8wmYu5keWVeinbS8rtkqqiw093pAz8V80YWqZLGfBFz
	 ipyIYfskLt3hMHHICn0+YmSaO0GD6jTbEccFsR2etUVfi1zJR6TYBS9YxcMjPKXj03a0L
	 oGF5I/kOwi5yaZndQ9fdXNF60rQ0T3QMfTxw47gmySUOlSHOg4SY426lCGsB8wF2HLQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
	b=odlaiy8owFAeoZZneoxRvRmfnBWgEIjPPqf5KMOP1nhVRqV9h5YMw8P6PBKytyYKmDKx
	 GsvIKFJHiYzgzMgrLK1gyMA0G3Kv3aAJiVT/oLJX81yN8CmeYfsrYd9KQXBFuJZlm0wRO
	 d9Vpq3P3+M/6p+1TrDxhru+K7bg1PW+wTvHSs6LMjG7thjMFO7zhZ4e7T0Rw0F441tO/k
	 6y/HWJfz4pCA2ZNt4GvkkRhHV5mMK+IM9Q6zeLEggtGDo70NNrgI1N9VqYywbRixRpNQ8
	 UUuDyYKmOwfLAfxjVBOVa2PpU57TsB8dg3k/4ItDQxsjE+gZ22Oe0YetH5gQR9PX6Vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PWXCGIX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D6CB606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D6CB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PWXCGIX
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso320051a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:34:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797237275; cv=none;
        d=google.com; s=arc-20260327;
        b=b6df7Ah8pYBOlWi2eiIsKi/bVlESd+N3DW0rljbD+vTKl/GTD+h/sI8rmcIJMcH2nJ
         CsN5ufvIzNH8oQl4SwtK91VmZcCMVNCOcVw3qnNRbKjeYnAHYFnCf+nIiKJ9VbRTM0jc
         7i8N1B5WY6vLkCbPcr56qIawq9cG2f846lspWLOVRThdVgTg1nkhNZalLmpTMAkjilXY
         RATm9Mgcq/zLiIJJUUEnGLIQFdMLa6nPemLzLd+tp2M3ZFeq2ShhO8BaX2bWuA8wS4/k
         nJC8bPz2W49Js5Orx2e1zjvE6kXqvVMyAvJHuApupt+IWgjNLtiUU5R0S9sRMFHCs+PH
         oD5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
        fh=v1DDfPiWRXTnFvtGNALvZi/gAMBqA9Qtdc/X0yjoVXo=;
        b=ZVVUMVYLq3iDHZZ5ZWnCGDG+Fxpu5KOTe6ZeI38pyTkq/1HF/FFMhCvmu+Hc7+4YSE
         gToUolF8LPakAyabaj3IzAhhTp2+TZnNONVvcgIgMYLjuEzIwExtSUsEJpz6+ZVgqUK7
         EiSFhTkqE90nhipFxtYqRsTInnMfQBxnpVNjLl0O6I+lHYyIX+qkiPGFEokhh2pQQSf0
         J8AEJ2tj0R1uRPO/6x18ww/xokpfUuhVl198AiVJ3mBRbfZd3zqjVXrdmBvQQe0+FvXh
         0Q8B7fHzA2wHuCkzOZr+eCdUzMZa3M1Szw6nrv7Te79V3q7t7mW4+MTeRTRhZHDumtO0
         sjeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237275; x=1797842075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
        b=0PWXCGIXUMkxw/yJZSgafCH4z3lnxsvz4aIi7Mj+I9cK61XmTaq2G5Y6EKc39fl0i7
         4Q+xTxjfDAzyAy8E5jg7u71Ke1cnr4e/XCLl/eCa+g0o+y5VUN/eK05+Joh4dcdXNXw0
         7EYsEEo7xEtVxNoqG2Jy8ywmOcVaJd3fYBXpvjh49JWsFY7+fhLqVzBae1wuH25OPm+I
         oBKAH39PnT2jH3U3RfqeGWeabfhSkR0sz15WahonJwjmYvDPj8bw2o2PFSdmxOPGZJTU
         ZhxX9df5bKkrFD8xb2Otv53OT4EsHx0URWnLGuTLE1U3kAhOeefCO/xDqVjh0tiZXdSZ
         c55w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237275; x=1797842075;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
        b=VbL9r7R/QX3Nkgo1RGtUJFW62/8WqHwz52JT0xfkxq174hqQSe1qsYUSkX8MUCSzze
         YUArZXlHXwgcce1sRfW9dqJQz+L7AGsWNopt+1WKQbZhKVBGpk4F3oVK+IKMVJtomax1
         u/0/VzUGJqY3x0PVWzYtK7dqlKzAA2QQ/t3F+pmGRHd4qBL4hW9QKBn8MtO6kqbvV/Hd
         p2zozPL6uiQoUzsBXhcW7W116AWy4mFnIr9IdoJ9jjTIjcqZL9gun2RXPAHN+6Gy22U1
         3fIv2wzj7xQpOKxnoVege0uxKUYVpFeS88MAh9Jmrnd9rgNuhCXKt5f6BlS/rMzHtGRw
         uIRA==
X-Forwarded-Encrypted: i=1; AL+hErE6YQM1gFarulEKg9hBLu5UIgu1GgKOd8pIjrg5126JexTc4LAQR2+cQXNnHiCySM5RIlDXzxOkwgND+04=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZHYxgU/Bwyl4RWweS7+24I4iU1QwoGD6s+CfrT7sYCtuxPtev
	yJW/81yO/SET5OT0UkSnGPdyMtbo60Fpwose64ULmHG65pe37d0fqejdtYDWkIVCFlKxX+l4JQt
	3ybkZXlr32VsNMf2HkxxfEgxyq9id2zI=
X-Gm-Gg: AZFdTZchn/ICjJG75N1VUPpUOi4Gx+A+Qn1GXn2hG5G6Xr0EftXGLA6vvwc81md14ew
	IjWAvFlapvAquNPhylSTEDbVhUMbnwAQkq+5a+st2aYP6uzUjG9BvIuh50PfNA8SnyahAlvd4G5
	eT8AG5x2MEDaOJn1DOwizG8JkZVbg8gGVHB/X9R5+xpJoNgvoSR85lVYtpcEq2sgsRb6ew6PnGS
	/dkgCFuaxQXiTMgYSJMLb0+SmjwYYkveEnMPxVyMRNHHip4omWZylnGZ3eshpJVvLlTrHLbx/dL
	T98VfVW0JRHuCgUm4DaNFnP7cVhrVuBZ6WHL0FjTYv6IPvd0Wy2OlceV6J75i/wCD9evQ79n7j+
	b5QnozwZYMahUJ8fplH9ZQxYPtRFtOvJWmwGG922ywxTTkImCLemxBSyvgPWLgyVq8wm+XA==
X-Received: by 2002:a17:90b:3901:b0:3ac:b867:81df with SMTP id
 98e67ed59e1d1-3b8ea011428mr4216707a91.39.1797237274744; Mon, 14 Dec 2026
 00:34:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212091933.58467-1-baohua@kernel.org>
In-Reply-To: <20261212091933.58467-1-baohua@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 14 Dec 2026 16:33:56 +0800
X-Gm-Features: Aa3M54p7pSsVjm0m6x1Ar2qc27357DBNSmxmceaiCbayh5Tln5f9Ia9EkJD9BGE
Message-ID: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, hannes@cmpxchg.org, 
	mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
	baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, yuzhao@google.com, 
	kaleshsingh@google.com, mason@kernel.org, stable@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 5:19=E2=80=AFPM Barry Song (Xiaomi) <baohua@kernel.=
org> wrote:
>
> From: Chris Mason <mason@kernel.org>
>
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
>
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:
>
>     walker 1                          walker 2
>     =3D=3D=3D=3D=3D=3D=3D=3D                          =3D=3D=3D=3D=3D=3D=
=3D=3D
>     iterate_mm_list()
>       spin_lock(&mm_list->lock)
>       first =3D true
>       spin_unlock(&mm_list->lock)
>       reset_bloom_filter()
>         filters[gen] =3D=3D NULL
>                                       iterate_mm_list()
>                                         first =3D true
>                                         reset_bloom_filter()
>                                           filters[gen] =3D=3D NULL
>                                           filters[gen] =3D bitmap_zalloc(=
)
>         filters[gen] =3D bitmap_zalloc()
>
> Nothing points to walker 2's filter after that, so it is never freed.
>
> The fix used here is to call reset_bloom_filter() before dropping
> mm_list->lock.
>
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [Barry: Clarify the patch title to highlight the memory leak]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>  The patch was originally proposed by Chris and passed on to
>  Kairui and Barry by David.
>
>  mm/vmscan.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..73ec56bdc4eb 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3428,11 +3428,11 @@ static bool iterate_mm_list(struct lru_gen_mm_wal=
k *walk, struct mm_struct **ite
>         if (*iter || last)
>                 reset_mm_stats(walk, last);
>
> -       spin_unlock(&mm_list->lock);
> -
>         if (mm && first)
>                 reset_bloom_filter(mm_state, walk->seq + 1);
>
> +       spin_unlock(&mm_list->lock);
> +

Hmm, the problem is, we will be allocating under mm_list->lock.

We will have:
mm_list->lock -> bitmap_zalloc() -> kmalloc_array() ->
__alloc_pages_slowpath() -> read_mems_allowed_begin() ->
__read_seqcount_begin() -> seqprop_sequence()

Here mems_allowed_seq is inited as:
seqcount_spinlock_init(&p->mems_allowed_seq, &p->alloc_lock)

And we have: SEQCOUNT_LOCKNAME(spinlock,     spinlock_t,      __SEQ_RT, spi=
n).

So it may grab alloc_lock, on RT I think.

However, we have alloc_lock -> mm_list->lock in:
mem_cgroup_lru_gen_attach() -> task_lock(task) -> lru_gen_migrate_mm()
-> lru_gen_del_mm() -> spin_lock(&mm_list->lock)

Or in kernel_clone().

So, a deadlock. Maybe keep reset_bloom_filter() outside the lock and
use cmpxchg() + bitmap_free() for the race instead?
