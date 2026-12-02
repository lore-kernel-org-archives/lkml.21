Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796242918;
	b=VADsL29fmNhmVcb1riwZ8JDizCqJtNSCpY4CdvJvB9hklqxvGY8qilw0tYeVppqQFtNa
	 0XUHpFjFn36MfhtILByxJiS63Gb8EbZwU2av3pHImKo5P803P/2IYaoPP1gKbFVmdzAgQ
	 efjuQegy0Zo7BGQ0KNWIQstfh8vJ8a8Rg5bj3XLKyh2FQj71R18runJpbFZgKURUZTJ+/
	 sZpyiEGjihvpMVto1lQP0NB/z0eWJaivvW1rS1L1K/j207Zb3g4H4+nkjL2R6gd4SnQkn
	 T7kWET2hEIZnp9KnRf4koO4ojuK+rLfOOK+1PfuvCJwc95TvL+SgDp6f+MWn7wfkk8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HFs0SoLX//+eUCwXt8h2chSopRrgrZczI4viymIxcwU=;
	b=AjXV3y71/Bl/fY+BNBFJWL4c8K9VYIZDVQ4X7nX2PRTgPyq9awdkY5kXQq799S7baV4g
	 QlVHG5Wvy2ZoyeZxigICQRwRHOMieh6T79MI2h5wi5Sqd103EK8maQ/MUfRkQI0G6QX6p
	 tINAyfMLjfKyZ0CFrvzUSSaWErNlId539hxMh6YbUGPrTptUtJg+aWmNEJSwZoXfCk/Rd
	 ni5KdEM2a9VQ6NLTeZXkoTXz9mU9heaAG/nsMh90acUGrfDHcTsFXK7edwGd5HbvGHRJX
	 5DFx/kMrDTAZkIT8in7zWAf86WT3gYLQleXtLgLTTE12msZWs3/npS4bxqaVOBPHhFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k503T58R;
	arc=none smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8EE606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC8EE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k503T58R
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4d113bb814eso204045fac.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796242917; x=1796847717; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HFs0SoLX//+eUCwXt8h2chSopRrgrZczI4viymIxcwU=;
        b=k503T58RUeNouSh93HbiR4rOi/l4jLMIvgItEKEdkbxm6LXHTUh1bZS82HJ2SMeWjx
         CsNwoPEomNCXspdaEfL98bVvUJxLtS6Owx8PaRReH3MpNlmzqtKDwR7KB8bXct1wz9+/
         L/v5iY2bMalcff1RA9CLmNOqz3oGunda+rjJF8J/vEaYh1S/nXuuVu36KRh6LwYtZag9
         kTpM+wuKpGh8HfBY0PR8JKXPF88s2KGutNGxhPUQVAFr+hMW13WtvoydGuOzQffhXU/Y
         /JISBiAdnOHC5Sh7CdVWrU0nZTeNrAL4gQaSTPFg5sIbPiGLnpA5Abl4Zhd8tb4B4omk
         QLnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242917; x=1796847717;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HFs0SoLX//+eUCwXt8h2chSopRrgrZczI4viymIxcwU=;
        b=IUkkxlQvtFV2pwlMuoa31yKqhtSCB1O3bJoNkc37mLIJRBUhJrl/Pleu21kcpNqanX
         JDF2UyhyX5eV9DuiZUgGe7kk6kAfQtKxFZLhnnjJV4UL6kHlQMwXvj+S9EpjBQtFGAvI
         u5QXO2ExfVI8ChNGAe7ucRkWiIeGjvFNjDHNKcCKZhDjh35pgGYgsZ2bz8IHzKcMjSgM
         uTcaFJwva1q8hmmCbl5MXE7v8T7F49bmngG6CoWwwtzAogoFD2F22PuLlrzhR8vjo45N
         thNVyD0IFlFqzOiw42FZhUK6gNeJqQJmorAORi0ChFrklQW4Pq9TAhze3MXo+AwQNfWR
         qX9Q==
X-Forwarded-Encrypted: i=1; AL+hErEBQ2De65tKIFhhbZqms/Wg0sIPjFafrF8Ea52IYklcCh8EQzux5BdHY1Bnb+xnqRbpd8T8h/gefxQzaiY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RrJyqxpp7my6sNmfOkHw5UqThCJL/wdGHHZM18Wn9FNThv7XV
	U9KOhEPX5z/Ul4KJhwTIvVslPMZnACuZqB3/KWAFGiGaVeeaAcaDNHPJ
X-Gm-Gg: AZFdTZcLiv6Et4cQfxOqhQoXrL0T9w/IouGXKP0uphSLKF7wZ61GMSzqWoGC2ztaPTb
	qnrusdj0VKYSBmOm2USpDEyhmAuSCdehG4DzCXSs+G9KZjSYstlV2lj8lYvlb8KXhKbAlU/wVgC
	OiVvoR6Y4gBTDk70Imi8u8EJc1Ov41lVxIkIZmgEwVShzgcMIYd4Xt+pYI271bp+FPhNA6YCFST
	bXArct1IWAzDy6EaVGCAhA1AFkMEHUGO2p3/eq8ZYXMPP2UzVDM2IZGiAUN63WQSquKGLOsGVCG
	DMBxRfpPt1807CUT+NdFsmRtCNDjYyyvG9jKuuN7fgaK3xX/ywZ7R4T2E+5QI8+SGcg23QXq2cW
	nqkGKyempCToKlNhwQsdu0mnp1qmXXMu3me2OVO/CHXzU1MYODeAWWaOtVEgazYL3SH++QnHkSe
	FzBDLlUJ7krMk/vCPfREEXbi8hi816Xx6q5WPLFeTDVd+lQ7r7BJSBVw4ibxuXmlAPnQBUcw7/m
	g2Nv11aGb7QCRG9L19I480tzei/xh6heNA5jOgfIaJ8lsxbX2xjOLK5rPjL4BS+NutDOqhJwj/M
	gxxxNbc3OA674hdn//G7KMmN9gy1+NZL7Zjchpo+be0xuKlwiU4dA8dNtGU=
X-Received: by 2002:a05:6871:8788:b0:4ad:ab45:1877 with SMTP id 586e51a60fabf-4bb3adc44b4mr28240489fac.29.1796242916711;
        Wed, 02 Dec 2026 12:21:56 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5a::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm38120267fac.17.2026.12.02.12.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 12:21:56 -0800 (PST)
Date: Wed, 2 Dec 2026 12:21:55 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Michal Hocko <mhocko@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
	David Rientjes <rientjes@google.com>, Ben Gardon <bgardon@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, mhocko@suse.com, Andrew Morton <akpm@linux-foundation.org>, 
	linux-mm@kvack.org, LKML <linux-kernel@vger.kernel.org>, 
	Chris Mason <mason@kernel.org>
Subject: Re: [PATCH 01/10] memcg-v1, oom: do not sleep in worker contexts
Message-ID: <20261202191536.565275-1-joshua.hahnjy@gmail.com>
References: <20261202095450.296675-1-mhocko@kernel.org>
 <20261202095450.296675-2-mhocko@kernel.org>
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
In-Reply-To: <20261202095450.296675-2-mhocko@kernel.org>

On Wed, Dec 02, 2026 at 10:53:54AM +0100, Michal Hocko wrote:
> From: Michal Hocko <mhocko@suse.com>
> 
> SVA device faults at the limit of a v1 memcg with the OOM killer
> disabled can leak a css reference, or cause a use-after-free of the
> memcg.
> 
> handle_mm_fault() enables the memcg OOM handling for FAULT_FLAG_USER, so
> a failed charge can leave a css reference in current->memcg_in_oom. On
> VM_FAULT_OOM the caller has to drop it in pagefault_out_of_memory(). But
> iommu_sva_handle_mm() sets the flag for faults that it handles in a
> kworker, and never makes that call. The pointer stays on the kworker,
> and fork copies it to usermode helpers without a reference:
> 
>     kworker                            usermode helper
>     =======                            ===============
>     iommu_sva_handle_mm()
>       memcg1_oom_prepare()
>         css_get()
>         current->memcg_in_oom = memcg
>     call_usermodehelper_exec_work()
>       dup_task_struct()
>                                        handle_mm_fault()
>                                          css_put()
>     iommu_sva_handle_mm()
>       handle_mm_fault()
>         css_put()
> 
> Fix this by explicitly avoid oom_disabled path for workers. This would
> simply fail the charge and bail out without triggering the oom killer
> same as if this happened outside of #PF handler.

Hi Michal, I hope you are doing well. Thank you for the fix!

This was a fun fix to review because I wasn't entirely familiar with how
v1 handles OOMs when the killer is disabled, so I got to learn about
this mechanism.

The fix looks good to me, thanks!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

And I also reproduced the issue and saw that I would get a KASAN
slab-use-after-free before, but no such error with this patch applied.
I don't have easy access to real IOMMU or SVA devices, so I wrote a
module to exercise the path that you note in the commit. It just
mimics iommu_sva_handle_mm().
Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> Fixes: fc36479db74e ("iommu: Add a page fault handler")
> Cc: stable
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: Michal Hocko <mhocko@suse.com>
> ---
>  mm/memcontrol-v1.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/memcontrol-v1.c b/mm/memcontrol-v1.c
> index b7f286888507..f2391eea4e0d 100644
> --- a/mm/memcontrol-v1.c
> +++ b/mm/memcontrol-v1.c
> @@ -1100,7 +1100,8 @@ bool memcg1_oom_prepare(struct mem_cgroup *memcg, bool *locked)
>  	 * victim and then we have to bail out from the charge path.
>  	 */
>  	if (READ_ONCE(memcg->oom_kill_disable)) {
> -		if (current->in_user_fault) {
> +		if (current->in_user_fault &&
> +				!(current->flags & (PF_WQ_WORKER|PF_IO_WORKER))) {
>  			css_get(&memcg->css);
>  			current->memcg_in_oom = memcg;
>  		}
> -- 
> 2.56.1
> 
> 
