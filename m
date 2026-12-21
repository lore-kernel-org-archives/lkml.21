Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890664;
	b=OZHLt8RXGgVoNsfY97eXoy8gkXDNcnnX7hOPolVhGelwn8PVpnr3sonoSLxW/Iv00on0
	 ujZJAb/d64T+DKFaNUFNAxNBw+PS/rmQD3qYaa2ULzajBJdh5O70q5l1E3vQXslhfWZg1
	 Mpp8ruAVKLYVwFRsse8NFPiAzh6lx10syhpfFagVUnnfUGMg5Gij3ukss2MIgxzETBwZw
	 Vu+jTfUjICwljoLZYcCr0b+IiiOc5hjClmV3yNpkH/mHOFigWO9Rb4CoMKZA3t7eQ/sei
	 4UwVPCTFjiEBkhHOUXbvhlXOscGwKHZ7BHjLftjhWLWzHAfFXjwTF6hFGtTs+KUmIrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RmuIDIKHJeeMK4pAaViNOAVlyuJidx/+JtHPouvohbo=;
	b=KAwr5+6508eojoyd8LLUjAK3/4/3KrhRwznRXsKmR+SCQL6L2Lzd4igl2LNKgJFHMC9g
	 lRqmdjoZA8VQBeFuh7e6RjRPFr0G3gxFioNpj6fmcK1rp15929uM/KLAnhqQ9RtZh6iqM
	 mSodZ5I4VCmb885BPKxTz+aDzRsAJaVWyhq7NpRhiAgeq4BsoWzIeb/b9JJ5ZZSEFx/EK
	 y6dL2X+okdUjQAaGpa6D36Bg7uuotOogSSoomAMTQNQMbcUkqKz4fzzoxpCu4VtUdIbw5
	 88Y7NTcJxpmamHPizY41Ekh7ahuvA1kEV2LcIdNLCRxhaRY8ZyAHyYajJtHRvfPwMmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp0URLjp;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6ED7606A330
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6ED7606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kp0URLjp
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso54737f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:04:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890662; x=1798495462; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RmuIDIKHJeeMK4pAaViNOAVlyuJidx/+JtHPouvohbo=;
        b=Kp0URLjpth8bso0mepDHmXlXQ3IbkyXuVsdjStfm9e3cQJnKGTMnVrfxZi/WIbvKi7
         jPSkEmESFDH193gyzw1h9blqDxKqvdqpyw7daT2mAg1QAbh7cMR8pvpqCRalg6UAslmn
         LwMb9wnhxKwqxf8oycvbibGC3lthaicQ9N/F9WwVf0ApccuarCrCD0FPcagBD8LK8zBl
         EQ14Ih8g2WI/EL6IouFmNI0jKHDyGizJkujM+HEhxtnZrz174EmKxNi2GPw9KZCtNEMw
         zzd90iVhcExt+TFINMVPq9cjvsZMHNoppFAjWtrqyl3JYZL0CA0fZaEWGjtmfcR2EwuX
         qclg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890662; x=1798495462;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RmuIDIKHJeeMK4pAaViNOAVlyuJidx/+JtHPouvohbo=;
        b=UV+5CeUe90h2tLSC/RX+wwXros5rmPvWv1e6P5hlvxdFovcA/xRnkSQey5X9jhNkrz
         e+5lBw1cQ6lDJZXrAyRl6UbF86wShw5HKmMqh+UZAknG1l+lQy6aM0PfV7BFrrsj4rJH
         0VWLuLgO+K+t3F/XcGA0QmT579sZVVVm3Ptka20lb6CDZtCosJ5Jp6uGozh2OUJXWr1K
         u3nfynzclN+xSi/cNTZFc96W5Kzd0keyuNOFcoB5XFweXfPC6pPjFKsjeFIPArTEviDq
         z2G9wb49O/xVOLtT5vh1J3rSjrGUZsVShN+Z50Zg3B719joxko08fmrODjuFQEUJKSwf
         mqCQ==
X-Forwarded-Encrypted: i=1; AL+hErHaNVuK/Pwl568Ghmg75nUDD95DJpJewqZHCDdg8vpiFEWAmsrnW0Bc2ksLcWt20KH1pk/kR6ZD0APtZEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkKGjOQJ2s+a9uqGta/EW3k1bmmncdSJWbxJ/gvnQwqpBzqUj5
	yVpoFALtIl/pdGFT9XpoECbQ5mbIOLw89w7pCwB7vZFMCTedWCvGe7KR
X-Gm-Gg: AZFdTZceZgk9QeybI6l/hF9HUG6X5BfjejmMapg+jtSWuzpushB/85NwI0PzhKLOSWS
	V34vIiAAxlrH0LO9vWXJ2Hg2onpxDbd49jEV7CgvKUJXehl5GYm8ud0Gl+dcLn7eU4N30yJLFUt
	VPXww8FOjsseYeX4ShwvG431ROczQ0a3KDnCSoxOxwa2xRC41qTJj4R6lsmyCjUVbKQmEuDtVm/
	ADRx1pYopmraz0VIZLNq9PQK4+nj1P00h5v7QAYy8W6TGn8O7rHDgFMWA45ZzeLlUdk0zrBDovO
	fltt4qtdFcbgevsUnHfXgT52utPuvqERF6WPJKlycSadg1jRRFuQ/ivu9fJVV20ZyE4C5bbNuLT
	1iOn5E6po7Ft3ad3BVXIDEBICxNs3qH0HR6H8aT0WHT6i2gji1M2DW/7glZccC/9csFMRtQGS0T
	64iZ/uAJUq/RSoB+GE1pBeNyTe7ZR8JdaIw7RTlRP2t9iYQ0103rpY/co6TMf8rf/oKd83CZcAr
	RvXDZbxJLrMVQx28PfMPyHpvu/2lYCX2O+3OC/8Fa3Wm0/LTA6yDt/r2CwYJMaC7oNLETwbT35V
	uwrNxnD6gOp5/GZ5J/R3yEzmNS92F/asMrSKL0olaEjZExtoMOpIteDwh7pV0k/0dhXf4aM0Bzn
	mVwQJUOj8ODt++3evLvW5fPic2cdUqUdwFd2r7fANRegr9NTxxngfrdXs3Zchs0deMVhF+NPvRd
	AnsASgv1/n6rpbl4OHcD0ZBJee
X-Received: by 2002:a05:600c:3ba1:b0:4a2:59:f568 with SMTP id 5b1f17b1804b1-4bdcf8c956cmr2272675e9.14.1797890661826;
        Mon, 21 Dec 2026 14:04:21 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm251536695e9.12.2026.12.21.14.04.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:04:21 -0800 (PST)
Message-ID: <8d905487-3c5b-48f6-af7c-f29695f35011@gmail.com>
Date: Mon, 21 Dec 2026 22:04:18 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/2] io_uring/zcrx: fix mmap offset collision for large
 ifq ids
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218181023.118-1-ndokutovich@gmail.com>
 <20261220172759.35316-1-ndokutovich@gmail.com>
 <20261220172759.35316-2-ndokutovich@gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261220172759.35316-2-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 17:27, Nikolai Dokutovich wrote:
> io_mmap_get_region() identifies the region type with IORING_OFF_MMAP_MASK
> (0xf8000000).  zcrx ifq ids are encoded from bit 16, and ids whose bits
> 11..15 are non-zero ((id & 0xf800) != 0) overlap that type mask, so
> mmap() of the returned rd.mmap_offset fails with -EINVAL or decodes as
> another region type (for example id 0x5000 yields offset 0x80000000,
> classified as IORING_OFF_PBUF_RING).
> 
> Only kernel-allocated refill regions need a usable mmap offset;
> IORING_MEM_REGION_TYPE_USER regions are pinned user memory and are
> rejected by io_region_validate_mmap() anyway.  Limit the xa_alloc() range
> to IORING_ZCRX_MMAP_MAX_ID, the largest id whose encoded offset fits
> below IORING_OFF_MMAP_MASK, for kernel-allocated regions and for imported
> kernel-backed regions (io_region_is_user_provided()), and keep the full
> 31-bit range for user-backed regions.
> 
> Reproduced on x86-64 with ZCRX_REG_NODEV: registering 2050 ifqs succeeds;
> ids 0, 1, 2046 and 2047 mmap their refill regions, while id 2048 returns
> 0x38000000 and id 2049 returns 0x38010000, both failing mmap with
> -EINVAL.  With this fix kernel-allocated ids stop at 2047, so the
> allocator fails cleanly instead of handing out an unmappable id.
> 
> Fixes: 76f1cc98b23c ("io_uring/zcrx: add support for multiple ifqs")
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>   io_uring/memmap.c |  5 +++++
>   io_uring/memmap.h |  4 ++++
>   io_uring/zcrx.c   | 15 +++++++++++++--
>   3 files changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/io_uring/memmap.c b/io_uring/memmap.c
> index 8d88fc7221af..bee95ae8d401 100644
> --- a/io_uring/memmap.c
> +++ b/io_uring/memmap.c
> @@ -299,6 +299,11 @@ static void *io_region_validate_mmap(struct io_ring_ctx *ctx,
>   	return io_region_get_ptr(mr);
>   }
>   
> +bool io_region_is_user_provided(const struct io_mapped_region *mr)
> +{
> +	return mr->flags & IO_REGION_F_USER_PROVIDED;
> +}
> +
>   static void *io_uring_validate_mmap_request(struct file *file, loff_t pgoff)
>   {
>   	struct io_ring_ctx *ctx = file->private_data;
> diff --git a/io_uring/memmap.h b/io_uring/memmap.h
> index 0714bb5a9616..6c90cabb1a3a 100644
> --- a/io_uring/memmap.h
> +++ b/io_uring/memmap.h
> @@ -6,6 +6,9 @@
>   #define IORING_MAP_OFF_ZCRX_REGION		0x30000000ULL
>   
>   #define IORING_OFF_ZCRX_SHIFT		16
> +/* The id sits between IORING_OFF_ZCRX_SHIFT and IORING_OFF_MMAP_MASK. */
> +#define IORING_ZCRX_MMAP_MAX_ID		\
> +	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
>   
>   struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
>   
> @@ -18,6 +21,7 @@ unsigned long io_uring_get_unmapped_area(struct file *file, unsigned long addr,
>   int io_uring_mmap(struct file *file, struct vm_area_struct *vma);
>   
>   void io_free_region(struct user_struct *user, struct io_mapped_region *mr);
> +bool io_region_is_user_provided(const struct io_mapped_region *mr);
>   int io_create_region(struct user_struct *user, struct io_mapped_region *mr,
>   		     struct io_uring_region_desc *reg,
>   		     unsigned long mmap_offset);
> diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
> index ed5e81434bd9..218814bc4c6f 100644
> --- a/io_uring/zcrx.c
> +++ b/io_uring/zcrx.c
> @@ -863,7 +863,12 @@ static int import_zcrx(struct io_ring_ctx *ctx,
>   	refcount_inc(&ifq->user_refs);
>   
>   	scoped_guard(mutex, &ctx->mmap_lock) {
> -		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
> +		struct xa_limit limit = xa_limit_31b;
> +
> +		if (!io_region_is_user_provided(&ifq->rq_region))
> +			limit.max = IORING_ZCRX_MMAP_MAX_ID;

I'd just unconditionally limit them, otherwise looks good to me. We can also
freely move the value of IORING_MAP_OFF_ZCRX_REGION around in the space if that
helps, but would need to take a look if there is a better spot.

-- 
Pavel Begunkov

