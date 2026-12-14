Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797274578;
	b=Owr96kjwoTvm2eCb5WFq8r0zN9OgkhJ+Fi9WnhvC6sImFOylW8tIwgL3/W9PRFM4nGIR
	 aquoPrhKo6W/avaCxPVf4ASsZVqwbyDKANDhd3CSkqYRx6+RqYNv/lN1QqHW313Vp9arB
	 gCuKw/7mYua0MkF2O3aDyrYfloYVk1KoagriQ4gmsmquJclF+SYGbaBb/45dogxwMc/bw
	 DvrfLyi+kGaOh2lri4HGN5MOrhWsehPksHM7Pa84XI+GJTn7PWB6KawBPHmEEHUBl2E7A
	 1DIenEORwIvpS59vEGPU2XTjLOSraOin4vbbLk8gTBLxA9vFnGjyGFZlnIQxZc9568Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
	b=rpPdURRYB4b0Tu6gto4V8T+45B9LoRUEhxxel0CL5rzpnEEnh0quH81dSVWGFfo7GjTY
	 MzBDB3snsCnkNsYJRb5BDJFf+rkyA2WaO3CREC1byADjHo8keCwgU9XfiGGDVUp1Jhd2Y
	 YZjOAkNXRXCko49R/fWETdr6multEOcqPgguxpIXc1EO6zZPFRU5lD4Xa2k9b0TS1CGwQ
	 6NW6J2N/6a4D+2lYVdDlXhCzKWgdjgN3nj9s/qefWNrthxQ+swYC51iLUtwuT4V2/MHeS
	 ouimHlLZLZ5kjnbfMgMCv+BBGRYRDnAe1/uqNjm7/6w6AF9/bLidQctQixBuDfzw/kQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PkXEbNt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63129606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:56:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63129606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PkXEbNt
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67e4466bd5aso511244d50.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:56:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797274576; cv=none;
        d=google.com; s=arc-20260327;
        b=XnHYCv6XheHUoNqGAuiHWS7jsLiqlv3r9q1UJy1q1vxNIeCWtinRrL/r6LFV1dySN8
         uzALzIaa0oI7Po1LZAeKMNzyKuoaln1EHc+Owo5BMfaBu6+PP/oW4ERqThw0MTW7dX9k
         kKsKwmsFQ8bM728Q+PZq0Vmb1d5wUuOMYo1CxMX7CLaeBXUJy11ySffuXe9xyiGICGRu
         Lrtbu00m9ngJ+dJDRRHJK749AwO74ZFod5g2fIk6/z1GFMvXN1MsJa1WHWPZ5ryu9I6C
         Wq3oNVfDl9pCyJzIE7RjuAg8yGofYq1hFQBisuPR8srDS49gbCpx1pKAbb5/y9Ctx7v5
         R/ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        fh=y0UYjV0pghHbv7egUoWSuckUYAMDx6EdENAlncTYnmg=;
        b=VJByEuRRmfftAbxy+yIyAhfLrM65w3CrZLRLhyUI/tYeD5pk6R17iRm8ZsDjC+icke
         ZJpU5K96UfbF3LCEaL8NUzSWFzNDbLJcI9LXeqRTV1JG7JCLYF6+8XoaZtG6rpPYjVga
         t8qDCm4Plo9nJHYmVa/4uC7WXxSK6PHntjFLRwQtIf04BSq/3Fa6b2vpjwLLv3QFBvEf
         3wVsQwtNtFJF6MIZ7VgXR2cVAj7JBZiv9Fe+chvGlI+NtjXbHUVqHj7i9tYS8QPWX19o
         qP/8bXyL6py5C5hP+T83HAlP74Coru8VoHhjj0wlDFBLLMnh3gnMmZLKLXZN0lOCoycO
         gRQQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797274576; x=1797879376; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=0PkXEbNtxnKpCYi2d5tPCF+J0D6KlQkE1wB727U94EoDUn4evhKMVbeERAv7TGF+WN
         2RI+6haUoFxWi2VaAlgQzxwZnNWgyiCvicBJvi4oQBWrKsR+cmSNcGHNZ+NJ5NwvMZsI
         RY++3j3zK+1LriwIPTF+QlTO4bdpyPQmCuEP/L4oNpTOZoLHO9b1olQ5MXnmxGGlKi/J
         W7l9CPHnLNrCYGjl4wLXwoQNkV2N2PbLo+NteosfaHIF97XA0e7RHH23Y4r+9x0VMKcR
         Ii61NNIdZ2FtrPvxkyKVVRE+RrUoYOLseQ99ZsSlwEgXKBcIog6fedmVP6vTM3FGlFag
         ucfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797274576; x=1797879376;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=00DVMcBfCdgEqvJ73h4cr8yRuGLk08Fx5twNKXhdyWM=;
        b=h1xb5cIT1uKy2l2f85GITubYJYFUE9/j7kPO18GMBt1lpRS7K9KZG7b48RQpzc+b7H
         JDZrmZ8kR3qx3NTi3+vc0e5OZJOnkbvFVB/eGxuw33EkjKws0sji5cR8KRLTFydRwQhn
         GWw1WJHku6PIQjknN1dNvg1TI80H7dkqfpXatqvvte3JpdJmIzY4UQrtaX1NhXZkkOpp
         IIGYfbQ+0mWL7s8dX3+mpO1XD//L0McG+0mIuKpaQrnAEi4Qey++VyEJnnkFTYurNAMO
         K6hGrGLAZyFxq8Kz4AqFqYWafNnZTHBpebmhsvXwYODFlm9bHxSJpzWByGm6MTARfwDp
         QUtA==
X-Forwarded-Encrypted: i=1; AL+hErFkOSwY84tUZJm+o7X2czG0FUrqpOrzDeRWGV+I41uxo+zVCvQaPlrSyMYE4+WXLeSReprrXwkUCKAVc3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9fq0oyA866YqXfo/1vsK7Ya01wgH5ozAOzChXGp8tIQmL0XUp
	pYrrLQmrlRCJS3GrQnSvF1IixZ/ANEHcDzLvCjRwuwtSKm4DQSQ1EWdx7e0ezfyA66I8j65qXdl
	KCcu03XluQk3Bi6MTJITT8A6gi5vAJy0=
X-Gm-Gg: AZFdTZfszV/HzYIZkESVb2aGNi6Xr7tTPTa5R2Nk6AtXMFR/FJhdStSy/87Oaa6YJm+
	2wJntDIK4zNHDmvKVxBN69uN1q2etigD7bDR9W9UXDuoAf8fuMJFH1M+Y/S+6HWSilVYUBefLsT
	zcM9hiFyCYJxHFJsZGeCyD8Q6G9Zoy6t99CnkRM5vL3KGOLmQ9Rxi7mBeiJjeaJaKgcUecZnhvi
	rYFPlzGZxJ1+KwF/Tq7LhCAgb9bOsYgn8Sru4y75KjJEy8G2aV/t11tOVfqyWte32HsvEbMF8Ys
	XQi/8EfhwhlApu5hytZOEDyqi/LfdBu8tV32nlbtqseRt+8SCZ11S1P0YbpiV5pl4tzLA6jTtnU
	mKPZEW+1FRO+qyaQNxSxefGJLIuJpta3YdolqrrzkIRhoistPXb+Evn80
X-Received: by 2002:a05:690e:12cd:b0:67d:a798:40af with SMTP id
 956f58d0204a3-6805e8e2d7bmr7642148d50.4.1797274576460; Mon, 14 Dec 2026
 10:56:16 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 10:56:15 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261211002027.1385448-2-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org> <20261211002027.1385448-2-jeffxu@chromium.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 10:56:15 -0800
X-Gm-Features: Aa3M54pmmB64jaw7QtmlDkni1TNsxGezhpAc15IBuPKS9tP0HRr4SAGS6zLVZco
Message-ID: <CAPAsAGzhyOjUVRqAOCs3tB=+LKY3NVt8jD1KQ5UnKEF4jSY0Cg@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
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
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Jeff Xu <jeffxu@chromium.org> writes:

> Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
> non-movable user pages also skip tagging on allocation and poisoning on
> free under CONFIG_KASAN_HW_TAGS.
>
> Pages that userspace can map with PROT_MTE must not carry an in-kernel
> KASAN tag. Otherwise, tags cleared or written for userspace mismatch
> page->flags and trigger false positives when the kernel accesses the
> page through page_address().
>
> GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
> paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
> add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
> htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
> (runtime gigantic hugepages by default, or any buddy hugepage when
> CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
> false positives, as well as the same mismatch on GFP_HIGHUSER shmem
> mappings.
>
> This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
> allocations by skipping per-granule tagging and poisoning. On an
> Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
> /dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
> close), and an app-loading OpenGL benchmark improves by 15-23%.
>
> Trade-off: callers that access GFP_HIGHUSER pages through
> kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
> kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
> structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
> Generic and SW_TAGS KASAN are unaffected.
>
> Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> Cc: stable@vger.kernel.org
> Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
> Signed-off-by: Jeff Xu <jeffxu@chromium.org>
> ---

Reviewed-by: Andrey Ryabinin <ryabinin.a.a@gmail.com>
