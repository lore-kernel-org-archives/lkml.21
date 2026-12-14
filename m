Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797276433;
	b=OEMvJtzvRC8iZ2StqI/+H2eHne14fR9C6TJVj13O/bJzKjfk/NmJxBALLQkX/NL3b24S
	 IkkVu0cgap314DO2BUjevbJkH8tVXTTy09oHnwoD1mw/OCmI4wriEgp6lgpzqTMkLYwd3
	 d5Qwl8Uqi2Cg9B5pHYiIEPvLGwa/Qwjbn/McqN1NO88ik5qHSI2GVyLD1uqqieixQWOe4
	 //LkqLHNr4tY+TEtjpaZamRaCKe9XyZaBS29029HbbvO1AR+8+t4DTcwT+nB2VuugQj/R
	 b8ftjzVq3x3xNLnS3PIl0ZRncWEfJns07E4JfUS+3LquDmjziBLh8YqxqIxSHyJkFcQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
	b=TToSqSYQ6n6J1VMBHA2B1Azhj/oUVFw2tCAcWKe7mjRh0ev/7SpEgEqK3s5C6fHjVTu0
	 TUfO+TnY0Z/1k0ldV0G2KT/wZBLWm/34oaKcVeIYRjfzjmnG/PTrg3fc9i3xAFM5ceImv
	 mbxZX9mPk86fKIz40JGHnz2NdYICqRxnx7/zGEigec1o4FA5Jr66JBHOuEJ7/Cwp3SUdo
	 5W78FhcIJp6ROsNzWnJfVF03VEs54T0fE4/NSyBHz5ZWH15qgJvT7+7M33xHEyMonSlHv
	 6ihB7Ilo3Irk9zjw59sH6T9wVRl+t9m/M3xdpCD4g3XMYjnVfXkMjalQ12GcSElCoeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+a98MNg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA2D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA2D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z+a98MNg
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so2794042b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:27:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797276432; cv=none;
        d=google.com; s=arc-20260327;
        b=FSeTxTmFgpjQT+BB5yt/PCDuNCCelFcKepiZ/AkexbioSFAYTKiOAdhVoMeftXD1Nq
         BRY1EHFjj6Atqd8uQxe8vTfRPYhw0vcQKKcUk4ctOb80cIApe6GPHBGRKddfvybPqD/1
         qVNJ61TWy21/Hved/zctkcE4M6AUgGRBOGGTwupX/Uz3U+gW0aibExbkngSG3FDdp4jc
         iwHLlqiF/HXcBGTsw6GnE5CWlIvIMYCGGvSwr23oK8kncmQ8U1+1+CdWu2sO5ZW5MPLG
         3mfSz1xHXmJpSJS+kiVDsYCI7R8Jj6AM2Gk00qQ6HBwRwHv7ALiTkL5wu+IM0qJW2UL1
         E8oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
        fh=q66qeLHRRo+rp25IdNuUjskLGfGJsl37iqdvZpo2uA4=;
        b=XgbCbgwWiOgAgdbGQiWUpe47dOAXJ7CylGUjpNetRmYnJby+x71cB14PkKWJHYVYzV
         IvJCqS7+5ttzKRG9FAxqKi/dr0aPwwZ+7Okd6m7WvvXz3vEs1IS+f43UeYErhZe7WEk9
         h/WBAtqxPMHoaqpR6DXFt+Urc8W5Ye3+Vdc7JE2av5IAbxVNW+7qNcl12Uqu8Du3qRhF
         5usib2MMtoN0hU04Tq3m1kx6oCE0I5yCbNQWWnYAm01QvWbBTSQLucNzVXLeREiGkycP
         /1xUqjixhSIwsrt/w7ZEvylSID1xRN4U4QRCV6Avio5+OLNAJ3pGjwM/7CObNwq4Lm5v
         1ZqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276432; x=1797881232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
        b=Z+a98MNgkveiQI0Qvc1o0DxmguB54GeOxSkHyuCBYpoSwzuzvwFmW6U0zjyk69Csbk
         o2FiKTYSIV0EztXdeTGwh/Hr7FBHgDXKdwHZ8irIHNaeEV2g84qsfY0Yp3RPgD62WEgu
         0MMrlafoOHzm9CALVDra5YHeFgZ/KTr1/OrqA0HbC146ImimHa6LYkD9XQtA/zd7ZA+Q
         P8gChxX6aUoHXyIyE/YwbbKCCspBDYoy6W9dceMFiYGzWQ3/zSw+CuWpqYuuVNFXrAxI
         PFSjvLw70p+X3KrwnPLeVsFLdBZ2PQu2kiyXvRRz+xsYKNH7BqNJggXV84mdBHueW9jS
         7IwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276432; x=1797881232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HqdthiUc/cSRnawrugcBzeDZdMsMYnjEG9+wqjiwQ8=;
        b=EzbM60yrCaGb9vChAv5j6j8TCV81rnULUGNwp8bPiD/t4WEtM5y+P7tVjrEAj16vQX
         v5WhUq9zYhLVCz3yuGDvJ3TDs1NIXSy91Zgaak3v3vm/0ZXCE2avhVV01Yd0FZjnl1pD
         uvxvCkGyTiK13MbULn5TauJ+hoVMfOKHLO8e8uL5xiyKBiLp/Gg9wP+6WZ9X0S63wXy2
         A5uHVN1wBhCZVbDfTQScEWWs921MrgCOAzpgcBGrXTGK3clU/0GMjKSLjwfzGHL3Mwz3
         htv1iO+UTf6QIAg9eRlooHOxszry/bjNJEo9XnK1jOVvoyMvcWp6gQehWPhb9PBEEnpn
         Ov4Q==
X-Forwarded-Encrypted: i=1; AL+hErGyuOy7OnXMHRldntA5RRoEJkiQVcI2OmtLhom1J0NEu7DqxRTqaLQxAf65rR8IKCgRY/gogkgXb7ijCGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHb4o1fiYMvK2JjhppCelsJ1PVdxcnt6P9e6yd29lnSlyC9bGdt
	0HGY7ksv8soooL7td2cj2vTalJIhCYnR5MgcKOtE4+2AE9SL23r9KVTzOd3gEPjmobQJXsJq+pO
	R0MeUJ/ZxMTfQHk9WLolG0pPwrVM2mKM=
X-Gm-Gg: AZFdTZfZ78e+NmLP/ZhBtPUGSCf2CFhg5I3A4lK0SZ1GEYFleyTNqndnqbmiriCEDAl
	r2Rz//vcdu9oObi5/yno+JzoFmI25af1xw5qS22+uYQjSMDGaDkXX3warpVsKUpiii/tbMWMkJx
	gCYidUXF6T3UqpXj225PsZ+pg7PSQLy0sDOsRKbd7LI1/MWSWB2I+XtAHs6ulpThpWiSXefAMby
	aHBzh9Jz250ipa7GcpSo0upAC4O3lNsYar1hqsRvJGyhTc6xSjGPgmYlXgeEReU5Uu2W3004B2d
	qzS6iZTfZmsxFBhe8HWhTwt3HNLJGDqwP/xn301pkYOYH/8YuqVl33DT/lvYOBJsTLNk/9iPIwq
	PSkEqePAH5iCAOwrXpuIUdUwRnRbt0/lgQFvVKRdnmK0LCAq4FS0vaU/Eqk3nq9xjnse6/g==
X-Received: by 2002:a05:6a00:b43:b0:8e2:9858:6e88 with SMTP id
 d2e1a72fcca58-8e9ea9bb277mr5334440b3a.43.1797276431720; Mon, 14 Dec 2026
 11:27:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
 <20261214095956.75498-1-baohua@kernel.org>
In-Reply-To: <20261214095956.75498-1-baohua@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Tue, 15 Dec 2026 03:26:33 +0800
X-Gm-Features: Aa3M54pAIdGUFgOKPLXHKUvj_sIqlb32x1H9P5YpyV4YznXRgRbwg3OB79gZzao
Message-ID: <CAMgjq7AyLEiq6AZZzA0WUG6ypEupBcgVjnrrSAQNQ3FFK0OafA@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, axelrasmussen@google.com, 
	baolin.wang@linux.alibaba.com, baoquan.he@linux.dev, david@kernel.org, 
	hannes@cmpxchg.org, kaleshsingh@google.com, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, mason@kernel.org, mhocko@kernel.org, qi.zheng@linux.dev, 
	shakeel.butt@linux.dev, stable@vger.kernel.org, weixugc@google.com, 
	yuanchu@google.com, yuzhao@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 6:00=E2=80=AFPM Barry Song (Xiaomi) <baohua@kernel.=
org> wrote:
>
> On Mon, Dec 14, 2026 at 4:34=E2=80=AFPM Kairui Song <ryncsn@gmail.com> wr=
ote:
> >
> [...]
> > Hmm, the problem is, we will be allocating under mm_list->lock.
> >
> > We will have:
> > mm_list->lock -> bitmap_zalloc() -> kmalloc_array() ->
> > __alloc_pages_slowpath() -> read_mems_allowed_begin() ->
> > __read_seqcount_begin() -> seqprop_sequence()
> >
> > Here mems_allowed_seq is inited as:
> > seqcount_spinlock_init(&p->mems_allowed_seq, &p->alloc_lock)
> >
> > And we have: SEQCOUNT_LOCKNAME(spinlock,     spinlock_t,      __SEQ_RT,=
 spin).
> >
> > So it may grab alloc_lock, on RT I think.
> >
> > However, we have alloc_lock -> mm_list->lock in:
> > mem_cgroup_lru_gen_attach() -> task_lock(task) -> lru_gen_migrate_mm()
> > -> lru_gen_del_mm() -> spin_lock(&mm_list->lock)
> >
> > Or in kernel_clone().
> >
> > So, a deadlock. Maybe keep reset_bloom_filter() outside the lock and
> > use cmpxchg() + bitmap_free() for the race instead?
>
> I actually went back and forth for a while before sending the patch,
> wondering whether to stick with the original code (allocation under
> the lock) or use cmpxchg(). I eventually concluded that `mm && first`
> is rarely true, so the additional spinlock contention should be
> negligible in practice.
>
> However, the PREEMPT_RT case does seem to be a valid concern.
>
> So this?
>
> From 8a03c2d733abc95a8e9dec2f89506c31b9c260af Mon Sep 17 00:00:00 2001
> From: Chris Mason <mason@kernel.org>
> Date: Wed, 9 Dec 2026 12:35:13 +0100
> Subject: [PATCH v2] mm/mglru: Fix a potential memory leak in
>  reset_bloom_filter()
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
> Fix the race by using cmpxchg() to install the newly allocated Bloom
> filter and bitmap_free() to free it if another walker has already
> installed one.
>
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> Suggested-by: Kairui Song <ryncsn@gmail.com>
> [baohua@kernel.org: Changed the title and implemented Kairui's suggested
>  fix using cmpxchg() and bitmap_free()]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>  The patch was originally proposed by Chris and passed on to
>  Kairui and Barry by David.
>
>  v1 -> v2:
>  - Use cmpxchg() and bitmap_free() instead of moving
>    reset_bloom_filter() under mm_list->lock, as suggested by Kairui.
>    This avoids a potential lock ordering inversion on PREEMPT_RT.
>
>  mm/vmscan.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..e4847142b566 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3180,7 +3180,7 @@ static void reset_bloom_filter(struct lru_gen_mm_st=
ate *mm_state, unsigned long
>         unsigned long *filter;
>         int gen =3D filter_gen_from_seq(seq);
>
> -       filter =3D mm_state->filters[gen];
> +       filter =3D READ_ONCE(mm_state->filters[gen]);
>         if (filter) {
>                 bitmap_clear(filter, 0, BIT(BLOOM_FILTER_SHIFT));
>                 return;
> @@ -3188,7 +3188,8 @@ static void reset_bloom_filter(struct lru_gen_mm_st=
ate *mm_state, unsigned long
>
>         filter =3D bitmap_zalloc(BIT(BLOOM_FILTER_SHIFT),
>                                __GFP_HIGH | __GFP_NOMEMALLOC | __GFP_NOWA=
RN);
> -       WRITE_ONCE(mm_state->filters[gen], filter);
> +       if (filter && cmpxchg(&mm_state->filters[gen], NULL, filter))
> +               bitmap_free(filter);
>  }
>
>  /***********************************************************************=
*******
> --
> 2.39.3 (Apple Git-146)

THnaks, this seems good.
