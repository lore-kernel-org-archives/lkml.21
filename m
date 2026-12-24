Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081100;
	b=LCneU4J0U6L7EHcUE9gi6FvbUceuxTClvWhNG+SfFUznJuMg1DqfiQGAv8u6mTMVrKGf
	 yNe+I1H3Qxn8AEI8YA+3A7YKemiLlxk1y40ye9DrP5mbqQWy0g1W22hd6nh1HPuhN2DaE
	 9j7RZDhd6MiZyGXwsXBfQzgvoLK7T1bP+9LLs1k84NSLJj2RM2iVlkQoEVll7W/H5Fntz
	 NGjjEf/fMFLdI/GJVTjgeLFFjHXOqdLGf2MGIDiFa50mYctN4Rw64ogCf1x6BD0AfyNeI
	 Fvs0UX3CaBjEUor2RpT6qFhkmP1QtqDmFVC8l/v4dyWOUA0Or/kzLceI256a8ef092w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=i4zVi2iWVkwYof1omWLsuinMSbl3Fsl+WnvTemiOpZ8=;
	b=sNCye9ncK6aMLc2HH27orJdmh/EhOwBSDVlPwex/AdqVbbvIF9eir9oU99pOEc9gvQJe
	 0ac8gqXWKEaNxdl9mvvcCFEwHmhSjK0fAL8rvkft5teUjsD7k6odovxyd0VUKjPw3JHDd
	 23K7xctCoa8Zy6MYh4m/TXPHJPr02VHPSSCP82qq4Ej6FdkfDu0zmWVvRPNPDyLEaQgT8
	 NMLTrly6vwdXvfrnnmlrcoCKoi+7QIB15PpR7D13k3V571nBDVcxxI3SGT3k6yzbk+6wG
	 TYUsiKaOLtG8Hv+NbtNi95mGAafjpN7mbEXPy4cvXwpLP4SjCRSPNTu8LC/F0EHcGwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Un+oCtBF;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D39606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:58:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6D39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Un+oCtBF
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5235be7be9so306912966b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798081097; x=1798685897; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i4zVi2iWVkwYof1omWLsuinMSbl3Fsl+WnvTemiOpZ8=;
        b=Un+oCtBFTRwfTtnraPHJCB3/Ti1LsOvFcVYwKO+uSqyUAaR7lTJNy2rqHBWm5Zo/uj
         S6Qz/EYmfLxmlFSChv+nKISWPqcL4Hz0tlofLuraTQPci+T1/8Xr9kpq32ExfeOerIcc
         JjBIhvkJAovN3OhtNBHi/Fl8842+XRPD1UHCo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081097; x=1798685897;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i4zVi2iWVkwYof1omWLsuinMSbl3Fsl+WnvTemiOpZ8=;
        b=qcwVCch72taHWBbga+9kQkpTIOJ8pvPv7pxFWrMIm5CxBswYLAdqEa/SLPCYIfl0ao
         g1nBbampEXInqqPuByz5DLAcHhUdI7otMKLWrpavxMbV0LMtdfo2DK0r5NHi3EBHMs2A
         PrcWZikBNRS6h/6TQcMZZDGqouFLGa4979O1C/j9P5vdj8+W67Wu9wOhc+P75UYANB7S
         D7+yLndSs6pdHsfICyFOE3O16jGM/To15eP+nl5RQgQcNbrhyuZDMNYbS0Oh8Qkg2J1k
         fGBd4BfqLRW107A+UGoxlizIrEX3WNDFuONbT3TZafytXkQ32fOb1a/Wwwm8iQ7Yvn5e
         JQ+g==
X-Forwarded-Encrypted: i=1; AL+hErEM2eBRRSeYCKcqsjS+bbMjs9vCMY7U3+eQ2EOv9Fw7UW83jvmrLI4PysMb49Ud9JcDmhxRCqQ02TM5N3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOHD0ZPMEelctsh3wAa1apEaly+6YJj/0xKGrylO/yVX2iVNin
	8lVHhlM15rvwe7wcoPpN8JPsZizqkFPYM8zmZfoEnDTi0q8Vz66YIh19USYHeSKGd6tpP8DEf49
	eBCiewmA=
X-Gm-Gg: AZFdTZcLqnhe6pCIq7R97r3/Ct+ygn3yFiOvPMtNVUnVHRAF4DReMZ7A7BtNqlbqal3
	cO3UltgTpmJZgLyzyxQQMVJ+TS40xSSvfZqmS3T7KbAt8/HCKBXTnEkw0byUIyDW87bu9GY5n5/
	/enc+z9Es0uxyKDddiJ8Xj9X8y5ocmFyOWbMnH4CaatDFYDkh43/zd0884e6mrnsdk4BTcWFb3y
	rtp2HrAUIYDn3UK1RGA3mnHW5nYh7po3Vep87/+gZWgUQu5NAmAoFhsOk+DbtFff1ZVQpUyhdys
	/gU7UcMobCbCUNQsbyzteYxjiav1t/0NqTeu1AxNzMdLie4l1zBbrUjW+4IEqdG0MyNe65iOu8/
	1gHOxkIwBhGJeSJLgbzCdChaNeT2+ccOPz86TgMuEBx36wI6IhipN46e8xwloCWFooDu4TMOiY6
	niIugpvzfBNA3XWLBu7lGbOOPDNMJXl8t7R2ejS0jf7uKsQ1LsvIsUHjgDahgdg6H2VxEUfFI8+
	W+YnBw23hXUVsWgsoE7cpcDjGlVe+bNr/suO2CAGzgkjwyCSS9T//DF8s2IQLGbxy9TZjAzlQyH
	zsuw9u0vwE0DShaliQ6dw1VVeR0kZn0qNu6UPZv7mOrmiduZoAu34ht5frjGqUxKEYK8bVBuJH7
	e2ZUqr1pUKpGl28WbgPFF09+idg==
X-Received: by 2002:a17:907:728b:b0:c42:82ac:b6a9 with SMTP id a640c23a62f3a-c59ea829566mr460556866b.29.1798081097196;
        Wed, 23 Dec 2026 18:58:17 -0800 (PST)
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com. [209.85.208.48])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm381172766b.19.2026.12.23.18.58.16
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 18:58:16 -0800 (PST)
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso2830009a12.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:58:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEKaowLc3k7YSLrv7ZWUR93Ra5LYGaFCfPLpwkUykOXXMyLDPK8bUNZvipOL/gNwURZKHKkDYWqKIbd6Tc=@vger.kernel.org
X-Received: by 2002:a05:6402:5517:b0:6d6:17eb:9b11 with SMTP id
 4fb4d7f45d1cf-6d617eb9e6cmr390508a12.8.1798081096539; Wed, 23 Dec 2026
 18:58:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ayPFFdcwOgrNBjrV@x1g10>
In-Reply-To: <ayPFFdcwOgrNBjrV@x1g10>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 18:58:00 -0800
X-Gmail-Original-Message-ID: <CAHk-=wgfwy8aQkYnffQV6U2TeYxwQ=L36Y-BJXO_omUjP2igyg@mail.gmail.com>
X-Gm-Features: Aa3M54qr9ZcpXYsImB3koR6j44tb6ggzZbmZ75Ldp09CPbbjZJhcWwmjzfc3s3E
Message-ID: <CAHk-=wgfwy8aQkYnffQV6U2TeYxwQ=L36Y-BJXO_omUjP2igyg@mail.gmail.com>
Subject: Re: [GIT PULL] clk changes for the v7.5 merge window
To: Brian Masney <masneyb@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>, Jerome Brunet <jbrunet@baylibre.com>, linux-clk@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 03:19, Brian Masney <masneyb@kernel.org> wrote:
>
>   https://git.kernel.org/pub/scm/linux/kernel/git/clk/linux.git tags/clk-for-linux-v7.5-rc1
>
> for you to fetch changes up to b16947c0b2ff451ae8071dba0707be23cb2427c7:

So this has been merged, but it hasn't gotten a pr-tracker-bot reply
because that tag was changed without notifying me and updating the
pull request. The commit you claim was the "up to" is not the commit
the tag contains.

Don't do that.

I checked, and the tag that I merged did *mostly* match what I pulled.
I say "mostly", because there was an extra merge in there of yours and
some minor commits that came in that way.

So the changes weren't substantive, but they were *annoying*. You made
me do extra work just to check.

In other words - when you change a tag, LET ME KNOW. Don't just
silently change the tag to update it.

It annoys me, and it breaks the pr-tracker bot.

Don't do this again. Next time I'll just start ignoring the pull
requests from you entirely as being something I can't rely on and that
I simply won't bother with.

              Linus
