Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339670;
	b=BLhuplBzn1E2Z+gzQw0ZAeHC7+lUxxmizwfy2mZJQls8qfXeq9A6ut1XsMj/2Pn4V7eL
	 DtgGzjffe/7BmptMyKWtGmI1nRmOEwWkUfra3vachc+MqEBYVHvg+44YuWcvikD9Gaxyn
	 YkDPSh0IjnR0GSa6Jy1NMoNpMJ2bFzv4JFSHJW6SGGv+7mEfTcOnrepj93d6BEJtH1Zoz
	 T4y8VG3BE3FVRqvd1/guwx2d702vd92+D2mZSiA/OfvEq7V8dTczHOSNPneBnKMojjWgJ
	 +uqrd3AI/dvTyv3J3wp6Xhf2McsHMhGDWruFpyZ5FasMNEHvdQzdJcoIeAm85q8enUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=II7YcOjGAY63NO3s2oBax+gDmewnntP5aWOOa0yNnJI=;
	b=QHHYSVCSfxVGq+qxdqe1BZCCB9iMPVPVtk8/sLwGw0QhzRAr/TT4YfMtvlax6mAJHg70
	 LR5mm5PsNdXKl6WV7YbWtB1JuhF0K62visbPJubeuhVqbtL9iLw7XqFKyCURhT5rolaz0
	 OqsOQ1yHN16aBgZksCLChEmag357DX4IlqOCAtr8Ygho7FBdyp80Zwhh1saG1JAnalpsF
	 u8+jsr9BDJbcRvKCOFg3p6pWsEYVdVV/ZLfN/LwHBzXoECMVBAustXSryzQUCGpZAJxea
	 /IHhSJ70IeIg7ztPPyu0sfjWBerWMU8KJtO77VhvfQFxiNcFc+PKhJioCHw8E95xS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YtJNdSLK;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3F9606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:01:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3F9606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=YtJNdSLK
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso6881865e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:01:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797339668; x=1797944468; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=II7YcOjGAY63NO3s2oBax+gDmewnntP5aWOOa0yNnJI=;
        b=YtJNdSLKK84f7MgjWzswGyRNu0nkOWdi78gPorVy/d/I0MZTaYNNUY7OCacruLGGWd
         EWVkDsFp97TB3bngF+30WkvSqc07aC0tTh/NIoFYtg7/bzPiRz3r4/2tFaWSpAH+YE6T
         NR1zR6Jr5qbex0mFvG0CSoiAzkRS2hzdIsxDhc9Stpw3PKKMFD4L4ZmDUE8wUCgUeXy5
         cXTnBoppYD3KoU8FYEtl+bMUvnG3hC6pstKifamiJMNqUXnFdfcB25NzioiNbFfeXXal
         4mIn0IqigNvf8J21tKbJs9RYZE9ZXCiVcHB/SINS02LJZNd42xtnheEtDdAFYLBRiBin
         T6oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339668; x=1797944468;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=II7YcOjGAY63NO3s2oBax+gDmewnntP5aWOOa0yNnJI=;
        b=aloxiocDclzVdHA2/c66S5tl4rmh3v2KB8UccSI/adoVRg6EFUBOnpp/2df/w3K+xC
         x3oSvckhwuN1eSMRupxIvLihfacE3qxjcmlEEgs8Y3MocDaWcl6iPnxdJZlaDE2k1HeE
         l+JsPdT8VBRFUEqEauFy0ajYLIvJFEY8QTn/iwXjHvVqj0vzRu9X1jJI996EgM30usL7
         46fGrZFo1/2Ad77T0bZDcoUgWKKqew1XIXXjyE5DueT8vwrw0XM+RPO6ex2CuwNDxg30
         Bn+h+wZzKuQNSl4WhQYhlNkslP+W9gFdR9/xaVjx9/6EQGduzcPTIsAEb5s1ve5dRava
         lF5A==
X-Gm-Message-State: AB4q+uHzOQei1ulg/KLRpuxhSsDGaagO76La/cqyPaJ4Nen5PYN3WXh3
	of96uUuVkDwSraitSJqNnVAIpSEWZODfOCJng7y+0SDKQaMlniCzFEYqt5QKmM7n2ps=
X-Gm-Gg: AZFdTZewX4gRPEKaroUKGSTFsH8YNWIDn2cQj5Q/giMfe4TNF7IxXV1eOI0Cs4mZpUH
	P890qxWrzKbgx8EU32HaKpc8yjESBSN17SebT4P+n/f8TAlOA5K2z5roITagyuqPZjQdEI4hZgd
	cQfVynlsNDt5Lmt8LOTitHsdYKvy5EIQVpHirvb3QcXSmNvOpzOEvkEJwBKuesPiu4/dHskIksv
	bpzkwf9h1nnL/FpVSC7YhhbZ9mzdzstvtlAvdTWjW0P731+H9zFXg/25PImb6sF9Eu3xdoD+nNs
	aCuu+NS+2l1oYwU+p341S4RRG8MuNzhnoB9voBZdq2eBX8O/6JARMF8HlnsLJuttnQLchrMzk5f
	N7VnWPNZGcMGMDAgICSd/f3xkjiERTcdvYSH0bXaqhmCsMbND5riA8yqyQ5Lh1PzadPeWlpgIrD
	oHfmX9Sac8MIptLFoR7xbq18Xr9pUSwWmInVF6e+YFaY6Yauf156FCV5VmNndtk9yUHlYqzuX5I
	6lDy4cTgvYDbVQ1YgESJSOhDSWSsRZbJllzbldZKHuuymIJc1mHl4LIqS+cpsoYl3q0QB50dJna
	Gkn27FjeGuFmaCqcpET87Euk0NYlLHTGUOETNSciA4XUFx3aiP/pEPdCSE81l4fJ3tS3f++Z/CK
	PQ1ha/ahJUOwt
X-Received: by 2002:a05:600c:4686:b0:4bd:8248:bb01 with SMTP id 5b1f17b1804b1-4bd8248bc8fmr106798525e9.20.1797339667612;
        Tue, 15 Dec 2026 05:01:07 -0800 (PST)
Received: from pathway.suse.cz (nat2.prg.suse.com. [195.250.132.146])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc2144sm46080475e9.8.2026.12.15.05.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:01:07 -0800 (PST)
Date: Tue, 15 Dec 2026 14:01:04 +0100
From: Petr Mladek <pmladek@suse.com>
To: Chris Down <chris@chrisdown.name>
Cc: linux-kernel@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	John Ogness <john.ogness@linutronix.de>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Tony Lindgren <tony.lindgren@linux.intel.com>, kernel-team@fb.com,
	Joel Granados <joel.granados@kernel.org>, printk@lists.linux.dev,
	Breno Leitao <leitao@debian.org>,
	Xuanqiang Luo <xuanqiang.luo@linux.dev>, kernel-team@meta.com
Subject: Re: [PATCH v9 08/18] printk: Add synchronisation for concurrent
 console state changes
Message-ID: <ayE6EKwD0RpJlxaM@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>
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
In-Reply-To: <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>

On Sun 2026-12-06 20:25:18, Chris Down wrote:
> The syslog actions SYSLOG_ACTION_CONSOLE_OFF and
> SYSLOG_ACTION_CONSOLE_ON currently run without any locking. This creates
> a race condition if two processes attempt to toggle the console state
> simultaneously.
> 
> This race has existed for donkey's years, and it can already lose the
> saved loglevel, as shown below. Upcoming changes will introduce a second
> piece of state (saved_ignore_per_console_loglevel) to be saved and
> restored, which would be lost in the same way.
> 
> SYSLOG_ACTION_CONSOLE_OFF and SYSLOG_ACTION_CONSOLE_ON are only reached
> through the syslog() syscall, so they run in user context. That context
> is allowed to sleep, so acquiring a mutex there is safe. We also already
> make use of syslog_lock in SYSLOG_ACTION_SIZE_UNREAD and
> SYSLOG_ACTION_READ, so this is consistent.
> 
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -1900,16 +1900,20 @@ int do_syslog(int type, char __user *buf, int len, int source)
>  		break;
>  	/* Disable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_OFF:
> +		mutex_lock(&syslog_lock);
>  		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
>  			saved_console_loglevel = console_loglevel;
>  		console_loglevel = minimum_console_loglevel;
> +		mutex_unlock(&syslog_lock);
>  		break;
>  	/* Enable logging to console */
>  	case SYSLOG_ACTION_CONSOLE_ON:
> +		mutex_lock(&syslog_lock);
>  		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
>  			console_loglevel = saved_console_loglevel;
>  			saved_console_loglevel = LOGLEVEL_DEFAULT;
>  		}
> +		mutex_unlock(&syslog_lock);
>  		break;
>  	/* Set level of messages printed to console */
>  	case SYSLOG_ACTION_CONSOLE_LEVEL:

Note that the race can be fixed without any locking also by
forcing the minimal loglevel via a global variable, see
the POC at
https://lore.kernel.org/all/axhNCyVB6UzOxJe9@pathway.suse.cz/

IMHO, the right approach is to avoid temporary manipulation of
various loglevel values. Instead, we somehow need to define
ordering between the various global requests to make the consoles
quiet or noisy.

That said, feel free to keep this patch in the patchset. We could
rework it later when resolving conflicts with Xuanqiang's patch.

Best Regards,
Petr
