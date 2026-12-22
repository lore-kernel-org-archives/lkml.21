Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955949;
	b=g0Xbsy3SVA6hLYstF37wsxH+xpTrkOBQUMhgVHtwigG39vIs+PY2wgDJqPQ6SoLeow+i
	 fOkrLmgUPBdE8npApQHFW3r7jA0LrXLfFj2ncgiXsVxBjPPZOu7bu40AOV8IZV4pWjIGP
	 EhSe4bzKWGiFixpTCmhPiUuezlM7/qHzKJ5nlnXIbV+4TpMf+5+Xe3/uyxBvhASBElWX1
	 vzgSfZjRyREIJxmctdK3mr7/wY0F7ezPSl7/5IYZkS3ixGi9FGITCYPy9ZBdGuWIJ+Fd3
	 caKO3stsXkIg4+W9rszFMoPe216TzyYA77k9Ye01k+W2GNQB0vLDlUbfiZXsQcDMizA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=OFlCU4EsI3ICPCGUtE97SB0aJtEpci/IgipswMdFQwg=;
	b=ycZEjL/nv2VOkxSDi25nGLJ1nHWaK/VXOJr02D9SC2jfFOFRDhcsrdFRvrsvIt7eujDz
	 ActeUX2+STLNXrlMN7GEB9bwhifVh5wqGXMP0fHjt9ocPeGr765rWGFYfitqOAQPa07RZ
	 putzrt7Cs4aCYYfVrRXdL57memzlYSYG7EuMzsKlP7aWMsHhqiTQESqTvEObk+AuhjwPa
	 SDENZjs5TjUAooIq5xkDk3gHvZ0Ciz6/pXftlEUDExk/y76GUkjZbqAtwdqxi/t/1moXJ
	 4v3Ll+NDSPE41hqgz0LatsnAFnkiNOiiY1cer7qWtepCuFPP7KjuW6ASCgG8LvR2CQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fFHsDYRJ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37BD7606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:12:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37BD7606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=fFHsDYRJ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so8362745e9.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797955947; x=1798560747; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OFlCU4EsI3ICPCGUtE97SB0aJtEpci/IgipswMdFQwg=;
        b=fFHsDYRJjeYc9mMEN0tzDAktd7dVuDBjraZc6tHQqQRvZXi0P7jxMIelWwOfSpgP+4
         usc5WLaY58jspKI5ESxJfADp4sJ7WXiH9gp37hvnupkLoLDpHHREFEkyiCLyleDTPcjx
         GFgc7vdPeynY88RwUB6E+Ps51WBuPphlpa9js6ck5zgGPv/Rjbn1w2DajJqJjeg8bfaD
         66zd92PHgaylQbS057Voi72NQhh8/6Ezr/beOxoSkdbPapkVhh+W2r/hSMp18irlCIW/
         jCB8A1Ekbf1/x4N2Yr70Juvgs4gxGMA6UQFy1+ZRpsUM//nxK6fPV46QY8PiGSJ4qW2B
         9RlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955947; x=1798560747;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OFlCU4EsI3ICPCGUtE97SB0aJtEpci/IgipswMdFQwg=;
        b=belqS4iLhKEYAjoj6L73KUxjHiTYbAWdVg2GpdN+MJdV2xiR1TDOJ+bz4kuH9/tu8c
         EcAZcfD/vjWm8Ec11R5WF/PXAD/4EsNUh1q6W5bfd/rk+DHnzHkL2YTLMcxMcRPvwSmC
         H+N3A/+LoGt+EBpENp5aWc0/Qa2bfSGoxxSw5jaua2mqyCmoCSbwVvsrn7U0BJICSwQQ
         NekDXRGJ4ZuqXJ3mQhEu/GXWOkahrmVd/CWlaANpXlmvUGfEOLVOkxX4qpXs1tSRh1AR
         LU+CHHDwgvfVvKjsjdxnvZsgq6HbgG2iFnA5zu256Rzck/Go4pEuiJHr7oXH8j6sdNM1
         VgNw==
X-Gm-Message-State: AB4q+uFyfYJjSQj4E38F4xLlr4lFB4kXKZLspVTK8i7A1RDHC93ll57N
	nxQ02g/+1cofiZE3WTjOBruHZR9ixNz+SNhJ9dpoguuxDyK5dO4H+9c7cvIbhrst5RI=
X-Gm-Gg: AZFdTZctdImrPo6On1CWfIw478xH6h3xUr6wR01/eNZfBBKEcsr+GC+JSj+JYhEk660
	0Q4AmjolZA+EK0PlsNvXM8XqKn5c7flPUSAjs5VL349fl4Z+W42jIFZKQQvtS2RGELbU555dSmi
	KvBI1jGi71FQjkHP3u4ZNWipK4f27+CrIjZZmT4+Zo8yskuWhgxxLFp35GegZk7F1QhpEI6bWx/
	EJ8NZllNvhDsYl9ldsdBAOIp7fUgXFeObgj0wuV4bGtzLqfwjDvz5RnmRw3IIavcW7ofT0sjpnK
	qmsI05qSOjuj7vQsJ/Elp0PmVUfdVj534K9izPj0ElPkfsYrJ8xfpmfpPkus44PgmPhUxLKamxf
	bx2GRbuzlYUkWB7DYCdKO9TQs/doIOEpGFQmyoxUkyV9WkN+7Ojv1ujtSEf1uyLC2OtkpNpebN1
	v096rSV5JmOxUJAyB+DV1lbT93PjnUddwTIska7UzHgDtoHtzcbvVSxXpahjh8B5Av0UDrGdexx
	6MOU/cOwpR9Z1M8M5FekuUng+j9gP7yvYtliseVOzBo9+Q88kXpr9OpswjZXGSEXxym4gpaSfTa
	9FaDU2gw8jl2b6hzJdMC6Is1vHMxXLmD/G+d9Onr1esO07zJnw79OBKP3ZBqIAVT9aqhPp2vTA=
	=
X-Received: by 2002:a05:600c:3150:b0:4bd:93dc:56cd with SMTP id 5b1f17b1804b1-4bdcf8cb7demr51136115e9.13.1797955947583;
        Tue, 22 Dec 2026 08:12:27 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm106455145e9.1.2026.12.22.08.12.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:12:27 -0800 (PST)
Date: Tue, 22 Dec 2026 17:12:24 +0100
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
Subject: Re: [PATCH v9 00/18] printk: console: Per-console loglevels
Message-ID: <ayqhaP_JnQ0W08Bs@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <ayKUJxABGgdCBE_8@pathway.suse.cz>
 <aylC1ISoM7C5ECnq@chrisdown.name>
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
In-Reply-To: <aylC1ISoM7C5ECnq@chrisdown.name>

On Mon 2026-12-21 15:16:36, Chris Down wrote:
> Hi Petr,
> 
> Petr Mladek writes:
> >It might make sense to implement this change first. I proposed
> >introducing "force_minimum_loglevel" variable instead of messing
> >with the global loglevel. I believe that it might help to solve
> >some Sashiko complains about the related code in this patch
> >series.
> 
> Sounds good, I'll do that in place of the lock patch.
> 
> >Great catch! I think that we want to do it everywhere
> >console_verbose() is used. So we could do:
> >-		console_loglevel = CONSOLE_LOGLEVEL_MOTORMOUTH;
> >+		printk_force_console_enter();
> 
> Agreed on doing it in console_verbose(). The problem with
> printk_force_console_enter() there is that nothing ever leaves that context
> again :-)
> 
> From some testing and code reading, after an oops which the machine
> survives or a lockdep report every later record is forced onto every
> console, and dmesg -n and dmesg -D no longer have any effect. Today one can
> at least lower console_loglevel again afterwards.

I see.

> How about keeping the loglevel bump and setting ignore_per_console_loglevel
> next to it instead? Every console then uses the raised global loglevel, and
> both can be put back afterwards. That seems to work pretty nicely in my
> testing.

Another solution might be setting the "ignore_loglevel" value. It
should have the same effect. And it is just one setting so it would
be easier to revert.

> I'd still prefer to do that on top of v10 rather than in it, but please
> tell me if you'd rather have it in the series.

It would be nice to keep console_verbose() working even with this
patchset. And setting "ignore_loglevel" or
"ignore_per_console_loglevel" should be easy.

But feel free to leave it for a later patchset. It will take
some time until people start using the feature, ... And this
probably won't be the only remaining problem.

> Thanks a lot for going through all of this!

I want to say the same :-)

Best Regards,
Petr

PS: The response time for v10 might be longer. Many patchses have
    accumulated during last three weeks. And I am already scared
    what I find in my mailbox when I open it in January ;-)

    Merry Christmas and Happy New Year!
