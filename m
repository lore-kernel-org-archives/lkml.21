Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796771906;
	b=UabtUiw7tOB1ORMEDSseGYcwL+VfNAi3phIaLM89E0juRjCH2hILTfH0XwklHV7o7LhX
	 kcmBp8nqAdCNbgsoQQCuM+Xn8Cd7Fpk7pCxWq1eDR67CII8+EQInQfxgr7sknHUhIX98R
	 aKfTyBSwsA0Yc7I90Gop8i0SeVQuT+fSDKougZUaRhTffKdWOAknqKSUot6Sv7kgEdwQu
	 noOpyLY0AAp92Myr4FKegNej8gbBL4uRvfSujlgvBXlKE3abKwSRlMtyY76MhIcpmFhkM
	 EZwwQT05grOWUIZY8COyv+PKP7jn2T9HdAxbhtklFYHfrYcoHYDb3DhjB8dUqvcDiVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
	b=FILPgW5tzQHh2vLqYwABaE/LKm59yojVaEVSQzXk1t7eR4fSXjICcEj/Nzs9EQaVo1Ij
	 DD6l1di3wwR3Q9Y9PMgf2bDghXyXBSlfDf5MhyV2oh2APKBCLmsM62B6yDTEnmW/DD+Wb
	 VJQe9JnEs+zK97WqsKIyq4da6HIfeedzEaEllf3KT1xjJqdDhrlkal/EDr8fMZXFblGVj
	 S422delh2PeKv+bgCT3JExNBxgsUTCsYJ5IWxSjrYwWpqXkiFsRVeEeaMOohvs1J1cPS8
	 af7NxGRlVzlQ7OmdULzKopi3da1cgTPkqLUfkW+cNcaRpiYhB7M4EznHl4f1pYVi8tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOQJSXXP;
	arc=fail smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9903606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:18:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9903606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bOQJSXXP
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67da2dd63ebso54929d50.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:18:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796771905; cv=none;
        d=google.com; s=arc-20260327;
        b=DFBv/5n7DsJDt5/qgVhIsaZMP0aOQlYcJgJUQM6ngE/NiZ9asGyND3en6YvT08XiBm
         HQhBsElPodVhF7ZUdMmzimiNANsE4zK+3pROKJQnrtisgzRFZCpWpKDJFZyPF2YPimKX
         eNByctMubaP2DcyV5m1MmPsfJ+o+pajFanp77QFkCk+94/diqJnX0QRp6eDX+jfwZGtf
         q8CZa0Q0X2FLXpjx0wmW/Ef29xREKjvtbrW2kCV0dWa+Y6agYp2rhdvYbENd8kpFmJSu
         kjYN5n4eYWUAL2r10L8XOKuNKuhJp+PIhayGbzH/pWsixkuXy8IZm2+B/MpiemBH1OMo
         TECA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        fh=4XHF+TTK3M5V0bnpH410ZBAG3pMYZoZFviY71xX1uPA=;
        b=BtUgzdl312HRwxeQ9AoKT6hKCMBJZSjbwYV7GAYY9giisVjc4SVB5i5AoA4A2oOIEj
         uM0I84xjD2pHOdDppZSh1lKh5JbftFEvqbRTFCE9pH4tDLdEO76I5rS/v4B1iRZ2O+dY
         5POXaePq3JIc+/q7CzjX9a4IPdeWHBKXjAP1ekYV2ZVfdc/Aeexnta1onOEv+GJDuJgf
         KTf2nhmWhV9O0oyBGV3Juidix2LJfgTKw9C9np/TsRPiUFnlqZ5U6oi9WupRZBMZ/JUF
         C5/2C3npEWIxqDl6MFEV1DVpGOgGMBhxhueea6vbSjVsYc5a6RZZ2I5UAE1kHCkhWnYn
         Aldg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796771905; x=1797376705; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=bOQJSXXPumQANtXyBB2VUPsE4sCnISkFr4bZdqpvCC3ekKfrM1grShGrA1EhQB9/P7
         oaM9yDvMaQyDHRUrLfCCPbqvNfVnhzb0Oy3ixseHk0/VyPpBQEeGggqYctszKQhoVclr
         qL4AFmmlz6YhB7ryi+DSAPd7H/uJ3B5Ss2w2nxYpCbpgEtfWA/U3+dSlH+hy5liLbkzW
         Ryf5JQmNYQzrT5xfE6GX60mwV7IrZAGL2LTQntVqpvTAExLaDkapiWCD+uEJEicSP0w6
         KGIV/OYd+KY07u1Jj9n/E6WQODGLMXbZtgNnXwBUPyolXSAMdLCPlDDaCZRuzPWK3YFK
         OMBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771905; x=1797376705;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0h+Zez4NzbdhfZC5aaYAdXwbANk7YA7FyIaVnUzh32U=;
        b=njkjjdluDRChq27oSDv0myGrgOcgxLFf/BEppTRkHESn7XdLYIaWu1QR9WQxAo6cDi
         hkH/5uDHUwvVaahqSjWKqqbj07wJkNXJX6EVXgD3K604bFG4LbV0dRNJUIt+w0ehFz28
         sJMcw6f+hTtYzK72B3+gVL/WBSgg/5tfX4und2DNZLrPjuTjSjVvPOLHhM7uwmfHCo0a
         TvVeJdNgc3+q8S5TY8I3ssQAR50c+cgIMseqCdERhsUdf7LIpCISi3HK2V9MI6GiVi7e
         cfU5PkTT+kY+7WK6AI5/VDjPOWhlKXGi3CcATdUE0lnJGEu0rEKDhW6rTa39FYqj2g28
         RjFg==
X-Forwarded-Encrypted: i=1; AL+hErFh67QU7bQFvMoB/OI1UaWWnq7H1aPvd4zjRxrRX3NDGygSBqiEpqHBO7pmGwcJAQOCyU1L4Ud3h4LX/8w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHP26+TXjwZii+IvaYYjtdZX1qkFzck6YgsbO+scuPTcLkpoF82
	JxpSVkMSHlOB/XQeZ1B01FBPkBiWulf9XAJesbqjOUImh4xGVo4hqZ/8Odzi1aNAatDR38zvMB6
	2ASJZEOqyU8kRl3TdhnJ86KIdBZUPhLo=
X-Gm-Gg: AZFdTZeI4dQulPgsLCRUWTCIeIpOOhKfQQBea5jFlrJdm8CbIQgonWZyELVo4UHrIbK
	TNARPq19UK9GSfUmsyTHDYSZFyg18Jo6N/2GQzv7RKvlrLPnpABCRZu/uDtEUxR6lmSMP2iMwN1
	dE7M/klBoCprRsZZ4MbFBX1DSXfHHR+msvC0UC4A4W2b8gzk3EhlYNrzpn1w5QtlZ8XygLoWmWT
	PDRzhDwtnvYRYXkjiLnZ3DbdVkjmsGFm3HotVuMhDR4bOO9Z1uxZ24L1Q00TubHpWX2ColwWDG8
	PziQFdIB+vJeIWDDEQAsommjv2Qbmw9E53E3SeLsAC792pCd/awinTPAVFS6fZfiAfSaa8RP/d5
	YDoNz/R7NDgiuZHU447ELaTNI4EvcakCNiic3
X-Received: by 2002:a05:690e:1186:b0:67c:f0d:82e1 with SMTP id
 956f58d0204a3-6802d96dd96mr588522d50.2.1796771904935; Tue, 08 Dec 2026
 15:18:24 -0800 (PST)
Received: from 95991385052 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 8 Dec 2026 15:18:23 -0800
From: Andrey Ryabinin <ryabinin.a.a@gmail.com>
In-Reply-To: <20261203191148.331955-1-jeffxu@chromium.org>
References: <20261123033111.2349160-1-jeffxu@chromium.org> <20261123033111.2349160-2-jeffxu@chromium.org>
 <7ed1f755-5759-4b5b-ae00-a814f16b7903@kernel.org> <20261124195455.164425-1-jeffxu@chromium.org>
 <CAPAsAGwQ7n1jDjtpfwNsphmBGs349XuQKbu+WQ2V4VUcM7ae5A@mail.gmail.com> <20261203191148.331955-1-jeffxu@chromium.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 8 Dec 2026 15:18:23 -0800
X-Gm-Features: Aa3M54rgXZqU3r1vnCrzkbIXyTbw1_U3lJQuBL0evADN8uNMTIFPgVuqEJZMkK8
Message-ID: <CAPAsAGym1iLFMyBw=RMvdTOa3qUYrf9spYB=1uvL+LUHa9PT2A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
To: Jeff Xu <jeffxu@chromium.org>
Cc: David Hildenbrand <david@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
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

> On Tue, Dec 01, 2026 at 12:55:53PM -0600, Andrey Ryabinin wrote:
>> Jeff Xu <jeffxu@chromium.org> writes:
>>
>> > /*
>> >  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>> >  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>> >  * free. These pages are meant for userspace data (e.g. anonymous and page
>> >  * cache pages, DMA-BUF, GPU/DRM buffers) rather than kernel data structures,
>> >  * and tagging every granule on allocation and free is expensive.
>>
>> I think the comment should say that pages which user space
>> can map with PROT_MTE must not have a KASAN tag, and that __GFP_SKIP_KASAN
>> is what guarantees it for these allocations.
>
> Makes sense. How does this updated comment look for v3?
>
> /*
>  * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
>  * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
>  * free. Pages that userspace can map with PROT_MTE (such as anonymous,
>  * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
>  * otherwise userspace tags will mismatch page->flags and cause KASAN false
>  * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
>  * allocations. Skipping tagging also avoids expensive per-granule MTE
>  * tagging on large userspace buffers (e.g. DMA-BUF and GPU/DRM buffers).

I'm not sure that the last sentence here is needed. It's rather obvious that
without KASAN it's faster. Otherwise looks good to me.

>  * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
>  * pages via page_address() or kmap_local_page() use the match-all tag
>  * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
>  * Callers that store kernel data structures in these pages should not use
>  * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
>  */
>
> Thanks,
> Jeff
