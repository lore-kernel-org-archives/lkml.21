Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592909;
	b=CBeKQ1pTfWxFvJ6p5yl0p3dfuysucNspGvkvrCxEBC1N5a6YLitEGST+pDrHeLWWBk/J
	 30L/TszJak4zVnBEDj8fuKUTBFzV5ZieV3OOvDLVwD0lctkglI8GN+xkcrwMN7RhXYDBY
	 f4nYVnOjHsmTk4mCQtjSmFW5B0p56wGSpD9yIKcnZdBQlT74Moj54rxVgVcwwwYsrD1Ne
	 cG2R/aMuJiuI6+A2gWxGvpM2u4q1FxbAzHUmUwnnIak8n0aXGvybk1O0zsSkvp9ejlfyR
	 iDIP0EezgyufDRGXPcfaSgay3Rc0mJtdrxlTUjtk9bsI4iC43rJxwanK0ixCGgGlG3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592909;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=Tz/pxdF6f02ovOa73BaYYCRLeD9BZ0tloHvPQYWNUK0=;
	b=sFd1gBGOffxpqBgBYTJv+O4YhW73KZOBlPg4Vb43KG6+q/ddxcH/JTCOZYE9IxksVxj9
	 WTWxViT1PlMnpElfB2SdiFvBdyM4QHEqSeySJJwQu5dnSNm/tlbggtJxhKt7D6eWec0S4
	 1DteUN9YlYOdqyIlHxdGHmJ+IL+Xd0dRSkbIYIIttw3097IOdU7p44YQnReWf1XW4Mqpg
	 evbGrj06j08Mw8WoO3GLuBXIfA8L9+2uwaAN1EZdN3ali3KjEMuc/PHltTwfj6XYsZGBT
	 GMYc6ohWy6Z6sTJs4L4AfKfll+rscq9zcbcajxJDAPOyZm1tsrMBAfU/h3Vgl7NthIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rRwzBPNL;
	arc=none smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A3E606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=rRwzBPNL
Received: by mail-yx2-f5.google.com with SMTP id 00721157ae682-8b4c97d6130so6699137b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796592908; x=1797197708; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Tz/pxdF6f02ovOa73BaYYCRLeD9BZ0tloHvPQYWNUK0=;
        b=rRwzBPNLmRRQ1IcJzie9t7NnMn4BODpoY1bOGAhPQrVuSrU4tddrrbENk0kKZTxZgN
         7tFhDl+f1CW+miw9kOfE/uiygQ4b0+wYLgDo6GwvFZi0NYk92BQD6sZo3v46KHibeLKZ
         2zojvCbpWk6WdlZQFon8jYzXCwD2Uu/PwVZbE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592908; x=1797197708;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Tz/pxdF6f02ovOa73BaYYCRLeD9BZ0tloHvPQYWNUK0=;
        b=U84OIKd71Ey21BPIt1WjNdu/EUciC//YBLNY9IN9BklGky/3zfwnLjk23wy3rTFf11
         AQe/vkUwmE+ESpXQ4nyMqR/PjBZ1mqFDefP14EyRx5bx2H3Oue4LrhSjtAhGY3wSXkSk
         5gkLElzERLnPoYHIa9eDP5NC3ZBFhHeLH4SYexz1gfUo8FUmgtZWqCZWiliANo2DmkpT
         JpVWcG9h0HczprYsk9AR1aFJrCD58FBU489ryess8FnufyxqezocAJ5Mm9r7R14mwIZU
         gGkIG0dLgb/Cao9OK12mRpaUzUp1xmeMFvxextw9vgXF8BsjmILxE6HRg9zqbfpg4521
         bpEQ==
X-Forwarded-Encrypted: i=1; AL+hErErzlej2h3WcHDtqRPqLcqELvgk8SQP2Rjvs4lMd/XX99FFKs0DguTSmcFrp8Kac8GXamig38KSpCubd9Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4knzePGGKkDOseXVCeEOTu9UBf6X5XUWYKbBKoxbBBpP3BB5T
	vHQ8thpTUsDF8oqFkmqGxxqSHDLJ3IY6tF/8tx0BEZ/usETX4SKawQFZPD9UcVvg3P8=
X-Gm-Gg: AZFdTZcVnwKJx2FNAxn0Uv1duEAM8+Wwlnz49rxDA0TzppgJbwsHRLuBb9co5z4LEK1
	kFW9A9DA9821+tO9ocifaCBezhaAV9t29RBubslRTFzfRHxuMi/iz/Yf7TdsTQZ0ib5vYqroLFl
	mDwxZxT0Tff60YfG6A/lBaqaYJmWiyjzHwd2qu3rcSF30brb2Wn6OMKQRrb2uZo4YLBCzudbkcf
	IGivSdVhF4QBSZKLlUmOM4xyKCIIVye4OMHlGqcKpLVGyOotWCLelmDlRuxdPyxRPX7lohABrlg
	Gf/fY8N0cXxJL5zsc46AcB/10iBqlOfKGU7kNCVDkVv7Gp9HkJBdIrLpUx5hBdz5ilJ/QU9Qhmk
	rUEvst8jNW+m6TeL3ILorp72eJPLsxBvCfcup8gOx+3CMLdGcsvmx+S3pIlZWDvKf3vstFcdIUW
	auKe0Rlvbwume943cAbdjDcNaXl6kasACGakhSVAN1Lttx7XWAtch2DgckPAhfT65yyk9zfkgp9
	cOyW5TpyQto9F/i0TKbz6G0kBuQvZwNYRxLLm3yrdrMyeN+hBH1eiyh8H2EI7+uKELKolfCE52T
	cLoJPtcFExAFbNMRFygLK+v1vDgN/v8jdgTeb6ulBdqCgV2mOsmlHQgJJOqEPdcqBwlFsEzG1dM
	5lV+moA9yGrlTgFRWmqN80B1pS0bZZupup948c3A42tt4a5/b127spzRjMDMXOM3xwixvMt/CFi
	butl5lirLWDvQux8//wlJoVwqLDqR991OxfRRA5hvk5uHijtff1YBmtfXdmnqbpVipePcZQZV1V
	r0QSybtx2OzGJpLaWFs/To=
X-Received: by 2002:a05:690c:c:b0:8b5:6b8d:13fa with SMTP id 00721157ae682-8b660dc6a7fmr27520487b3.63.1796592907679;
        Sun, 06 Dec 2026 13:35:07 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b6f6990b16sm21009807b3.35.2026.12.06.13.35.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:35:06 -0800 (PST)
Date: Sun, 06 Dec 2026 13:35:03 -0800
Message-ID: <cover.1796592593.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [RFC PATCH 0/3] kho: exclude hugetlb_cma areas from bootmem size
	calculation
To: Mike Rapoport <rppt@kernel.org>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Pasha Tatashin <pasha.tatashin@soleen.com>,
    Pratyush Yadav <pratyush@kernel.org>,
    Alexander Graf <graf@amazon.com>,
    kexec@lists.infradead.org,
    Muchun Song <muchun.song@linux.dev>,
    Oscar Salvador <osalvador@suse.de>,
    Frank van der Linden <fvdl@google.com>,
    Tarun Sahu <tarunsahu@google.com>,
    Samiullah Khawaja <skhawaja@google.com>,
    Suseendran Bhaskaran <suseendranb@google.com>,
    Changyuan Lyu <changyuanl@google.com>,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

(Suseendran, if you'd prefer not to be credited for patch 1 or would like
to resend it yourself, please let me know.)

KHO sizes bootmem from what the kernel has allocated from memblock.
Importantly right now hugetlb_cma areas count towards that. With "kho: fix
bootmem sizing" from linux-next, every GiB of hugetlb_cma adds 2 GiB of
bootmem, which can only be used for movable allocations. In Meta production
the hosts we want KHO on all boot with hugetlb_cma=6G or more, and on such
hosts that is about 12 GiB of bootmem.

Boot time HugeTLB pages has had similar issues until fdd843f2be1a ("kho:
exclude hugetlb memory from scratch size calculation"), and this does
materially the same for hugetlb_cma. Patch 2 adds
memblock_phys_alloc_hugetlb(), which takes an alignment and a range and
returns a physical address, with memblock_alloc_hugetlb() as a wrapper
around it. Patch 3 makes CMA allocate the hugetlb_cma area with it. KHO
already subtracts such memory, so the end result is that the next kernel's
area stays out of bootmem.

Patch 1 is a partial extraction of Suseendran's patch [0] which is needed
by the rest of the series. It is needed because, after a KHO kexec, the
multi-range fallback can build the area over preserved memory, and with
patch 3 more next kernels get to that fallback. The 4G part of his patch
was fixed separately in mm-new [1].

This is based on mm-new for "mm/cma: simplify
cma_declare_contiguous_multi()". The numbers in patch 3 are with the
liveupdate tree's next branch merged in, since they need "kho: fix bootmem
sizing".

[0]: https://lore.kernel.org/r/20261202001946.1226273-2-suseendranb@google.com
[1]: https://lore.kernel.org/r/20261202113910.1412130-1-rppt@kernel.org

Chris Down (2):
  memblock: add memblock_phys_alloc_hugetlb()
  mm/cma: keep hugetlb_cma areas out of KHO bootmem

Suseendran Bhaskaran (1):
  mm/cma: honour memblock flags in multi-range search

 include/linux/memblock.h |  4 +++
 mm/cma.c                 | 57 +++++++++++++++++++++++-------
 mm/memblock.c            | 75 +++++++++++++++++++++++++++++-----------
 mm/mm_init.h             |  2 ++
 4 files changed, 105 insertions(+), 33 deletions(-)


base-commit: 6855c02e7d65a8539dc3f8a24946c1ff9bd81361
-- 
2.56.1

