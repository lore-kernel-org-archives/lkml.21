Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378752;
	b=mpEHMvuw5gmEwbebLDLkTg8OMV4a7zkzkUiMgufEqTLVyHbYVSw9S7JJ8QCtaBnyA7pK
	 RMEKJBXV5+CS64KkqCrGpVuT6f5iMHfcI7Z+IMUAAVXpVCeyn3GsbhVe15x3BoiF233RJ
	 o4xXkFWWLg6Px9v0zN3ytojq8Qpzj4hPxXTDbPH2oGeixsrhyeC75XoGJ9pAP6ptnoIMY
	 Zjv4LPcIGWK7F6iISVYrLX+FJbHiTTbTfbm5NHBCxKWIQ4JiKWUofbsTM+zjSAXXOkTMi
	 363iqR2XqAtem1wvmc4S+a4wlgkajOSk56XsUVXPZdHPLfCdcNnPmtzSyhH18jPMfRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
	b=b7NgaZlhFqvPFW+Aqqyh0JefONjZAF2XLVIKQwhauLdjyz1MbYaqoCv91qbAyiqDg+HP
	 fd54uNhAJUXR5UBmDUpubHJKuxEfKeizQ2tKP2JAh+DCEyDsFCN6naKs/155Sz4diynGs
	 1F3jSM6yKmSTm+fl3OCLaw1Fax5rwu2dD4tXZnH+/Q/pR2v6nJYTiClFstYtavl1wrQth
	 LgCLSCs9T4gA/yDbZ6h+T71eh8eyuzpbj/td0QYY/b3/wPpHG4MyIoniYQlJVPEOqT9aE
	 OjDtEuDiEslTBdBvjQDeRf0NOpD8Sl0sx46EBb/0aRGFpCcfcWa/iMShwrgy9wCC3wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rINB9CRN;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7A28606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7A28606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rINB9CRN
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso6686785e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:05:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796378750; x=1796983550; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
        b=rINB9CRNXpLkNVfW9Xbo/e3Kcsop1bkHUibGi6wQdkoDP3HCPR6df+jv+CkrIv1x1K
         JhxRh5CT7uxLkq8rDn3tz8dROYZC89IQVuKJlXzBW5XaZ/f6gsT3wk0/lYWI3+OgD/JC
         ussONPNzY5nsaAfJ5b1jFmFECdYmaqALFtlEDO0u37eaAS0MXrx9oUk63JdiZ2ILw0rx
         2IDU6CHkGcgKGyIFhgemWqp2dcw6629cMkcEQx0+VsPXbSeBxxCYzpOCiOW+76iu0ScW
         GE0NtSZnsqLE+5Ytst6AinSs+9vgejMH/E89wcb0XL2WGg89P85xtevtDB8AJlzDfCpK
         iRaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378750; x=1796983550;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DttYcUFcUCsZqGv2VoKbpyo3b+B1BSHztbfBFhGy5Vo=;
        b=exIr5Pg2rXHhMCmMPqRn7QufgAzg4fqMKeoVvt+csCZV24WjLvmQyj5Z3h2kAr92Qy
         6t3Z3V36DR8TjB358QWuKT2Rj+PoO7tXpdcpYVdMyfqHOrTYfIkwwo3Aht5OknHswdck
         shjtYwNhsryA5YkAEQ+nIoEAG0rgBchjWlRYANbjkp7371xTpTVM5O9XyaoXREIcBXHr
         vlvlLj0Rm578gwPZ/1vajC8S+RkJW+gcZbOo1jMZglYa5Pe7tSnB+MUiHj5gwarLDBX4
         r82F74aZui3qW9xHexsdlZPDNn2RsuSxO5J9bxhZj8ovAnaX6svCZNCUcFBzOzT3x0oo
         Ou7Q==
X-Forwarded-Encrypted: i=1; AL+hErEvoUvFJtv2G+ab3bLcfInbAIT4wM0BBSdrTcr1PKTqJGECohBzhsJxm5SE79iDePPG4q4q0/FI8P9Zk5U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3MVXFqEgXac33hPRTldq46vCOnQ6ZRrOAIgkGHOACnm/S8ys9
	6xHyDP1Ni/NQs7qhf6juP3rsRDk3P7ILsE+hsx5aj24A8cg0dRqXC334
X-Gm-Gg: AZFdTZfNHEaoVprI/DWQ8zL0t3vWj5irplXkt+2pXhSCH0yL27hyn3rE/mg+Cu1M7d/
	5mcTwrubAK6IioNjIxJIKPAcl1Oj58q20rtNpwTIyhmMALagmfyVkj1X1gPDhWmwagMfOuKfMgT
	XuQUQhEEN2BCwDQEFqfcos7Kd8LNeKJSXoApV2pZrhBPrFIkco5Ppd8AfZVqdBrrfTv+05C7a8v
	vGtrHv+ofoy5MTjPhzQDxgavnryVBImRCtMgKqm0eI+v0cJ+i29oqtv5CV8KdAfe29iHKyQCwDQ
	cUsuzD7cgtCApNtzpCeStgIX6VRNB5Re1LTSa5BALcr+25/9TEa/mXQPB7mVOwCMEgTDN5uR3R4
	gD7qCwPUYl2FbehXUuRKk0QF4/rJtIjr5sTVr5mLqHynS21JKk9exOD08nQMjPTBKSviPkwegvm
	Bwc/ENH+H/7grhxaIEYnwc8YJzfRFE69tm0kmrjBXS+nvEiFMzTLcKKjewi5b9fYkdCZ1Adrdwl
	KLPatykdYV2xgXdv35SYtiZd/5ELytQAFjmUnVQID9HXv7oKw0eSmXcA0l03Q==
X-Received: by 2002:a05:600c:8b64:b0:4a3:5991:718 with SMTP id 5b1f17b1804b1-4bbeb89563bmr25599105e9.16.1796378750321;
        Fri, 04 Dec 2026 02:05:50 -0800 (PST)
Received: from krava ([2a02:8308:a00c:e200::25dc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm4325016f8f.26.2026.12.04.02.05.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:49 -0800 (PST)
From: Jiri Olsa <olsajiri@gmail.com>
X-Google-Original-From: Jiri Olsa <jolsa@kernel.org>
Date: Fri, 4 Dec 2026 11:05:47 +0100
To: Chris Mason <mason@kernel.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, song@kernel.org, eddyz87@gmail.com,
	memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev,
	emil@etsalapatis.com, ihor.solodrai@linux.dev, rostedt@goodmis.org,
	mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
	mjambigi@linux.ibm.com, petr.pavlu@suse.com,
	linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf 2/2] bpf: Reject kprobe_multi links on coming modules
Message-ID: <axKQe6swZjR5d65A@krava>
References: <20261203202617.31741-1-mason@kernel.org>
 <20261203202617.31741-3-mason@kernel.org>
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
In-Reply-To: <20261203202617.31741-3-mason@kernel.org>

On Thu, Dec 03, 2026 at 03:26:17PM -0500, Chris Mason wrote:
> bpf_kprobe_multi_link_release() hits a use-after-free on struct module
> if a probed module fails to load.
> 
> get_modules_for_addrs() pins each probed module with try_module_get(),
> which also succeeds in MODULE_STATE_COMING. But the error paths of
> load_module() and do_init_module() free the module without checking
> refcnt:
> 
>     module load                         kprobe_multi link
>     ===========                         =================
>     complete_formation()
>       mod->state = MODULE_STATE_COMING
>                                         bpf_kprobe_multi_link_attach()
>                                           get_modules_for_addrs()
>                                             try_module_get()
>     do_init_module()
>       mod->init() fails
>       free_module()
>                                         bpf_kprobe_multi_link_release()
>                                           module_put()
>                                             /* use after free */
> 
> The fix used here is to pin a module only once it is live, as
> btf_try_get_module() does.

I wonder this is a problem in other places as well, like in
trace_event_try_get_ref and possibly other places

jirka


> 
> Fixes: e22061b2d309 ("bpf: Take module reference on kprobe_multi link")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
>  kernel/trace/bpf_trace.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> index 7ad178c3d04db..dbe68a0805db9 100644
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c
> @@ -2780,7 +2780,10 @@ static int get_modules_for_addrs(struct module ***mods, unsigned long *addrs, u3
>  				skip_add = true;
>  				break; /* scoped_guard */
>  			}
> -			if (!try_module_get(mod))
> +			/* A failed load frees the module despite references */
> +			if (module_is_coming(mod))
> +				err = -EBUSY;
> +			else if (mod->state != MODULE_STATE_LIVE || !try_module_get(mod))
>  				err = -EINVAL;
>  		}
>  		if (skip_add)
> -- 
> 2.55.0
> 
