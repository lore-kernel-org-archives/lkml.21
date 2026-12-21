Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866177;
	b=m2KJM/8SXj1AYMVPa7NNfrn3yYbSIQN99GAfWvO8j/DTF3Dx+Elv4t1G6gWSK5CICcUS
	 npDXaBxBqo5H8lYQow8lX8W5xJsMS+mCVS+OJK+otkQ2lKJci7o0CJ/uw2Pm3krFVFewN
	 8s5gHSNY1W9ShH+lIAdSijRaiNH6ek+ihRCiwhH8yH0ti+ByCtGB7xHGbENQiaYboONyz
	 wwvwH+IqSLFEdD24iC0YJLZ2kMCsJgGJUzu6sIjQfMNPx49HIrq2sgWvnDaO1VVhw3OXm
	 lKl44gw1ZUfD3CFKKnepZTxsHUaHhTn2bYRJA7J4L7GBF31XfJXENovBXANu8afiKQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=2nwMPBaCPT8HK09po5tZWY/CeMgoANenPHQ2incnVys=;
	b=zi2b8svZWwk6sBvjI9p1m8jjxTZGLzLxgCK0njizilBsQZ+et9X1GhsgQGADoH7bv144
	 Uuj9xWG7KNvp4h6XG4x6GYDG4rqOA6rYNCetGhZ4I0PALDqPhrQ7cFyXs6Ovt1ztbRiE+
	 RmSppGRledh25qpk8pQSoo+AgdkDPLhyGyUox7q9e1zBpuVKhW7oo8Ti5H9LP/ngay+Ks
	 oDlT1zowOicuHkG6sKgWsXviYFJfor2nsdT478gPvNbZ+il2VugIb2VfriOwBiT6Q1YIW
	 qPHixs7XOUdBowgb+S2QefQLgvCLmqJy0onpGRNiREVZ2VaPfxeL0ygOJRAkAT1+Zcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aPc+Vqq2;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06EFA606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 15:16:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06EFA606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=aPc+Vqq2
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so10712995e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:16:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797866175; x=1798470975; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=2nwMPBaCPT8HK09po5tZWY/CeMgoANenPHQ2incnVys=;
        b=aPc+Vqq2NE18wbZo4St9mFLU6QBWLiA/zEYl6uUbJGYkZupJtJ/mRiOPcirhy96c20
         SAbLdHZA5zKydZsBU7e6+994nEVNndwIbZEqUQFugtlCpdG6gg1gwIPjpsR9jQsPAxAg
         UQz7nrw9Y7LTFvVRxtElaxP+HeWL2SsYYUnMA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866175; x=1798470975;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2nwMPBaCPT8HK09po5tZWY/CeMgoANenPHQ2incnVys=;
        b=XdTM5d11kOX5U/Uby0PlydBkJf+b2rvhPygQYoaRMOqRqAUeERKQW/z12JY0By0lUf
         s7g0p2xz/7QfUSDrzsoco7/Hiu9w8ouExO9lFP/rka5fgKaOTDlfb6htE/8FAhjqDQw6
         Ffy5LD7byIwSQneSqTpMKMrH3nPUND7xjhaMDVASoXW8rZc0PMOiFjVLCJP1ykGsF12A
         TQQxlWj/8ScIo+Dyyu4EMJoOAfFyDw5FWfGm1Dw7iqFQ/vQDc/pjYImS/RtTiBgtEOGe
         0ldQK7eu2wTh4cB3bMPTXoMGNCNGV4aJ7OtXIa4TEJGKJf+jFkRz72zYfNlFW1iFrdXf
         6Kcg==
X-Gm-Message-State: AB4q+uGj9JLZvfTbZSg215j7iUX12udMjytppi6uTLaJbsRMUQt6TL7B
	G8Ah7eu5WBFGyJCNQf+he63Y0f69mppf/ErID5OId8mnUvF0gR4w7ureoEmzeC7M76Q=
X-Gm-Gg: AZFdTZdLcBoWaohqYA4p/Y0w5JpFZvEMeUA85XLoIhPqSQ5a/giDEH67IOw+2R4Rnhk
	PPl78CCHqb+s4glbuuKLmkmvN8XVkupwNkcyox+mCO3+s6xGvarmjaucRNxq2EzxQJyI11Zxx+2
	7f4xfhrwT8PCk5STFGPNfP4wRR/ybkftdjBdGNzjc02oEHCYQLFHZjYFJe76LevhPSnRGMt3Wf6
	WTYhG7Xl3YNaDIAe2tThmrMhVlC8m/6pKrZoQIYw/4W8s824+HoMrYoqtYtCbly4dxNTn9jw45d
	ZFUzDwJV0ANPT0mM6FBP4ZLW7ZELN8AYdtSAXs72bGib4yBwd2a2c0wLMtvo0xxwK2bHWkimkic
	vEtqlj06ahjf+ATFw+zYCyj4eEDDJoy5l1WiKjt8lAFfOxjORL7y6k1QOqV0VD9huXxuVXT72Yd
	FHKiEkIpq/mvsx8Jg66X5DYuwa7JTIHZaVfvbo1/9mUV8KfV48XNlMz6tWolA6IfSPzGX01WVx4
	ffDi1MipT2GDtH3Yw4/TxFul3fqvSF0cdjQcX1oXddEKGNg79V9wT7vVfZAJw7JgXMVAHbWUgvE
	bxv12Lza0/RYQBvpwVrAXrUqGcCOAZwXEdnUJ3/rc9PfpyfwVGOyEfdZwLGT/DZu8vVt/SHKEmy
	H38llAVmOPBAswu0tOEmOcn14GUm3rCTH+qMpEMK3n1XxLTOx6UWL2vlR5JJZWuGgiISxMg7hno
	/rbeiDRD1ilkfx/AK6FSPLoafxHMO4sIS1U8VU2x2Hjqu2mHCrms1kwjOFAPf4P3VuNtO4toG8e
	jr37en3xw==
X-Received: by 2002:a05:600c:4410:b0:4bd:ca55:718c with SMTP id 5b1f17b1804b1-4bdca5573e5mr20258025e9.25.1797866175400;
        Mon, 21 Dec 2026 07:16:15 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a05::1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm10564645e9.0.2026.12.21.07.16.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:16:13 -0800 (PST)
Date: Mon, 21 Dec 2026 15:16:10 +0000
From: Chris Down <chris@chrisdown.name>
To: Petr Mladek <pmladek@suse.com>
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
Message-ID: <aylCum0w09CmZKyO@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <3ad60534ef1d4c0db419ea68fb4ce07a7cbcce74.1796617059.git.chris@chrisdown.name>
 <ax_z4kRkbNJ86_ta@pathway.suse.cz>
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
In-Reply-To: <ax_z4kRkbNJ86_ta@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>     I would personally just remove this hunk from this patch.
>     These two lines are later removed anyway.

Yep, will drop it in v10.

Thanks!

Chris
