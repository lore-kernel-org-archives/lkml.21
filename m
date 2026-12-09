Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810967;
	b=KfWm8mlPrAqTkdGE2/DDc5uO0LgjMMItzX7+WxMS5zNgD5C97d8v55fhlOiBqQNR9rJv
	 AOqYzwRG/zI28VxWTUrTemIW7JcJkm2s4JRIwOoIDGYR3z2wiuefBh/TiYQ2+R9pgOOQ2
	 XFXyW1aqHot6l/f0Z7cecz2GLAMNixNs3noZypbOIbJNTDv03xEfrDlftPe9cJ+QDXxTi
	 cIs+llcVESvaYdK4IE4LD6Yw4rLqxjwYXrZj1iAMlSYzrtqCEygxDzP0lTOKdSo8zNC11
	 rEFD9fOEBWNGz+2UJRULBX5nG/81Z2/owljo+Jcef2pAcap/7ToM/NVeYfoBrVE0ZxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rni092F1AZnhctCKmPLGk+ZVwURPXVdgXRoY73GKtwg=;
	b=ML78hDxBetE6WQeWnA7TwCmP3CJDmWRQk35fIpTQvClcpYXY61jaDtM72Hw74Lfv4/3N
	 7gafXJSsgIpVduVVIFark6BYrAbI191jSb0o1UKXhVeC75YLb6sCLd1zFigGt/Gmd2LaB
	 cyrVf21LNOOtXROrsqMN54W8VfnDYXYI54sHE0IqN4trQeW1h9k3YJhU4x9ijQ5mibP0w
	 jcNUyIYlDcYh70hY5TY6iFeuyQJwBEGKsS6ur4oAB6WnGxeq4VvHbLXfWgAHMQybzysa2
	 dnYQUC7gbvRpRI5KfevTZSnzq+kLoX1/3h03eCSktyH6mfk6e0zKf6x8yUt+CLK8zow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=av+bcvwl;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DADF606A339
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:09:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DADF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=av+bcvwl
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so428012f8f.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:09:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796810965; x=1797415765; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rni092F1AZnhctCKmPLGk+ZVwURPXVdgXRoY73GKtwg=;
        b=av+bcvwlQ2hyZwwWlkfq+CZvx2LMqh0/NcIc9CCpIxtyWktl5emQOWEsUiTMccyDcR
         Bdadx6FjkfKUqBUbc2VuKrLkzMKA9xCL/gSvhQE168z823im6tnNX/yRWbnh75APEv3i
         jq5CDbdgSLLdxL0myGQ31e5TgpBAx/c3aT+os6JIJ+Z2GyIYZVO80UgUYEXrG5q+W7mm
         BEh77XC2QkW+49z7hz67AuVgVeUukF1QWQeI+YeLPoUOham7Q2ICSacocakxSdU71K5V
         Nn/BOc4n2pIV6CdlzUQNd6f0ErigK1ay0MQUfDzhMy8xkGyzjWSc3xu87T3CHnUU+3V/
         rBiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810965; x=1797415765;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rni092F1AZnhctCKmPLGk+ZVwURPXVdgXRoY73GKtwg=;
        b=GPlBUBbygdafEirteL5ySHUl+0kOTayX/1Gsy/9R5NGNPJoyWhMTR0FGZMVE595eu9
         IXPtmX5mqCKLPyfMtkJW4lFmDOebppKmtEOn5vKWk7WSliyOTEQRmv01y5aeR4vXw1or
         OXsf1ETFBLO3QChQO8scSH3jQY3LHBN8zHlvuao0s/VhQXfYiwSapFkKR+rEqkAv+nTB
         Vt/XeqxaUdkVbP/Sho5wsDRUwC36lYEHII+E3K4EwP3PEBsk4+vRBj1WJeeanPAdDo6Y
         YILDhw0R3n3MyQZdF36JtpljIciWKGYRNenBCJ9fu5O1pMdUnk+JoT3sb9J3sJDK9YQH
         5+bw==
X-Forwarded-Encrypted: i=1; AL+hErEJll7JbX/rnAzuqQw8Wz1ooVnakqX3cgH1JB7jag9dheFiNIKTMkSUsa8jkGhf5H/QSm+4NZoUWJfjlvA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HROXpYTb7qsHmdd6d1DmHvVI1dHwuHDPuRLwiWhdR7INW6wgJ
	9RMJNh7q1YWS+5AoCHj2YNljHFko649xegx+BPOtJxvZJua4dOqse64N20+TSH8eWsI=
X-Gm-Gg: AZFdTZfFYn7HPvDFNj0SeATbaS86VzIQo5pQR/pZy1KVL+rgHKPjcN29YgRxjCG6C3t
	a4QtSX2ftYpXOtK0qqnYZzjiBRYbrqb+n3U9aWfsWplY5dGT0lWHtz6oYUn94k7w/PO7ZYEErp4
	+pMKwKr8yEdcrf6AuSwbHzgOrnfgYibY4prjsd7nc0YL6z37SVwsSGIt/jbP5Z9uXxsGQ4xqosi
	jVJsV8a68i/dJE1GAAPedCMm1VG+2exFmtRFMGH3VrssrSKPcNuq68e8zMLVpoagv94Zd6altkX
	KkLOJr4sKgDLUdoNgL3vMtoGec2wqDE5bjxRBU21jKqV4PwB4ht8ziBZOY/EJzeyx13jlETwXvp
	chc7AyvWKiv+e1aJPVBcR2XFZhdhmR+KXjL5NBAcb0HO9ZN7/zMl/1DmGOMnMV7kAGpm2jl/FMo
	koKAWBDXRgB0flDU/PtRDtICy0wxBhQDJKRAd9udcOLL2H2QwurqkfpAB66gkGtj/DyEEvocw9w
	V83/R0f85PdNzh2dlxGZm0fPZJqmue51jjhD3/yrPVR3BxtQkHExZZDyLxCS7BrSnaMdpCLmioz
	boyT3EWFpEPTq6wylqoU
X-Received: by 2002:a05:600c:3b04:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc0ed410f9mr42454135e9.15.1796810964906;
        Wed, 09 Dec 2026 02:09:24 -0800 (PST)
Received: from pathway ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6bedsm5684853f8f.1.2026.12.09.02.09.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:09:24 -0800 (PST)
Date: Wed, 9 Dec 2026 11:09:22 +0100
From: Petr Mladek <pmladek@suse.com>
To: Joel Granados <joel.granados@kernel.org>
Cc: Kees Cook <kees@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Jianlin Shi <shijianlin11@foxmail.com>, akpm@linux-foundation.org,
	vbabka@kernel.org, hannes@cmpxchg.org, surenb@google.com,
	mhocko@suse.com, jackmanb@google.com, ziy@nvidia.com,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>,
	John Ogness <john.ogness@linutronix.de>
Subject: Re: [PATCH v2 3/4] sysctl: Disallow partial updates for erroneous
 sysctl vectors
Message-ID: <axko0hhhbIgjnLfa@pathway>
References: <20260814-lklm-partial_ctlvec-v2-0-9df50d26e477@kernel.org>
 <20260814-lklm-partial_ctlvec-v2-3-9df50d26e477@kernel.org>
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
In-Reply-To: <20260814-lklm-partial_ctlvec-v2-3-9df50d26e477@kernel.org>

On Fri 2026-08-14 12:41:14, Joel Granados wrote:
> When updating the kernel sysctl vectors there is a chance that not all
> vector elements are updated due to erroneous input. Use a staging
> variable that holds a copy of the vector and commits to the actual
> table->data only when all input is successfully updated.
> 
> The staging is only for vectors; cases where table->data points to a
> variable should not be staged as they will not be updated on input
> error. PROC_VEC_UINT is not included because UINT arrays are not
> allowed.
> 
> Replace first with nr_conv, incremented where first was cleared. first
> is exactly nr_conv == 0, and the counter doubles as the number of
> elements to publish.
> 
> Example of behavior that is being prevented:
> 
>   # echo "4 4 1 7" > /proc/sys/kernel/printk
>   # echo "1 x" > /proc/sys/kernel/printk
>   -bash: echo: write error: Invalid argument
>   # cat /proc/sys/kernel/printk
>   1 4 1 7 <- incorrect
> 
> It should be unchanged ("4 4 1 7") on error.
> 
> --- a/kernel/sysctl.c
> +++ b/kernel/sysctl.c
> @@ -663,22 +683,31 @@ static int apply_conv_on_vec(const union proc_vec_conv conv,
>  			     const size_t buf_nbyte, void *buf,
>  			     size_t *buf_left_final)
>  {
> -	int vec_left, first = 1, err = 0;
> -	size_t buf_left;
> -	char *data, *p;
> +	int vec_left, err = 0;
> +	size_t buf_left, nr_conv = 0;
> +	char *data, *data_stage = NULL, *p;
>  	bool is_unsigned = data_type == PROC_VEC_UINT || data_type == PROC_VEC_ULONG;
>  
> -	data = table->data;
> -	vec_left = table->maxlen / data_size;
>  	buf_left = buf_nbyte;
>  
> +	data = table->data;
>  	if (SYSCTL_USER_TO_KERN(conv_dir)) {
>  		if (buf_left > PAGE_SIZE - 1)
>  			buf_left = PAGE_SIZE - 1;
>  		p = buf;
> +
> +		if (table->maxlen > data_size) {
> +			data_stage = kmemdup(table->data, table->maxlen, GFP_KERNEL);

This prevents serializing the update by a spin_lock.
Have you checked all callers, please?

Honestly, I think that it is a ticking bomb even when all current
callers are safe.


Background:

I am reviewing a patch which wanted to call this code under a mutex,
see https://lore.kernel.org/r/20261127071548.333115-1-xuanqiang.luo@linux.dev

I was curious why a sleeping lock (mutex) was used to serialize update
of two integers, e.g.

		mutex_lock(&console_loglevel_lock);
		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
			saved_console_loglevel = console_loglevel;
		console_loglevel = minimum_console_loglevel;
		mutex_unlock(&console_loglevel_lock);

Xuanqiang Luo explained that it used the lock also when updating
console_loglevel via sysctl and that it might use "kmemdup()".

It suprised me because I was not aware of allocations in the sysctl
interface. IMHO, they are not a good idea.

The sysctl interface is asynchronous by default. I believe that it
creates several problems here and there. And adding a synchronization
is an obvious solution. And limiting the synchronization to a sleeping
lock does not look like a good idea.

Alternative:

An alternative solution might be to process the input in two stages.
1st just try to process the input without updating the give buffer.
2nd process the input once again and update the kernel buffer.


That said:

1. /proc/sys/kernel/printk is used as a motivation for this patch.
   It is a horrible interface. We are going to get rid of it, see
   https://lore.kernel.org/r/7ab03b2dd9ea37d81c47502b64bbd59c4b6a9eba.1796617059.git.chris@chrisdown.name

2. We will likely remove "saved_console_loglevel" and won't need
   a synchronization for the /proc/sys/kernel/printk interface
   in the end, see
   https://lore.kernel.org/r/axhNCyVB6UzOxJe9@pathway.suse.cz

Best Regards,
Petr
