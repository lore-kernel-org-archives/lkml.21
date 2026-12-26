Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798287790;
	b=gGIdUviTYgfCv4Y4cwLA7xymv4XYfZ3wmyC1BcdEY1qSux4YvlZpqln9VvbfsV9flHn8
	 nyT0PxbB8pJBbgSQcsWhacpAOheE1/twFkHEvdn0+26phiQ6abnFRk+XfzGrbqLi9tIUH
	 4pNMxgnr3bacb580tNSBR+PnJ0b/DBeUEYewvn7r5FO4rmlpJ0U8jJ+uf6uGc2nDQMfDx
	 SE0vlbcw2RyVHxqHcDbetf5RpmtV3rWRt+RC3c3GStGkMM46OwfxeWxTjqFciC2N5l62g
	 bAFi+lRcrwVcVvwHYqVImI5IlAoBTqrNCF5D7g/EppqYEWI1hRQXJKPjNxn2oQRTqzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=+JZg7cQovzz6qSnKESps+deQNhhlylBen62HTL5M2/A=;
	b=OGL8W5t6w5KKGku7j2Qh8CwPKg7xPIuToskpQZa18ryW5+d00/ffKGSF1NEWgfZymNdL
	 Da7200CGhriSE4gc5epo5VlxB6qusXnGp8GiW7fqTWxuoWqbTF3J0KMCN2fTnCfNjvaQr
	 USQLz8ZI174Ff4s54AGLXdNLx85+SPqGeliRMG45+8GaBWBg6iYIwHG/yg1GX+M62JXVB
	 RMfBtNMTqt8HF+h9Xp/+rWxt968bl7FmgNZlFMoz4HqCix6kXNw7lTIg1LN0Pj5E2RVha
	 75lamLbaUJ1gaApbi1QVre/TTaxpfw2Kv1NNzB6/seYVfc4/Kf5Fn5jJRu5ORYqb3mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tk4N2vpY;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4C5606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 12:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D4C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=tk4N2vpY
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so422256f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 04:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798287789; x=1798892589; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+JZg7cQovzz6qSnKESps+deQNhhlylBen62HTL5M2/A=;
        b=tk4N2vpYdfG6QOt84fy0KmILwHtEba2WyZMEmm3gf90qaWW3MMnGSsh/T97++1bPk4
         Ul6uSffZ6QZjMzp+5kC4ecQ/E9j7TGpNI75d6tISAYqPVKyFPDdtFPNOqiEJya/sTNrh
         K3vrKmKTSbfI6E7Cf5MDxYeHqLh2vsd1csG5U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798287789; x=1798892589;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+JZg7cQovzz6qSnKESps+deQNhhlylBen62HTL5M2/A=;
        b=R9liEDk+/b6OE5tMgl8tzYqH6MQiqeJcCBBLRkOExsQh+iZVqL+JVeI+OHu1S69Ps4
         y74U0ZDWY1/daQc+KOU5D3keW5Q6LndcQqNF6ossdzXvnV46zwqJEG7H73xSn9YtT+li
         EPh49snrvkvdU3bh0N/ZmoqTi0sjEa18Yyi7s6QKqVYy+ZZX0L5YpBp2U2J4LXyueVZJ
         n5tyMhgNlQfx99h2rOFheIwVIHK4vSXerb49rHJsPtpCiuGHl+SHTSdLYtFl+tCMWapo
         +1rKvn8ymZLPtVuRRVo0BZyB1BDbizfM8A8kvBG5yMGKK1v9s8U6wgX9yP/ulcJmMniA
         6qCA==
X-Gm-Message-State: AB4q+uGVD4giGJ3PKuTxiWxhnzlQHWXfZXsW9v17DjhauHk39kG+OOii
	N8Hu/h5NH6iMtr05IdpRBdNrG4nKIGl0xQ5K8zTpSktvRo0KMQtk5FOplTW7+sFM9YY=
X-Gm-Gg: AZFdTZeWbOvdf5kG94R6gmZDIlnvcclumf/rC4ns88nAo02jIB8kw14STYzCovt7L0E
	H+U7/Z0yLsA+SMDW34PJOZ7IVsib4j9eQ/54UtQRAZCLjtOoAJggVlggYsGDsNDcGfuGpat77Jx
	93xHFxohyra/akbSfMRmhKs8cILrccPFVvXQDHSz3dZ0S1kOKznBplSD7XxfmfHoble7DMN9QLl
	DhYyXk1BSvy3owzkrUyESrB0BuNkPVLJ+RMESJRhjFTnYSyJm5bxO3g9TA7d+Pj+qIW3kSivvDp
	oc/b3InoUFKQz7NE38Hk+bA+YWA1xiuNmail7Fey3UZP+CJ0hXfe1EdQQa1eU17xzWbn0KvzMkx
	4ioGUrpj08F2cZsZf/9LFpbFEJI/brkdhDydTNfwjR59hWya+MzGETRnKrQglkN/vaGzwCX3iXH
	ZVG9lLIOISL2DAYwda6OizoHDIY4N3BHI6F6f6ref/stpzYES3qcovjkwngrTgOT6heCJKxvPI2
	YLki0scW3CLf4S6q9hFBxRLS5mPvZty7aFAk02rrfrJV/RqEibtHzjNSqkBXdzu9d9oFtqPhojb
	Rdrbw23Xmz0AnouQX9HAwIhF1G9FVjCPTUIPJFxixHztuMhtSIb2Fp82RqsrwcaDAdP7mfXnuA0
	yXgAvwDdLLhRyLJPpZQSaJl5lrpviiV0tpm9Kh6vgYMkiqNOwOqsonW9NWvIs1Vx2rtPxGJb+n1
	rCtlgrjNmNK+yu2hhbPE/CluKxrtKOoDEcyhw0hiZZdZwlOI5Z4TTe0fnvn62m1UoZUsXbO/HfT
	xlaY/pq
X-Received: by 2002:a05:6000:2301:b0:4f1:502c:cf73 with SMTP id ffacd0b85a97d-4f1502cd1a1mr10522982f8f.0.1798287788833;
        Sat, 26 Dec 2026 04:23:08 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a04::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134463fdesm25402082f8f.18.2026.12.26.04.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 04:23:08 -0800 (PST)
Date: Sat, 26 Dec 2026 12:23:03 +0000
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
Subject: Re: [PATCH v9 00/18] printk: console: Per-console loglevels
Message-ID: <ay-xpzxGZIHxrYce@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
 <ayKUJxABGgdCBE_8@pathway.suse.cz>
 <aylC1ISoM7C5ECnq@chrisdown.name>
 <ayqhaP_JnQ0W08Bs@pathway.suse.cz>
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
In-Reply-To: <ayqhaP_JnQ0W08Bs@pathway.suse.cz>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Petr,

Petr Mladek writes:
>Another solution might be setting the "ignore_loglevel" value. It
>should have the same effect. And it is just one setting so it would
>be easier to revert.

The problem with ignore_loglevel is that it wins over everything else, so
after an oops one can end up with dmesg -n and dmesg -D doing nothing until
someone clears it as well. That would also hit people who don't use
per-console loglevels at all, while ignore_per_console_loglevel doesn't
change anything for them. So I'd prefer that one, if it's ok with you? Or
maybe you have a different way in mind?

>But feel free to leave it for a later patchset. It will take
>some time until people start using the feature, ... And this
>probably won't be the only remaining problem.

I'll send it separately on top of v10 then.

Merry Christmas and Happy New Year to you too!

Chris
