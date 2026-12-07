Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679815;
	b=R0oXEEmazOuf7UefRxofOvdAkCRVvMkfuwT4f6f4qv+v7LUegxm4KPg3jYGZ0KtDjJxz
	 jYYRK4TzD5IvnHis1PrUjrh97ruJixliNLxzP/PmGIq0w2p76imUpueMAvB04wpkiaNc9
	 isJbn8gFvm1p6FPGzgY/xI5lEhcc161IWRGQN3FIocpEtKbaPofykbNY8nzLGoEffTJvy
	 xzoVKMkSn1+M2hG7tKi6PRPwFUtC4h4oaRWSkrZZm6E5GYQ3nq8YJOAS9xtHYfWgN6vMy
	 e5FYiRwmU3ARdhgE62U+9RvLvjVQdfudg7MLwsr7jchVYGhhTMWAtYEYoMTJeZxHNQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679815;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wr1srrdo/pELH3zq75x7Xeyb58pGpHhvDZYIoWDuKsY=;
	b=US5/elFO7fvVoiZKV9uoCsEnvNQwijXUY1SbKZOvU+piTIDHNaMabpynMXQaAHsRMviB
	 FuQcxPE14PQX4BK6O2ohikeZ3GuTHd7HF0wLfOlcYjWY1om9Bn0zQ3OEQ8gxU/tz8Y08l
	 cKP7XnUnpPKNvdVTel5/efC2gsUtl6kNjaCpqe4wZ1iauCXByRR58gD4FHYBL1IBhTkOi
	 pxD/6dArLXMdBy5w6cgj1DAWSy7KYZuCRe+JP9WrFjYVqUf783hzlBlQyg9dLh2j5PsP2
	 8a7Dvz9RTS1yVKwNkEbgCfmcu6yUi29EqXHJfCk4mPVcC+OzmQ8+CSWv4/NrkhRhsuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oexnfYRn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840EA606A31D;
	Mon,  7 Dec 2026 21:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oexnfYRn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EF1D1F00936;
	Mon,  7 Dec 2026 21:43:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679815;
	bh=wr1srrdo/pELH3zq75x7Xeyb58pGpHhvDZYIoWDuKsY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oexnfYRnZSAfkNZAc0F51UzWkGryZUcS0E5UWp9GFd9WLykabOrXCdd7AvxNoI+NZ
	 ucjNu7KTt23ACwqTHqvqIXWM6t/+ddlxzOwFyN5G9LlD0ptUfSBEYCFJ7+jIIJoDhl
	 D9cvKfvcoTqHSdd0VFKXI7qPuGZGynBqzB7fO4JSZ2/30L46ejJdO6+VBFzUD6t+vS
	 vVowAgi3g1V1dXBc71mA2NReIBEX4v3QS4SIyl4IbJwtfLbuAn/D3PsLMXMKhcqmS6
	 8BTY+gUE4dd0MWWgl6cBYgEhBUqZVXHgA5iTDw1ZuEDp1wJLJOLydVhmo3q8vF+wLA
	 bCj2RwDChourw==
Date: Mon, 7 Dec 2026 14:43:30 -0700
From: Nathan Chancellor <nathan@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/msm: Use designated initializers for the map_ops
 tables
Message-ID: <20261207214330.GA1004164@ax162>
References: <20261130141501.1793800-1-sashal@kernel.org>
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
In-Reply-To: <20261130141501.1793800-1-sashal@kernel.org>

On Mon, Nov 30, 2026 at 09:15:00AM -0500, Sasha Levin wrote:
> struct map_ops has only function pointers, so CONFIG_RANDSTRUCT
> randomizes its layout and it can't be initialized positionally. Builds
> with RANDSTRUCT fail on both tables:
> 
>   drivers/gpu/drm/msm/msm_iommu.c:228:2: error: a randomized struct can only be initialized with a designated initializer
>   drivers/gpu/drm/msm/msm_iommu.c:762:2: error: a randomized struct can only be initialized with a designated initializer
> 
> allmodconfig selects RANDSTRUCT_FULL when the compiler supports it and
> no Rust toolchain is available, so KernelCI's allmodconfig builds
> fail too.
> 
> Use designated initializers.
> 
> Fixes: aa20cf2a2960 ("drm/msm: Extract out map/unmap helpers")
> Fixes: 1600c10eeda0 ("drm/msm: Convert iommu map/unmap to helpers")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261130033851.XvzzLGV5-lkp@intel.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Nathan Chancellor <nathan@kernel.org>

This is still broken in -next, it would be great if this could be picked
up soon.

> ---
> Built drivers/gpu/drm/msm/msm_iommu.o with clang 21, x86_64 allmodconfig and
> CONFIG_RANDSTRUCT_FULL=y on top of msm-next: fails before, builds after.
> 
>  drivers/gpu/drm/msm/msm_iommu.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/msm_iommu.c b/drivers/gpu/drm/msm/msm_iommu.c
> index cc0856d4817d7..55655f25a1c75 100644
> --- a/drivers/gpu/drm/msm/msm_iommu.c
> +++ b/drivers/gpu/drm/msm/msm_iommu.c
> @@ -225,7 +225,9 @@ __flush_pgtable(void *arg)
>  }
>  
>  static const struct map_ops pgtable_ops = {
> -	__unmap_pgtable, __map_pgtable, __flush_pgtable
> +	.unmap = __unmap_pgtable,
> +	.map = __map_pgtable,
> +	.flush = __flush_pgtable,
>  };
>  
>  static int msm_iommu_pagetable_unmap(struct msm_mmu *mmu, u64 iova, size_t size)
> @@ -759,7 +761,9 @@ __flush_iommu(void *arg)
>  }
>  
>  static const struct map_ops iommu_ops = {
> -	__unmap_iommu, __map_iommu, __flush_iommu
> +	.unmap = __unmap_iommu,
> +	.map = __map_iommu,
> +	.flush = __flush_iommu,
>  };
>  
>  static int msm_iommu_map(struct msm_mmu *mmu, uint64_t iova,
> 
> base-commit: dca2f1b25860f8caa0406f858e76a3a21671a012
> -- 
> 2.53.0
> 

-- 
Cheers,
Nathan
