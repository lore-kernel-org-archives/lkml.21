Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244729;
	b=DF2iHffCZKXZRvlQBBKu/CTiwdeTCYQNHLgRuLxiL7cpalXZjTXDiOfZ2CgpqubuXmFc
	 fdVFUQ2x3KvLpvg29wKMPLFpr6d4LFjtiD3d8ZLLcjyGGvzrZWcWARz2GAFA66AtJy+HQ
	 upJrnZ0qH1lhjDwL68FfsE3GWm0QhI6LLKFx4CpFs59TuS9R1x4NATY17DCd27iIXFUto
	 d4wNLyCEfnF3Vl2W9cxiT622CHwixn0H6iRss6f7x2yfBDfrGEHGiAyfYiHQNzkxWR9dm
	 ZU0Fn+He1bdToL7yvVg3Q9UvjnHDvAzp+h2a8ZJeP+OQ64FJOS6aKVfF9OWYpVw/omw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=EZE/F4KjoC3T8BW7jFHFbgofy8NMZqOjItVChFV4O7s=;
	b=an9snd/P5RikGjWwG75BjCjx0hez7WTuJBSciw+oe/Uy7C7wshXshSNZErDS0rbM9db3
	 G87OZJg2+TAkQZn7tDZZ+GGUGlVU0Kjcvwk6w++pCVHZhiqzaJB/uCnV6xnSPe8UQIMyK
	 KbTZ0cvtkB5PzsQEha4Q7biA0Bts2tyCh+YYC5ZTi6o/yWfeeN+WMbyYbf+7KwVcZgfyl
	 zLhUp2dp+kek+ZJdhRwyQnhLh3naWaJXaOE4rym/LEpKFj4cKRjdvLvDGngeGAr5iwsf2
	 r6ojCZQOfFeUo4zMpsbhNKzXKMx4j844ebR5zvRvmT/iEh97CvZPm8kPxvhIhGEv+xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U7xZWVus;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6F10606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6F10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=U7xZWVus
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-48e09aa5264so1727404f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797244727; x=1797849527; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EZE/F4KjoC3T8BW7jFHFbgofy8NMZqOjItVChFV4O7s=;
        b=U7xZWVusMQQkvJjtNG7hUyDdxr64saEclPTr/7iqojS1zahmqiRXyDyXxV8ZV7W7A7
         vw/W0tiIKeaULmm4TJIpVbpvkL66bgiNXu0UArTPlAP/7svNs5/tOSo0mzHuwgP6UL2z
         zoYmq4n1Gu+URQVGEk4pN6KG3VGpbXNHqeuwipGQL18PPwUYlEHtX8FP6Q1sl0dqywsl
         qM1HTB9rV7sd09jg5Oh3zcjWDOLO3ATjNsxCc/qYyl9Ay/yx2uHfXw33MhdmEG6j3866
         IWZ9SciSsTs4j6icEMM8wSgGX+fMCPSGiYxfhJza+TG9WXieQbuAlVfWopbc8yZybP70
         R04A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244727; x=1797849527;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EZE/F4KjoC3T8BW7jFHFbgofy8NMZqOjItVChFV4O7s=;
        b=W4wGvLEq0yTmmCtB54HciTc6KGG0A1D+3meBL3NRKt8pzUqRbgvC8qaT81J0M87wcM
         a76uP+gMqvf/RwbNjS7mQxa3PINf/iY7F6zEQRl1XoZdzOY0dUunMqahqkGU/euXrzHP
         P/Q0aTGcdGyNtbzgAcLhqZlG0X9qWjyP5Vwtf6LSZRZWCmqULCaFaeyVTCjjbZoGjd+z
         bXMtIPHDmjZA90gbRfSFbOIz45lc5FGp2n5lGlbL5io0QL7Wk9jVnFN2s5a0mVuUiSgS
         GXjpus29OZiMUs5ENIgQH9J3YtmMhYz7YUliiETLKxdApStI4by58dNploY/itCJfEtp
         EhTQ==
X-Forwarded-Encrypted: i=1; AL+hErF/3/3Df0AKvvPZUxhMLJXRfreSDuMOVVX8HHUzTH0mhNDF2t6IR+AO/U7OgC6ZxbvrccGlCpqbsjWJspA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEN/RADUgIS1D79OpHvTT8V+ilCJwRs4cf3tJaJtSKUG1CzcpDl
	tzexwaEOezphirED7vWFnn0jW0nIiirHlhXn3iX85ow7aGTlOrHlkq6zhQq6JH5IE9Y=
X-Gm-Gg: AZFdTZcIjzI2nxkrN8Ptaoo9oANPF8abGxV4Ujj2r87DS9KXdxaL2y3luhgnZXwTiS5
	xA9UBwtg1iAOL4PU2FT+dJe3MloLiN+eO5JMJZRojQC0eehdnnl+J0jarbXK3bCsS+cMwXIDfR9
	8aGBMY+efM0zwYDPnD775MWOZPHGlqfuh5HrBL2uvvsJnviZYSnklMGVapLHgYfV6z3u/Tr13Xo
	ZjnAlrkTOQWxce1EV196YZStgJ081Z67EiNFfoByXeIVD8CNSxkc8bHTomTHVeO+9PUygDoSNsz
	qZ73q+15gKA7B9u555gntjFbjpYCl/EJFBl+y9w3V6R+cgGFOJXhMgkozTCm6MMM5YB+T0rWd55
	0fUN3L+wsdgm86Rt2xflITetXZO3q4GXEPseLrPW3mBqrSNzyhmPDJsPTtQohFsk9e9NKHwL19Y
	D3PT/6eGKE3H61ACXuRF2f/mJcRXQX2I8bUvmVPz6Pu87H7Rs8+E3by6df7H6KI4JxZ6Zyy4HS3
	1JsIHLRv6uZ1+jzFzMw82tLbZ/D1jkUiaQGNXBEo2NgKVhVJUvvc7yX3u2GO0VmK+a19aRKkt71
	EJTKzVeuohMCMqQnt9LVLLwD4fqzCc5YepXFCmp5Rm0=
X-Received: by 2002:a05:6000:40cd:b0:4df:5f43:cdec with SMTP id ffacd0b85a97d-4e5590ce6camr9064529f8f.55.1797244726620;
        Mon, 14 Dec 2026 02:38:46 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e873ca1ed7sm161992f8f.19.2026.12.14.02.38.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:38:46 -0800 (PST)
Date: Mon, 14 Dec 2026 11:38:45 +0100
From: Michal Hocko <mhocko@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	"Harry Yoo (Meta)" <harry@kernel.org>, cgroups@vger.kernel.org,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Michal =?iso-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>,
	Hui Zhu <hui.zhu@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH] memcg: mark the CSS_DYING read in memcg_is_dying() as a
 data race
Message-ID: <ax_HNeXnGLGd-sa_@tiehlicka>
References: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>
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
In-Reply-To: <801e4a5faf956d31f851f91f11804f0f85534c93.1797189982.git.chris@chrisdown.name>

On Sun 13-12-26 20:26:52, Chris Down wrote:
> While working on another patch series I found that freeing memory
> charged to a memcg while it goes offline can
> 
>     BUG: KCSAN: data-race in css_killed_work_fn / mod_memcg_state.part.0
> 
>     write to 0xffff8ab1c029df4c of 4 bytes by task 87 on cpu 0:
>      css_killed_work_fn+0x76/0x320
>      process_one_work+0x59c/0xc50
> 
>     read to 0xffff8ab1c029df4c of 4 bytes by task 161 on cpu 1:
>      mod_memcg_state.part.0+0x66/0x460
>      uncharge_batch+0x17d/0x2d0
>      __mem_cgroup_uncharge+0x64/0x90
>      __folio_put+0x12f/0x220
>      anon_pipe_put_page+0x15e/0x170
>      anon_pipe_read+0x2b6/0x6c0
> 
>     value changed: 0x00000012 -> 0x00000014
> 
> get_non_dying_memcg_start() and __lruvec_get_live() check it under
> rcu_read_lock(), and CSS_DYING is set at least a grace period before the
> memcg is reparented, so that doesn't matter.
> 
> Other callers only use it to stop retrying a limit write, reclaim, etc
> once the cgroup is being removed so it doesn't matter.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Michal Hocko <mhocko@suse.com>
Thanks!

> ---
>  include/linux/memcontrol.h | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/memcontrol.h b/include/linux/memcontrol.h
> index 968789451035..e58506977552 100644
> --- a/include/linux/memcontrol.h
> +++ b/include/linux/memcontrol.h
> @@ -571,7 +571,8 @@ static inline bool mem_cgroup_disabled(void)
>  
>  static inline bool memcg_is_dying(struct mem_cgroup *memcg)
>  {
> -	return memcg ? css_is_dying(&memcg->css) : false;
> +	/* lockless, callers must be able to cope with seeing CSS_DYING late */
> +	return memcg ? data_race(css_is_dying(&memcg->css)) : false;
>  }
>  
>  static inline void mem_cgroup_protection(const struct mem_cgroup *root,
> 
> base-commit: 91c799b464eac06d46db68f7c03fa1d05ee49e72
> -- 
> 2.56.1

-- 
Michal Hocko
SUSE Labs
