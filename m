Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256167;
	b=aTr/nDzM4yM1FjiBGQRK/IXUY/09zi5OGfgcZoqRH44gXquK1OXJ/8BsFe0SrruAubeN
	 w8ZSdMZcfIxe6lty1P7ltW8oVhX4r5tuOrikgWhKtoSByJphBIrAoJ05jtb9wr9OVdX2R
	 0TEJu9MuGjEkoVD10IsbjwTu7VDoOHUwxWHbS6LuhTvtLWPNMgrS6NGW0zWDXDCwaHhbF
	 wqu4cxEGyyVwhm+X9i3G8Yj+CV9TFB3wcafSgS0OVduiTzHOQ6xLKX9ft68a0kofxR26B
	 bsqgnN2ziUvMO9A5I4jZOOPlMjvwiV7gDf1a3a/vznnfdKlWq2Tff1A2s9Z8pCBB9IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bCLSIf2Z9J+wO16QWM8HNQSZ4nNFg8JxhjC6ddt1k10=;
	b=t3Jj+JIjUB3bEIndGp7jE/wj5ysVhvbX3rekWl77AKoMP4u8/SztCj90YGGF/SRNkKLk
	 I8FOIZTByxcAsQ1gfaaklmWW1dfbLEa4O9wLUZWwlhZMwfcKtX1hgcQPJVCHB+33gNAkG
	 95csel0qXEapTLd3wKWAKz6eawRc0b26530NedkCktVUCjWSYSJFWAjfjQi5cOlYewt6k
	 eHRK0r9AZo7SxrMBRGt+xZGgW77IHBZ8f2OXgF5vDckD2PcnXyEfVyELaFZWvGQuoVDNQ
	 dRNpwjOrmlfr6VdfSZKXE+ZtFA9QnWTuCg5+wW6rO7lVt0hUX7mIvA/b29WR6lxwHJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NyjnCVwU;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4990606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4990606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=NyjnCVwU
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so18251995e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797256165; x=1797860965; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bCLSIf2Z9J+wO16QWM8HNQSZ4nNFg8JxhjC6ddt1k10=;
        b=NyjnCVwUSAtp3hH7GSJa3ELPHSnWNVilhrmmDFDRsVjh/7J0qxxXTu9CdTy5hD6hNt
         GQTEXm0AVI0GvIE5TdgUnV2qLtV0CvIy8SUQAwW32Bv8Ap+2i63/GxLSyyjYIwTyFr2P
         iD6F2wkDTwSC6LebieV7tNXahD/MhNqN5wACfKqXNCZ1knZR+B9oO7vNmB3cTXPwBB8q
         5kXm8Io9UhZNn1kPkzYqVZzvRPZagFhusNw+7ms50PuyY45Bkz4ms1acEacTCAh9OaMg
         w/ErAM+QEK+TfCQDazo0JYwCkJdVD+ey0Ys9uMM9AtCpWD/ugbYUfKDfYvyPqtlCK+Dg
         Ccqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256165; x=1797860965;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bCLSIf2Z9J+wO16QWM8HNQSZ4nNFg8JxhjC6ddt1k10=;
        b=fnxreczHSD3R/+sCuHeI/yNrHNm/jMwJLE3W5i3URY790LEGmThJUAsJDv6Nrt5cex
         k6mCNtHx2wJ/RP1vrRoRGoPfbfuoJjnviT9u/daDhzjrGqj7ffqINsL6gW+cz0aqQ42C
         p+nleTIJvtFY0e+2jhc14hU+h35x15KsawPqk3jOH+DEczLbjOlrrYHR72JEj65YH1+4
         KquDUwrpEcmU5gFU8o52IL6u8aCc2c8Xhs+fN3vP+mcf0g4SEvk9jOKIIaRMeXNeU6oT
         /OaCrxDbKcsnv4BcgKvjq/zwYukkUXRluPk02886Q+tjDXdivHAKwTn1R+WLB8dkKWBt
         RaPQ==
X-Gm-Message-State: APuU4Z8MRLa4wmcf1A0K9f9JL0cT4OamtYKwHiA2JGPqy59kS5npTIMA
	+tU4jQ/Qf1V7pchhqlqSN8yhvfTE6/aU+FsUD/0nBIlG+wjl1y0KD9h+vmXD3aZj4Zs=
X-Gm-Gg: AZFdTZeUEVel/ggS7QtjeZp4r8Sg8voqHhUQmyXZUPkHFY3kVfhVHJVWIUw0xjggJER
	87hJOE4VKckBWfsp6sdddW+wSxDdkqWjIoDoV1gYF0a+wnqsREFNC26RMk0kMD9+OH+8k9WdK36
	NknsO6HfpJMGu2gviVgzZrEnL2nN7cMY+WFG/5HGhk72RMEIuYkt++0HjITufxyGs9+VDuiq0st
	EVfOhU9vYiQ+X+/58nWGrkqT+ZLx7pFcBDzBWOVvNtKXQn/mwY/i8YO3YaqsOqbvl5D3OX3Tq2T
	lhQLprm142DW+xdFBWuxGT1K+HwDr3usc1pQ6VGDtwayJHHtKPymoGfu+9ClFASdtKcXZu9C2I9
	ajNInfHQ3qEsbU/9szpcYzT3pmsiyN9sCi9YYcKXoPHgH3YSdGHE0MRx8Oi4DOppmjRvw8kFdMs
	IPl+Jbm08CoTZwEaYIEbty4s2OJ64DrYkAV80BYp9nIWYBRXW3sEOTaztsCkVMsFMZnL6sxTi7X
	UKPRhw/FNkl8f9ra8bnq9Fqc2MqfgxEqKQYFI0nTiRiVady3D+w0wuo+i50iPn70cKcYKI6PkWJ
	Ivaz0XzCL6zoBktkjSCtXbP4DCb++CY=
X-Received: by 2002:a05:600c:8b05:b0:4bd:8348:62ab with SMTP id 5b1f17b1804b1-4bd83486424mr44549605e9.34.1797256164971;
        Mon, 14 Dec 2026 05:49:24 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89772439sm167025e9.15.2026.12.14.05.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:49:24 -0800 (PST)
Date: Mon, 14 Dec 2026 14:49:22 +0100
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
Subject: Re: [PATCH v9 05/18] printk: console: Add per-console loglevel
 support to struct console
Message-ID: <ax_z4kRkbNJ86_ta@pathway.suse.cz>
References: <cover.1796617059.git.chris@chrisdown.name>
 <3ad60534ef1d4c0db419ea68fb4ce07a7cbcce74.1796617059.git.chris@chrisdown.name>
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
In-Reply-To: <3ad60534ef1d4c0db419ea68fb4ce07a7cbcce74.1796617059.git.chris@chrisdown.name>

On Sun 2026-12-06 20:25:10, Chris Down wrote:
> The printk subsystem currently uses a single global console_loglevel
> to control which messages are emitted to all consoles. This works well
> when all consoles have similar characteristics, but consoles can have
> vastly different latencies and throughputs.
> 
> For example, writing a message to the serial console can take on the
> order of tens of milliseconds to get the UART to successfully write a
> message. While this is fine for a single, one-off message, this can
> cause significant application-level stalls when the kernel writes large
> amounts of information to the console.
> 
> In preparation for allowing each console to filter messages at its own
> loglevel, this commit adds the basic infrastructure to support that.
> Each struct console now has a level field, and a new
> console_srcu_read_loglevel() helper is added to safely read it under
> SRCU. A level which is not positive means that the console uses the
> global console_loglevel.
> 
> --- a/kernel/printk/printk.c
> +++ b/kernel/printk/printk.c
> @@ -3954,6 +3954,9 @@ static int try_enable_preferred_console(struct console *newcon,
>  			if (newcon->index < 0)
>  				newcon->index = c->index;
>  
> +			/* TODO: will be configurable in a later patch */
> +			newcon->level = LOGLEVEL_DEFAULT;

Nit: It is strange that newcon->level is initialized only in
     try_enable_preferred_console(() and only when it matched.

     I would personally just remove this hunk from this patch.
     These two lines are later removed anyway.

     It is not a big deal. But if we are going to do v10...

> +
>  			if (_braille_register_console(newcon, c))
>  				return 0;
>  

Best Regards,
Petr
