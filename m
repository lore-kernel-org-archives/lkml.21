Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383603;
	b=0tXoRl04SqP8jZo7K6fktTvCFbj7IIxBwI4up0Ck3N0sdNQyWrnR0+ml9RiVVg7ZhEZg
	 3Mm2tl7FTyGyGZgEJU5t/Pu+Vxgynocwj/5FMTEOhtgY/0WfD8hC1HuVHMu/uFr/plF6K
	 0ypBB//OAzayHqdIzYxdBXoajrbTZ0lkIoNU7IjS9QP1EzI3jqgFram0e4+MhEEm8ZUOj
	 KX7urpL2U37v6X0ADASU35lJxOVkiJhd7mjPTr0o8gLPIqfmUw85ZdPNHcrcHy8iMxDWC
	 jx/iB+KmT4ZcsWhqZncTdp1VPMirS2CAEWF7OPGshPksAMh8/iebhEzhvwyifAKKpjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383603;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7hIS+ItrFHN1D+u+cGtlUJG8Fy3MwNt0YiT6d0qN4V0=;
	b=hpFned1/IsMuGNceoxg6iFccIG19M/ydej6Zihhx7iBHlVmYjqE3hKMc2CwZDevaAaMS
	 FjuQV5QWtgJ1wUfm0Pze42P5FJVHF2kOBxqQ4JGXrpEbapKUGN2cLBQ2BnqnVPH7rRuzy
	 2dWJnLejA4HFYLjvLmremGMtlB/kzX6rWp3DF9Vqspm7CZp65pMumZWNk6/wurcS/93Ta
	 y7hRPb+ngZDQl4iYPgqKu8XKacbXIuXLyDnETADLqsbmwE/DECXawSyIIFJmtQdu82CqH
	 EcatNFpsGIE8Q/YQ7WWXpguANINYvr82/5SJ98/uCMlmf4RQUvqqMqZwUmaeuhgZT+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kV4hfs3N;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 70BA3606A330
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70BA3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=kV4hfs3N
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C2B3614BF;
	Fri,  4 Dec 2026 03:26:39 -0800 (PST)
Received: from [10.0.128.193] (e122027.cambridge.arm.com [10.0.128.193])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9032B3F632;
	Fri,  4 Dec 2026 03:26:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796383602; bh=THwWKcQceXFRVUAuklR4X7qoQ4pVOODi0RQb6Qcy4KU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=kV4hfs3NJfisAG88ypPC/i46Pf+/NkP547mHZK18aQJko5vYfJfkA0p8CJ+sUbuhK
	 bXfdUlWNJwrSOI7Kuur2fFddpfnXjpgOXNU0KrjDodr/VTHNCm8wwq+pKjNWm7IYxm
	 IPBjjYT42CihEtIHRnFgwBQw2IcyYr5qXI1EsP7k=
Message-ID: <9d2bf68d-5855-457c-bd61-fc8e72d4c7fe@arm.com>
Date: Fri, 4 Dec 2026 11:26:36 +0000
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
Subject: Re: [PATCH] drm/panfrost: Unmask the interrupts of a re-enabled
 address space
To: aiyengar1990@gmail.com, Boris Brezillon <boris.brezillon@collabora.com>,
 Rob Herring <robh@kernel.org>, =?UTF-8?Q?Adri=C3=A1n_Larumbe?=
 <adrian.larumbe@collabora.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261121-panfrost-mmu-as-mask-v1-1-13ffb84d5562@gmail.com>
From: Steven Price <steven.price@arm.com>
Content-Language: en-GB
In-Reply-To: <20261121-panfrost-mmu-as-mask-v1-1-13ffb84d5562@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 21/11/2026 19:05, Arun Iyengar via B4 Relay wrote:
> From: Arun Iyengar <aiyengar1990@gmail.com>
> 
> Sashiko reported this in a review of an unrelated patch.
> 
> After an unhandled fault the AS is in as_faulty_mask and its interrupts
> are masked. panfrost_mmu_as_get() re-enables the AS but writes
> MMU_INT_MASK before it clears the AS from as_faulty_mask, so the
> interrupts stay masked and the next fault on the AS hangs the job until
> the scheduler timeout. Clear the bit first.
> 
> Fixes: ed7a34c57def ("drm/panfrost: Disable the AS on unhandled page faults")
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://lore.kernel.org/all/20260811215454.A1C8D1F000E9@smtp.kernel.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Steven Price <steven.price@arm.com>

> ---
> Tested on a Mali-G31 (H616), 7.3.5 with 8a597d099b8b and e9672bf9382f:
> a heap fault after an unhandled fault got no MMU interrupt and the job
> timed out; with this patch as the only change it is handled at once.
> 
> Claude (Anthropic) wrote the patch and the commit message; I reviewed
> them and tested as above.
> ---
>  drivers/gpu/drm/panfrost/panfrost_mmu.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/panfrost/panfrost_mmu.c b/drivers/gpu/drm/panfrost/panfrost_mmu.c
> index faa62643c..98d52aca4 100644
> --- a/drivers/gpu/drm/panfrost/panfrost_mmu.c
> +++ b/drivers/gpu/drm/panfrost/panfrost_mmu.c
> @@ -283,9 +283,9 @@ int panfrost_mmu_as_get(struct panfrost_device *pfdev, struct panfrost_mmu *mmu)
>  			 * disabled. We need to re-enable the MMU after
>  			 * clearing+unmasking the AS interrupts.
>  			 */
> +			pfdev->as_faulty_mask &= ~mask;
>  			mmu_write(pfdev, MMU_INT_CLEAR, mask);
>  			mmu_write(pfdev, MMU_INT_MASK, ~pfdev->as_faulty_mask);
> -			pfdev->as_faulty_mask &= ~mask;
>  			panfrost_mmu_enable(pfdev, mmu);
>  		}
>  
> 
> ---
> base-commit: c408466a4dfaee4b12587e926c5b85e68c8b3c40
> change-id: 20261121-panfrost-mmu-as-mask-f5e7ba0994b9
> 
> Best regards,
> --  
> Arun Iyengar <aiyengar1990@gmail.com>
> 
> 

