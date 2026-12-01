Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150039;
	b=shtM4jSIWWQEdfYRmrGS0TaL2zPrjTMygAvdlxunm0W83XQr5JvPdQye1Na8rjROk07R
	 jBudBgNBl2KQUuQnVvynq9iZos0jIuHZ4E/kClzZ8KwWZRr7+cAXeNXuX1OpDLFat6bDn
	 co+VVsvGQbN2kf/Y2tq5+eS7MDfb3ZriEnDhtBfBsmhOe3cPbDqcQXyzi8KqqVwYB1rfj
	 B3N9+M72g945+IMYiKmruBqP6uay+Y6EF37tdNjFfmW+ef2QriG/gPhph0Jm11TyDXP70
	 IHSsAG8ufYKvXonuP3jzXGMETaCSD3eNxRBI/Kb4ozv47thqxNRIYUZaUU//Tg97iDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
	b=Tf0IWx/WxaNCLdc4NZV5LTvsdnUv4H2sEiQLnpf65pb+Aytqjqa73fIdIFYqAPRv1L1F
	 bqibTO396zg0Y1qhrwb4qsyQP3mOrarMsNaf/tz/B2vEgYlP46qigNGc9pztc5toysIIp
	 ePjO2WVpWXiC6AOAhAPLGOukJXPrRWMdUrtjgCG7pR6N5FKnb6hrIUhrpKuI/VtI98Ngr
	 1e/GTkQML8DacZS3Urwtv+L2NR5osCyh8OMfyrvPPLJO19R53QSeuNpl9vfERl4sCk6Vy
	 u7y7kap4s/h5Y4duNG1JRTDSPnHl4Pk0xMA+Dp522sHq9jLBkRjr7kSEJsf/6MAJczw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwlSuF4Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D425A606A331
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D425A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwlSuF4Y
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b4c8472c01so7651917b3.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:33:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150038; cv=none;
        d=google.com; s=arc-20260327;
        b=TyENjcUXbnH7SrjZzS3U+KJYEIV8QDBbQLKDV6ROo7Xj8/l5B5fqefRyjULpWDvnsg
         9soqrtOC3Rz3dWggekvURKj7etkPlIWg1ElcDHtOEKKPY+Po0qaIzpFsk43OsIv7gERD
         /BIp4IP+0+syCqR2i9wbsFaI7/MwvOL0HTnSVanFlNTiA6qLw4qiHl+nTFK4i8oLQ2ND
         h+c1sjg8YQ8XxU7lSoEJeBW0T0l0TPAXklyd8BIveXHE4sKdwaBErzi0UW+NSegsI7Ll
         9bCmMqjKMft5uyEzuHRr2j2ul6IOMjhtaoqjwjHMtHUjTG+tMVkdPWp+DX79bwYD7Vds
         S3zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        fh=U/AQ5DNfmtK9IQz4V8h1JE9ERNFBPdUZ+m/DqoB1wMI=;
        b=fTlpKAAMd1CFPVvtFctY4nabVsldrgd+g8LqkvHqFblhx2fuTYSGt7JWpgjCzY6zCi
         YTdriDNtd3xerluBTAa2UIBjbMGYRLAlOg+BrjmupuHU5GMvPET6SoKqAbc6pxAWTwKV
         CQwX+3KW3zjnlB5gbM0wD4E48QfqnxPFlnE7Cdv8PZ7sMUnra27UGrKGb/VpTcwqNeBp
         aLDKg+54DeWeSUdTpd3oA2pYq0Qqz+NNnP860zsyUDAUw2g3ryHfhXZc1H6nvZzl8spM
         PAQYH1MgCp/odSwRF093cOnFcx8xAp/NuNlRLBlwWqWbqAUpQUMc6EhCTq8nZe1lJYy6
         Y4BA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796150038; x=1796754838; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=lwlSuF4Yr3CBt3G2IqezRpgMbSMb4M2E+sYgy2ujLZMpqeLIPvh44TO95W/R/qUgD0
         sq2h0ZxAKLjPmTP04x8itu0izmae4r3H79gEay5PP54vxWTglfOgcZQhYS+F7T7ExjDm
         +UnlhqSCXzpi1wHS7+lbqUg7yQ/0ycgdbPkTWfHWIErVFytxatZyeKTh9Rq1NiV5MuSF
         02C3GHL3RA3BZQ5dfcv3ODzV6s7C5XZiylEXRtqR2VegPZiYrSGQupQeQJAbQzD5R0ND
         +MDa4kFmxuO4syC2ol490Q+j0NnXw2r/aQt2KvOUIGP1FdNt9JUFNdsrHc0q9vtet1jm
         rlXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150038; x=1796754838;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eT8YVqhxDJ7DdtaZSutVEGVJKqP0StNkSN59smI1U38=;
        b=QLqYz1W+iAHlCb2gvPY4ui5nxcBSaH5Jr39R7QUTOmswChfbyHhtdE8wluBMYNk2yp
         W5WrzFGUuHna1U4hsnUH2yutcCQeKmpBF76gVXzoMgM9sevIh7qOMliaWKcnYy4crsJW
         0D+qswBUgZ0I0KhVYbCgqnpymgkBoAxkQZRQpvb7VQXAHr6znuFYEH7RubnY0QfBbIen
         uqFRd4aayCNCkWP9agd7jpTMrZRjXIyoYZWuWxcw15TeRo0s/jjVZjggtRKOwwiObgFs
         X6dmNx9zzZjtvvrTeljT5eZdad35A07fHs74pwMe9o1vk6RSdWHZIVUj6EBogEfCwpz8
         joDA==
X-Forwarded-Encrypted: i=1; AL+hErEfXkx0tlW8J+8aJ3L1z/YzZ370KuMKlnyhnRRrhmPh2xMgjKyFwJQ4pCCZJ7G0/ubZ8jMpJjRARZY1z94=@vger.kernel.org
X-Gm-Message-State: APuU4Z+eE3KCzpa8PjwgAPBYWIc0mFRFnOJhNxhTmb7t4hBUlTVKcLDv
	CsMM7B6ES5DCpKf739uNcqLfmyEm58Qz0TPv7u3AJpoPGn3rsUU//Dd44if1I26f6R0fB3syLNC
	wADa3RHN9muIm8MPGlZKEHqioVNjcH3k=
X-Gm-Gg: AZFdTZelskiW0afCes/Duz67djX9UUwZiJYqljsNhcZs8GKfTDeUf/EAn8rUMYZOXe2
	+zwrEjH27gOqxOXqsHzzmx3liYL/YROhXePa94ljzLaE7fV59gXWBfH5CT4nnBJjUTAjc73gJGr
	oDmYcXTJ99sEw9WRtlrU2LyM4qEZvMIP+OFjwyPHHELGxJ5JQZ2OZubd3c7MCqxxZkKBE5jhQxi
	9mkoXDFq1RXzIChYg7a07eHtaWyVLsmijDcKW2WZHlJ608L6EGCgdhLGqzz6KpVij46a8iWsjOW
	qjxEUaMwVBeLl2zsoKB0LvJVKky43VNdnc9pW3Kz8otRrrcuUX8LSQNmHgml1jPsQAv8yE4Dd21
	krklIBdpvX+p27npShFtopGvDjb4vT0QdBlM=
X-Received: by 2002:a05:690c:e1d2:10b0:8b5:35e0:62f4 with SMTP id
 00721157ae682-8b5d1dd6f08mr21146217b3.3.1796150037624; Tue, 01 Dec 2026
 10:33:57 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:33:56 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261123033111.2349160-2-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:33:56 -0600
X-Gm-Features: Aa3M54p9br_xuffLYcZkUrnlvOgLyTJH_Cfg95cLx74BsMwT563Q-xAgLwfuMK4
Message-ID: <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, "Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Alexander Potapenko <glider@google.com>, Andrey Konovalov <andreyknvl@gmail.com>, 
	Dmitry Vyukov <dvyukov@google.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Marco Elver <elver@google.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Chia-I Wu <olvaffe@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Ian Rickards <ian.rickards@arm.com>, Jann Horn <jannh@google.com>, 
	Jeff Vander Stoep <jeffv@google.com>, Jeff Xu <jeffxu@google.com>, Kees Cook <kees@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Collingbourne <peter@pcc.me.uk>, 
	=?UTF-8?Q?Pierre=2DCl=C3=A9ment_Tosi?= <ptosi@google.com>, 
	Ryan Roberts <ryan.roberts@arm.com>, Tomasz Figa <tfiga@chromium.org>, Will Deacon <will@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, 
	Miklos Szeredi <miklos@szeredi.hu>, Baoquan He <baoquan.he@linux.dev>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Allison Henderson <achender@kernel.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, linux-mm@kvack.org, kasan-dev@googlegroups.com, 
	linux-arm-kernel@lists.infradead.org, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, kexec@lists.infradead.org, netdev@vger.kernel.org, 
	linux-rdma@vger.kernel.org, rds-devel@oss.oracle.com, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable userspace page allocations also skip KASAN tagging on
> allocation and poisoning on free under CONFIG_KASAN_HW_TAGS.
>
> GFP_HIGHUSER_MOVABLE already skips KASAN because user pages do not hold
> kernel data structures and tagging every 16-byte MTE granule on
> allocation and free is expensive. GFP_HIGHUSER has the same contract and
> differs only in being non-movable, used mainly by DMA-BUF, DRM/GPU
> buffers, and non-movable HugeTLB.
>
> On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
> 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
> close) and improves an app-loading OpenGL benchmark by 15-23%.
>

The changelog describes this as a performance change, however for at least the
HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
false positive.

Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
mapped with PROT_MTE.
Anything that can be mapped with userspace tags shouldn't have
in-kernel KASAN tags,
otherwise it would lead to false positive.


> Callers that access GFP_HIGHUSER pages through kmap_local_page() or
> page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
> HW_TAGS checking on those pages. None of them store kernel structs
> there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.

I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
because userspace might use tags and has nothing to do with not storing kernel
structs there.

> Generic and SW_TAGS KASAN are unaffected.
>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---
>  include/linux/gfp_types.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/include/linux/gfp_types.h b/include/linux/gfp_types.h
> index c1331bf0b239..bb54c7abfb02 100644
> --- a/include/linux/gfp_types.h
> +++ b/include/linux/gfp_types.h
> @@ -376,8 +376,8 @@ enum {
>  #define GFP_USER	(__GFP_RECLAIM | __GFP_IO | __GFP_FS | __GFP_HARDWALL)
>  #define GFP_DMA		__GFP_DMA
>  #define GFP_DMA32	__GFP_DMA32
> -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
> -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
> +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>  #define GFP_TRANSHUGE_LIGHT	((GFP_HIGHUSER_MOVABLE | __GFP_COMP | \
>  			 __GFP_NOMEMALLOC | __GFP_NOWARN) & ~__GFP_RECLAIM)
>  #define GFP_TRANSHUGE	(GFP_TRANSHUGE_LIGHT | __GFP_DIRECT_RECLAIM)
>
> base-commit: d12eccbcb79a4fa35c3aa588eb79056af62eb859
> --
> 2.56.1.750.gf70dc682cf-goog
