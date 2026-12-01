Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796151357;
	b=zBb4GAJ6SJCmHbowvxbnbkioNVFytHTMSytk0iOgCCa0RRVsRCjHhNu0GD5rdTEJUwp6
	 BRdPnY0sSt2lwzUtPdzgMXju0j+dpGbysWlZqZhx6AKbHzHFHqe+9Tej76j0gSMUwtJ1Y
	 N2AfR1MCZAoxdUcajmHdlJyY5q7tpUpP/0TejlxuZknH8KW9LkXHBBd9bf+mhrajH/ch1
	 2Tqs3slSsOpuDXQklE7Z893Fll9tEV2Bq24g8/5z2pHVwsp1QAizxGVQBaZH9ITDaVBOr
	 oxQjxJWLS9ZaeuIwNyqgV65atfphTHU80ddCcP7HZi8IOmDsDiZR823622IcPu80sVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
	b=N4Il/mfbmBVRCk+6Nb5ERuIPd4nnnhadQ1GX9TqKnI1mMa3rs9ZPfJJjsDi0JoJB1p2q
	 6xEG8DriGqoeoDpRy48UqbaE1+oo2Gx/Ch0uffvXLfzCRZ8kDeo0L8rmoJIvnOa3AZxKm
	 mfT84L/xmI3ZJrzx963XfH9ZjSimTMrE345hKzg4mOrzIKFxgULtAcHd38hqQhW7MdB6j
	 CS/dcGW3WIEJpOQl/M6FK8Q/7ezkFMcrDh8IORysmCKYjE66zldn3B0WBVoACx0EBUiBo
	 vIEnlzrqpteEyUDx7cUZJzb4aH8kwkOZsEzp8uQmxbPu6EHxmTU7sTUOfaNqrKc9H4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7hAqk3W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDC2606A322
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CDC2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7hAqk3W
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-6dc6099b5f1so692968eaf.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:55:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796151356; cv=none;
        d=google.com; s=arc-20260327;
        b=fp0Ou5X0ZwepKILMgFQUPb/SBQfBftCP3jafg/TpGmHHbl1Xucnfh/r8C7937RAgax
         h+U2pSZa70vMIaG/HmWnfaPYTssPR96q9SCOHNK3DT/KB/cXgUeh1T4MaEu+KHQS6OpG
         GYiwaQmGrvNNy3kMRL1z70JnBEaqu6U4cKx4kn1RwS1GoYPnxQvXdsTmVeei+nNAyMGd
         +ut/GfSSWttK9vidSowTyNiXZr+lvXMbULSWqcky80VnaPaYp87pRGBAXLbx5TiRhzGT
         Sf/lkApsF/5I5iuJGTeQF5U2P8yqnezBdX4iuNy8hvxnQQlhzcFVzHsNe+BaSn4kV2O9
         E8IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        fh=PKY0Xuw93iF+egOG0X36BuzRCWRaJtsS0ctfgQ0VZWY=;
        b=meADjUdJe34pP3h3ztXVgNsj2qj3J//nutaPMkbLKilr5wnt719i0SGHB7w7VYfpCJ
         KfB5Pn660eqYGAZWoDbcPPwiBfxw7gLX7NM6lAHFABD4j2o7Me/P2zw+9DW1hgaOwcaR
         yol6mfZfCaYY+oCW244mpoQ8F2Bv6S+1mwL/aEyE1V+Lf3eq2aHpN7w13o1xRFmZUSW2
         lOVm9WDQ9oUCWIjOVbwY42Foxs0cZxybxNuWC6d/lJ2d9/B5qZ0bPusoYtQ6x70C7296
         3U9XSd3auOyBxo+3klI8XTlqNftLqzVhf1DX+pJQYZDgju82FJcsl/EVgU3Dp7DvuUyE
         ikKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796151356; x=1796756156; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=T7hAqk3W7e8zQVM10weiOwgHnsmJWCv0rNtvMAhE3ql9Md5BjgAEXca0+xkcGZippr
         oRR1GeV7mSvWK7tm8Q0r14ROyYptK500PAw8qNRB0TUoC6x9oJKIkJfu92VRqobnJee+
         /9f8aodJw/IwA7cbOf2O+fpybX+5QuI1J1gRhcOADQxT2BNO/sREYqS4Y/J54IlrEjnM
         drt2YwcKxrkKUuT+CLAki+O8Faz9NSsUoXsJikUyWbd6Nt0dp6gEDuU4jeGngUvmknLc
         0S3xjJJufAPTCaT+82S0GImrr12jU6KE238PEVfyZyfKFndSQQ2U97Mw9CFYp+iwJSI5
         e15g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796151356; x=1796756156;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pA6ztgqIo8rs19oURrpuJ4j4LecFZWeWFtehP6FpwW4=;
        b=le6E9hL8de8G62A6Pzy2ab8UQP9QVMm4x/4/SbK3RBtUdy5SVxH+EidFHlxuDoksKp
         e34UvNu7JotWueZgkfH8DZ6QCT73P+05x4al38Pl8BWjoZmPU+eJT7lFgCT+Qc4jARc6
         hjpm1xbIUvC7+9Bhmy3T9Vha/eVXu3nXnQUJyTOoAQZQoyvLpvnM6nTuu0bBHtTIO/GU
         av20d7wg2qC3dkgCicsb904kHAHGvoVk3p/H3ncokjBMHSNogPldkIjLFoxsZNwHSdex
         I75OJAdp/SSbzttqtkbXvLntavL8eUsgEmXhkybCIlQl0Tvl3f74dkolmOQHXIN5z3W6
         tRDw==
X-Forwarded-Encrypted: i=1; AL+hErFfAVKkvNaMXc3UOhBNAi77w8Z99R1G3WTpE6FECSomXnUlg889vvJBBQp9y9LpnhHXz18IRATGyvG5k4Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g3CWql6yMSg6sZD6vndRBpjq+MDYqBuJsJnhTZgb0I/YAf5u2
	IDGBLHZQIQyBxoRivGjBqaWOyMwMoHq/e953Q4vdPxmW4bA/3TjeevwMJuAVpzZG7grC4XZY4CW
	FH7fnSqDBIqwYzIhGQUCkzQGFMWb+vAs=
X-Gm-Gg: AZFdTZfawbpHONPYpmwxadGe1BEKOTWjMraQ78WAhwYqHyQKhHKEtiGZchuGCexNsi2
	DGR534anjW4LVN5zIsahkZ1g1bQ910zUolY3804QWZH4PBV51udWaKPRM5pUbgFImfG5lcHI3CN
	XTi36kJDKhmi4+n7mvmsS7QoUGB9+2SAed/O6ERDpJarayILyGvtaekcKzuU6kA3t1UZ5viVlKW
	igz5Q5IIVljhQCaIneEA+IXsDzV3sUF+89QU8ygjsvbdlW8/X2TvP+KJoZad/PnD59bPrjWC4li
	9IscQDMXfgVLoVyLIKpvuX0axBzKa62JNNKmTZiGrT1OF0P7pxT4C6/gB2HGLch/FNjmAXQ0xQi
	WpXQptA6doEWWP4aG2xoR3rvHqrV46WnPZcQ=
X-Received: by 2002:a05:6870:390c:b0:4ad:2118:4adb with SMTP id
 586e51a60fabf-4bc82489bbdmr54971669fac.4.1796151355939; Tue, 01 Dec 2026
 10:55:55 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 1 Dec 2026 12:55:54 -0600
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261124195455.164425-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 12:55:53 -0600
X-Gm-Features: Aa3M54q9-3Xh4QgXuX7ZJImq0amEEH8cY-yf3T-XQ_XORccaZ2OgjpCL5nxaaO4
Message-ID: <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>, David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, 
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

> On Tue, Nov 24, 2026 at 09:10:53AM +0100, David Hildenbrand (Arm) wrote:
>> On 11/23/26 04:31, Jeff Xu wrote:
>> > -#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
>> > -#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
>> > +#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
>>
>> Can we please add a big fat comment above GFP_HIGHUSER, explaining why we use
>> __GFP_SKIP_KASAN and which security impact this has?
>
> Sure, I'll add a comment above GFP_HIGHUSER in v3:
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. These pages are meant for userspace data (e.g. anonymous and page
>  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>  * and tagging every granule on allocation and free is expensive.

I think the comment should say that pages which user space
can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
is what guarantees it for these allocations.

>  *
>  * Security impact: under CONFIG_KASAN_HW_TAGS, these pages carry the
>  * match-all tag (0xff), so kernel accesses via page_address() or
>  * kmap_local_page() lose HW_TAGS out-of-bounds and use-after-free
>  * detection. Callers that store kernel data structures in these pages
>  * should not use GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff
