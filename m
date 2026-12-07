Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645631;
	b=o+ipiKHrWR/it3eDI+fjHoA676j6YPxCkuAZhESxO1Jyqpok4JuC4ahR75r3qp5lGtem
	 BanqkcSXRQ272f9mmk7mrsgfcketAwfTC22G5ttvRlwOZeD9z00hIehFDYX08rQWwjosy
	 iw4fsBXJ06kasVU7L3+LzHJKzd9sIJ/fldEH6ExYCIbL8tRJThoh2Gadd4+7ph28nSNC5
	 ZbYu4dYNqfW0S6zcqK/sEOsVIuWbYwYdgnXOg2Oz54ePm1u+M+D8hYG6Hr6sWqVFBdJgW
	 DqRNpDS4U45bEsIJEPAZ3bl8+IIxSGX8sxLv5rA6fv13OOS/7KWzPXpL//DUXcenERw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
	b=0N8aJAXQlGLXxyU17k26A1+p6wUhGGOmI5JqAn0KFbq11iIE9IPEYcLxgY60oIugFlQf
	 gTSOWGuNQL7lUFiqOGuoZQ2kr4ze0UsKgMai9cBz4TaM4iWxSYNd/xvC94Zlz6U5cJWmM
	 47W8kSSqQtw9llFj85vdzyENeFRlzMVL3TZbwEzToLyT30cERU9XC5ZHCcgwukUQeQ95h
	 sor2GucxZzaTlqQ8wj4RFI7MswbnQ6j6VEiWI29m9CkAO9k0jRMfkfVhqgeruxAI90GMQ
	 2p6/JTsQBUZPkboe8+cc1EoiRM96skgoq/JszroMpKu5R8RA/pNxpkomxWEzuuBcrGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="NKw/MlIZ";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE975606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE975606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NKw/MlIZ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so23190115e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:13:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796645629; x=1797250429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
        b=NKw/MlIZpJacZmlBDXiFJkR5baBWZV+/xeYDoh2T8bNqXz0GcOvJsztOGmN2MeoteI
         3InzMVe13Oml6G28XWmlAXVtXmCaXoqJDOZHW+YCw0i/nFd0Yx7qn8csXGwxmxL35ypy
         pcihJtDtvsgvuya51lQdltW/ksTo0nT8wF8dCNtye9GL+j1bDWfd4PObrA0D2MsX57o+
         zMVXVMk2DjWdG7Y3ZhesJNHu5QCZxV7JWwYoLPbyfEDl2wTRl2XsUBEbZiMdtrFuHRuD
         C7e6LUn6mOUhsw6W0D3W3pRx2OKKRtkhAAGU43fnlXKbFGu+zPqeWoh0u3L5JBjcgm9X
         jluw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645629; x=1797250429;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5J0+1MEB+vLtCj/kAXdWZIzCAVLGs00640frMHET5GY=;
        b=yBxUTiTk64FemRlX9soY1RMFk5Oq4w/ztyY+ZA2xK+h5fuJiTVCV7yGih8w1ZK6LD5
         nCHy6ZBGER3D9LXmk5Bk5Tw2UchmUZXsORJvMv51dxuHQRO7BF3Ik2lCKpv6w1Q52QmA
         Hrxu+o2fzntC1e9Zuqknia+4soJRrJ9TgAM0XtVVdfdXZCaY1UY7n5WxF200o+U2hu/x
         PKn3D7MuRHgzmp1k8C58f3JyZ6ziY6OWoUj4I+HX0MFMChCBy/OEG8KKe9boL6Et/k6E
         fAC/egLgaEX8Ax2jgxn6uSpDKM3rluF8RNjaNZp39Wi7bfbvdSPuQbK4/xuP7t8lbxWY
         dCgw==
X-Forwarded-Encrypted: i=1; AL+hErEpRjyvWZnw4zfKyt91DWETZcYcxnMskf6YDh3NHcw7EwO4naQHQexQ9QgF1m2RvXXLT1srG8C3gawPadc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8s7gH59j9+xiYNcBIZ6zhNlmqxMDFv609H+gwIPtcDSbTb5jTO
	u0VvuSUc6SpWm08VcfWzcV9Ww0MYuEFrc7kNVHhYGDvypXpH0WdxbitsYZ9klKigXPw=
X-Gm-Gg: AZFdTZcf6fi5KzHFG6QDIzzTfq4ZZwQBDeev4C/kzl22GkuHUsHabZNswBq77Ti9lOy
	jKFGzARnLtNl87DkNS94lOvZoRH/ro5ETsj3Yc1YjJdNwWwPfF0kqExLtyPcRJ9pM2GPBCZ5Uji
	PHYiGRHy+CG6bVHIkLR3KMV7eIeHu2V4tT6qg3YEuGAkuBGGY0Z7gqdmIY1f7sv83dl/Yvbxch6
	OtXP7zOxa6nqUe5ZWs64Bb0yIS+NcdSv0xvAK0vy+06MCFksaq2QBGz004FdJuTQHqf5wrpnfvF
	DsK/mhzzlxNrGPeh2/w8kL/eJYHhyyBEA7ok+Lsi2NrhFBFiHFdqkjpl7IvxJjcPMk0UMYbifUE
	2u8Tvf6/Jwq1DNY0R7GrREyjkzC9WCZBoTIrZOa+RRSywDL10Fios/Q1OMwtPifGoyNvdIehK5b
	OTLlZB3Mm7/2VqtYV6SGU8Mk/PPkV/TGnElreBCytkgZeh8sI9Mz3rx7zdzRt4B8HADCoH/vlXG
	VF5mthJIzagNUjIPtzlI5DXX45eZmPsdJsqe0kTGGrQYi8VDSeec4RiubUq0h36fdOYnTaCRwUO
	rw3S1qZsSAyYPAUPV3GzqUormAg6FiI3Unb4XYoCOA7g0nyGIr7E0pHG5zkinSpM
X-Received: by 2002:a05:600c:37cd:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bbeb8eca86mr206030135e9.28.1796645629288;
        Mon, 07 Dec 2026 04:13:49 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm23757094f8f.22.2026.12.07.04.13.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:13:48 -0800 (PST)
Message-ID: <9692cd76-c689-49f0-b2ca-b86bb89d0320@suse.com>
Date: Mon, 7 Dec 2026 13:13:47 +0100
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
Subject: Re: [PATCH bpf 2/2] bpf: Reject kprobe_multi links on coming modules
To: Chris Mason <mason@kernel.org>
Cc: bpf@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, jolsa@kernel.org, song@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, yonghong.song@linux.dev,
 emil@etsalapatis.com, ihor.solodrai@linux.dev, rostedt@goodmis.org,
 mhiramat@kernel.org, mathieu.desnoyers@efficios.com, mjambigi@linux.ibm.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261203202617.31741-1-mason@kernel.org>
 <20261203202617.31741-3-mason@kernel.org>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261203202617.31741-3-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 9:26 PM, Chris Mason wrote:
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

The checks added in both patches are mostly an open-coded implementation
of strong_try_module_get(). I think a cleaner approach would be to
export this function from the module loader and have the BPF code use
it.

-- 
Thanks,
Petr
