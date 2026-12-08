Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796771464;
	b=4cRI3K0IDrfG2kZ/iEKAGOKnbVoVxCiNGKBYF6D6JFMJty0jq+0LPHcW7qWiBfUL4fQF
	 pn87179x0eeopYlj79jcOuWZvtOq5DCvZvmLVojJCZnVZ501psuCpnCtFfY3uWeavT1uT
	 bBEi9gZ+ZBNLoZ/fKBOIdfYnLtpCoAne2jwcqTraz9ilP3EKo5ZLSo+J9QdoZCtW1A8tr
	 y/PRKmEnUbA5jOJJCmLG9TSSgLz/qV2Atp0wal7Yrewfg1H+xGWvrXwHJMFvXygaQhMMg
	 2JQ1xFNqRVBch3BxgvVKDax8V+D1O0Nc9zXkKtOzP4ubPr0MCwxxcawGy8r6Q103cww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
	b=EWiFyw0Lb4lPW2tsiOPblgxFN/d+3JQ8oxHTth+c3WnMXB8JcdnALMGLSIHJaQKc0c9t
	 yh5Y2tab/7iF1G92ATy4CqV2jyxwxZnBUPkLGng52AO4WZovnK2nDZxqelz5V9oi5w4lV
	 tea5EJAKNhNeLvPV0Tq2QeKPhBwyx4f6ZS7cpPEHH5rVvFO1//8nTf7SR6xpyJmIrZdq/
	 Ht1hqM9AAe6IQDOV/rPifG3286r8aebmz4hQcDINNyFp4zk44/Q6kW5twGwHQ5wxNZbE3
	 /tSU38B7GgVlXo+oT+JHimVwqY8kejttjFdgGJrGqnGc4Wd9/pc5oN4lXB4ScPHOLwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwwn2M86;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB29E606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB29E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwwn2M86
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67a70230712so45882d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:11:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771463; cv=none;
        d=google.com; s=arc-20260327;
        b=Z9SLrmd73s7VvP6WrIeV+fAEXodClmdNDmJs4z+voO5xWZ1VjLD5bKVgtrwk/sDBtJ
         fsgD41m6VQcWaPERJJTNOGufX0Rcct41tYyTi7t9nbBHZqLhnXcyIlMBTNh6/eTkKdbL
         eOWdsqpV7WgO8OyFOhqpS+z+MW8cMWYFKGoAeD9TBPU8fetP+he3+Zu6UDcAK4yn6Zsi
         aTI764ldLVF3PHp5pRat2Rd30QeQ5pFf2t1lj2oFlUafetWfzsLG9V8FmJiyFM3jVIJP
         Aah1UO3eyRBFrNVKO33WU6zi1rstES9W1cbfxzfpfDrLzRQWzmjpfa9kTCZSv75JZZ16
         Hj3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        fh=n8JFGBWuwU9N6g9mzr8JAYH1BCRWS/JvZBUG6+hHMtk=;
        b=S7GbUzjFu3fZ2AkhN48A76w8oukbJ1Iq+7vmnZ4koypw5FBgF3t7c61cY9inr3Qpzl
         NKrXBF+Mu7+yEp719rZ7bb2d/tRGoavmGS1S3EkkrszcADoeiAHv2DQr9qoZYFxAP2JL
         lPSfpkp19PHfNqcaUaTAgb3+Xt/ndXzX5K+t3hxjiqyzZkKu3o4QDSmabh5aOeefL8ge
         BXUGFrRIP8l5fg1L5+rOCvIPEK39JfLe9JfsomEPvpVAYhFh3VIFt6hXN8uP2iRiePJE
         na/YqI7hkOvOix2SNOL1oY5JbiHHGhvVRep5JEvVcA/TWT0/NI6chpdqS3W+XAk4+vgz
         jedw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771463; x=1797376263; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=bwwn2M86vSDCvQh/3jE/+M7LWr9EEZlolExBtSE+1Xx43mqtdMHhPKcudBx1I3qWEI
         LwzjbGcnkf65MDvmdglil5/Qs5enUXZlq63NrpwxyKNJVlNvj+l5fMfqS8d8YQs7GuGy
         a9JHoV1WeQzn3hAkvSIkyC181S+IMSe+jY8N4iBSEXxR/RhL/vzP5sY3o4hyyLN8aHkC
         qYPeUiuA49Pp675zfKB+sJZVNHoCNtU7of5lydd6C4isQKOcgU0CnYNsP/OvCm9qdRb4
         2UmThBlmlDD16AKOhHMqtjz4XnpslisxS40V5P9d9z24hhm/Imf3W3cdPMusk2IB/7ub
         NJHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771463; x=1797376263;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mxNkO+ehNvCl7W9ibxX0iFluDU11pP6GoTDdjydIfI=;
        b=J3Pzku6ZYcgHgTWJ5M+BrJ88uNd/OOmqvjN6ekNt8JpsIpWDGDQZEr331lQl7SjLWg
         sByoNlAAVXYSgDo4JoxP7FoU/+QZqMF7kNoX6zfuPqmAvkt6mE1g/grQMMEvMT5NR+OD
         RaMZjam8pChLS18iXrkrkxYpXUkjd28LNDOI7hyUDWBHGru66BWLhUh/cIx/wUkV94on
         smhlOnZbewUKuAEisJlgOVyk6H7n7GnqOjW8TgDfd3rqkI82MlVVwmi4//lVg+kxamA/
         +pSqzgmKtso4UKW0W0JhT6zJGL9PBP5KL0QWJzCxpDrtBtKhxay2ZsAntDWpGsEv6nsy
         VXFw==
X-Forwarded-Encrypted: i=1; AL+hErHXeHn0DMpH6Jej9LHWK6Sne+qGuaS/4j1pEg48JqpYaZLlTLCa1yyikDiQkciM09flK9bbAIbK8ixXaQE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHArZEHv2FiAqCtmZxbpvCBJ25ctYC/FOMabcmfy3GMe99nrpeY
	0rUkwv4T0t9bnmvPf6D2PWwNWN8RbfptvpoGfFbvRRGXzeQ7yfuUcck4SW9lriFflJE8njaqVPF
	Uz4O5SE6GyAJysWVHDPYspLGNJP3jewo=
X-Gm-Gg: AZFdTZeSugCI0Ky8XPy0jfwjDIkYs1gVOeCpwzXoKTDarpF63DRp12SChnxVF4ZyMUN
	ize0aKwyQjxML/C2N1rWfLyYBF84lPK80jz96qQGZaMZgYZcMToYMkmWw04Vh0V8wW4EihPkUTn
	Z7XX7w3/vfzDBEcF91z12/wdJK7P6bNU+1FRCpsvjs2+VESztAUzvU1DnVM6cCiAHPlur3XkOs+
	lyyq97+9Yj/CLRAjiIs5ySzO1jX1Gu/vFCe2svET5OZDqmq+/NQHQWuaSpcDF+ZCZEZtSunjar/
	KtT0YduT3m9YTo5ieIdTcLUfkwwFJjdmZdlNMiF8nx4DnJXGwFgv421xnBuU8z0pvj5zOWZqHII
	JSJ0iWFAJBCZrzpYbjMVIfv04IBqi317ey2DK
X-Received: by 2002:a05:690e:1389:b0:67d:b1bf:c41a with SMTP id
 956f58d0204a3-6802da88a6fmr652754d50.3.1796771462871; Tue, 08 Dec 2026
 15:11:02 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:11:01 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191131.329097-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <CAPAsAGyQ8K3vkx+zPewKguYFwFcYc=iqri9ehtHowfGiKPoyqw@mail.gmail.com> <20261203191131.329097-1-jeffxu@chromium.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:11:01 -0800
X-Gm-Features: Aa3M54rfVO0mWUrlSnRprW3KC0qCsK2Vg0fBzCWBJxV3znL3p5bdPwnKkgTBaho
Message-ID: <CAPAsAGy_yvpv2+qZw6ezV4f95b-JdrcbW51=hHRe17+UBTOq5g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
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

> On Tue, Dec 01, 2026 at 12:33:56PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > On an Armv9.2-A device (6.12 kernel, kasan.mode=sync), this reduces
>> > 32 MB /dev/dma_heap/system alloc+free latency by ~80% (~59% alloc, ~98%
>> > close) and improves an app-loading OpenGL benchmark by 15-23%.
>> >
>>
>> The changelog describes this as a performance change, however for at least the
>> HugeTLB allocated with GFP_HIGHUSER case this looks like a fix for a
>> false positive.
>>
>> Since the 25c17c4b55de ("hugetlb: arm64: add mte support") can be
>> mapped with PROT_MTE.
>> Anything that can be mapped with userspace tags shouldn't have
>> in-kernel KASAN tags,
>> otherwise it would lead to false positive.
>
> Good catch, I agree with you. I'll update the commit message in v3 to
> describe this PROT_MTE false positive fix (referencing 25c17c4b55de)
> alongside the DMA-BUF/GPU performance numbers.
>
> Should I also add Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
> for stable backporting?
>

Yes please, add CC stable and add Fixes tag.

>> > Callers that access GFP_HIGHUSER pages through kmap_local_page() or
>> > page_address() (such as ramfs, pipe/FUSE buffers, kexec, and RDS) lose
>> > HW_TAGS checking on those pages. None of them store kernel structs
>> > there; this matches the trade-off already made for GFP_HIGHUSER_MOVABLE.
>>
>> I think the main reason GFP_HIGHUSER_MOVABLE skips KASAN tags today is that is
>> because userspace might use tags and has nothing to do with not storing kernel
>> structs there.
>
> Fair point. I'll reword the commit message in v3 so the PROT_MTE
> requirement is stated as the main reason, with the per-granule tagging
> overhead as the additional performance benefit.
>
> Thanks,
> Jeff
