Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254686;
	b=ClKCo7nMAKKJ/KRt3r/1GgRHd7pFS6fRqB5aPDQFftjpuEUqbnFi3mWz8bP5WgYzPalq
	 SX6ecSKVHkEBC1oPmV+s9X84lYDz2SHFuYL4HPyIpTrJYWwuoYwkYvap6cad9XDFcVVrb
	 T0qVSUTyeiGzZ5EyV5Na7DTpiQjvXRBhVnhbErAzK/ZZWPhVG7Xg5B14qECKC0I36mcm0
	 P4svnFwsl+sAoaaFd0P7Z8WChcaSuiH1FqyPIStktF28SnjR1cX/PslOEyu45iLCX4HrD
	 QLf40vyOIS49KJjF+V5lr8B+75TgELkRH5c7+wvBpQaNbUDDjRrPErV5WQBp80Mg70g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254686;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=IuyqdzHiRQn7/BJnBB5uxTIHzAyy+pKNifpiY2x8iVo=;
	b=tRQJekbdKGRLbM4M6sownZ3OsSP0fYnVq9MoX+JqeGnF9hsRYD0Xb0YgE5rtHKBv1U9U
	 HA/FdV5Dzpr8eaABijq/3aSotqHRyw0836u7R0U9Nyj1wNmZo9qLl4NcUSQMzuA4ZAf14
	 7dISsfxZS9j5yBrxbQF+UZ8s4PuWCLYTFV2M+HCoBUrN981zDXN6Wthz6m5c3R9JcjNvV
	 XPNnr1ygRGMdlf+OhBEtt76ChuWaIHWlG6Wzz/lCRwmJVI6kU2IegPfXPDh+B9dYw+Qjw
	 hBjYyfngxfeuX6sDWYkzMPTbqWCqIPmiuAuXrVZjA5Bs5t2sOcGHaaQeGuoSDHNQcaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=B+IPXNJH;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C642C606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 23:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C642C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=B+IPXNJH
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id D614DEC032B;
	Wed,  2 Dec 2026 18:38:04 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 18:38:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796254684; x=1796341084; bh=IuyqdzHiRQn7/BJnBB5uxTIHzAyy+pKNifp
	iY2x8iVo=; b=B+IPXNJHMe9E54m6BC3kEQcVBy+vtDU48hRpEXgXtiHjGXfUiLL
	zyJMN88U1X3+U2veaD6+kJ+FxiOWBHBlVHlblmFnyQHHb3YouqY/tAPYTMpeK00f
	MYmzCKpDUpCFlrfGNqzBG/UpiThGfF8zQfDNQdA4MuoCHH3I+BgCNQ8QfGsdTpWr
	1Am7vMzIkwPOEXAQVqU7juR4P3iA+UiuDbZcJdrWZLD5WNvpjY7/SSQUuO/Zm6Xm
	gYrjnjEN+e/PMr79x1Cx1qulVlDoUZIE+ejm1baFqy9mhkEYVLZXLu9H/kbmw5Eg
	3y96e5RtBwMYTauE4y1kZhspafaY9hL80kw==
X-ME-Sender: <xms:3KsQa89Pi5fR0ZEwJvdCEfFc13GiufR7xQXiqfJdSlYBHd7B6UtwVg>
    <xme:3KsQaygD-Z2ppr2eFkQlxFX27mEMnL0tQdXvtfiWN2qWhR1W_TPaOYES7c6y4q3vz
    U4thoRvi1mHmj4qVvqMwTUmMyadBkBTEE0m4vC4VJtexMjIr8imhWnb>
X-ME-Received: <xmr:3KsQa8d9_UEDz5WTJYbTaVKyVkT9CRIqlse3M9CEV2RPinaQRqO8qdKCGWN2Hp-ngHmhuFHcbhyvHcG6CCG-iguj035MRT5zdY4>
X-ME-Proxy-Cause: dmFkZTGY62qdCF/crOJ/DdMWe0p9+X6c/IPcJYnsFKZZ27EXaBJlfx6eqzK752Gk8GLTFn
    ncjazDZw6EFpNA+meJzfD0qn85qDbPaMwsn24ncDuVtX67T++K2i52gemdNd2Z2TVKIWAz
    99avA1TU8I+hBDr9VhhKwcPrNp6sjNWlH5OU1ibjkTPX3SSPD1zat4Xbqt56q5L8XY6SAu
    ZzjQm1p8nXIlc/lt8PDm6YbJoo40XEXNdBn/pRbhu+kM14gIqnuQqf4HY/YzF5gznDz5ea
    iBg12x/zF3ZRGjW9CsrsH4GZ9Ca9fJMFaj/8qqcqBwas+z7Z+EAaVIQisUa8mPuk7fBWta
    UlOLzHRRFQfKHYtMhubjNBuGx3fYlqnrrwXvUC0PXc7jVQwcA54i6o3Fp1hPyJglO9p0ga
    jzfzVRtWSS3XPa+eDFhIzFd5yvFz2KEfu7zvEG0q5W3vj3pCE5EnKP5eZIRe4Hg0dHP4ph
    VQ1O1/Lk15o8my1NVpKMHA/ZZ58UsBq31G6zC5YJdUSn32yd7SAnHk31v9Tir8/mBGBSuE
    CRnqj0ZpH5dkaGwFikmMQeR9UvXwpvjFVHQM6vFrKvpLdQy3FXH0IM9yf/sQwgNDz1yQBW
    L5k3IWNiMXzHlZvy26NK8JCKnkBjlbAHO2VM3Kq/L+TNSzDgTIyIUuwfAytA
X-ME-Proxy: <xmx:3KsQa5ql-as7qwaR2K-9SflHbdmlgb3k2NAF4DnC6b2ys7O-ApPGfQ>
    <xmx:3KsQaxDy9kEMQIxi8v0Kpk48Hy00mElBD-1pOJmTOsiJ33SqJPDzPw>
    <xmx:3KsQa2ZXjBU3U76HdntQo2pgbcg3dDswywLf3OZwn8EvEYRja8seDA>
    <xmx:3KsQa05tYezkZLxD4JHHQ6Wco0tsihCDOKSE60Y0mPcWrcm14xh3CQ>
    <xmx:3KsQa3-QJdcZmYOpUjACDDKtEYi4uS-tozEgnEvlZKfCiArn31R7oRGK>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 18:38:02 -0500 (EST)
Date: Thu, 3 Dec 2026 10:38:03 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: Artem Novak <artem122novak@gmail.com>
cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: add Zstandard-compressed vmlinux target
In-Reply-To: <20261202073219.96697-1-artem122novak@gmail.com>
Message-ID: <ddde06b9-bcf9-f4e4-1837-aeca2fc78e06@linux-m68k.org>
References: <20261202073219.96697-1-artem122novak@gmail.com>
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


On Wed, 2 Dec 2026, Artem Novak wrote:

> Add an optional vmlinux.zst target for building Zstandard-compressed
> m68k kernel images.
> 
> Follow the existing vmlinux.gz and vmlinux.bz2 targets, including
> stripping vmlinux when CONFIG_KGDB is disabled, and add the
> generated artifact to CLEAN_FILES.
> 
> Signed-off-by: Artem Novak <artem122novak@gmail.com>

With which bootloader did you test your patch? How shall reviewers test 
it?

> ---
>  arch/m68k/Makefile | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/m68k/Makefile b/arch/m68k/Makefile
> index 0abcf994ce55..27086950e7ae 100644
> --- a/arch/m68k/Makefile
> +++ b/arch/m68k/Makefile
> @@ -124,7 +124,18 @@ else
>  	$(KBZIP2) -1c vmlinux >vmlinux.bz2
>  endif
>  
> -CLEAN_FILES += vmlinux.gz vmlinux.bz2
> +vmlinux.zst: vmlinux
> +
> +ifndef CONFIG_KGDB
> +	cp vmlinux vmlinux.tmp
> +	$(STRIP) vmlinux.tmp
> +	$(ZSTD) -19 -c vmlinux.tmp >vmlinux.zst
> +	rm vmlinux.tmp
> +else
> +	$(ZSTD) -19 -c vmlinux >vmlinux.zst

A compression level of 19 would be infeasible on m68k hardware as it's too 
expensive to uncompress it. Compared to level 1, level 19 costs about 30x 
the CPU time (measured on this IA32 laptop, with huge caches relative to 
68040).

Recall that any bootloader needs sufficient RAM for the dictionary, the 
uncomressed kernel image, plus an initrd, as well as whatever overhead is 
imposed by the loader operating system. So your code probably won't work 
on small systems (anything with less than about 32 MB of memory).

$ f=vmlinux ; zstd -1 -c < $f | ( time zstd -M1M -dc ) | cmp - $f

real    0m0.089s
user    0m0.037s
sys     0m0.000s
$ f=vmlinux ; zstd -19 -c < $f | ( time zstd -M8M -dc ) | cmp - $f

real    0m2.835s
user    0m0.049s
sys     0m0.005s
$ f=vmlinux ; zstd -19 -c < $f | ( time zstd -M7M -dc ) | cmp - $f
/*stdin*\ : Decoding error (36) : Frame requires too much memory for decoding 
/*stdin*\ : Window size larger than maximum : 8388608 > 7340032 
/*stdin*\ : Use --long=23 or --memory=8MB 

real    0m1.404s
user    0m0.002s
sys     0m0.000s
cmp: EOF on '-' which is empty
$ 
