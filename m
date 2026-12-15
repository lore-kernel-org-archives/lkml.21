Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336153;
	b=qCC0oNP05thE/8FEYcKaz9rrD6lX93+cLEz4oEFfsb8pESFhcZJnD/m9O88LWqOzSlrw
	 U48Km2bR/it51QFfTORmRdi4ZcioeVlZ3rQ8SRzQvTM27DWhix1zeHLgnht0t71fIWjMY
	 jBdslWQ2vnbO/5StHPoF4nk4cC/WavpNfLx3tGhlCZaV/3ab03AdY9ttpopgCaypKXJwc
	 HYRVzjp4AV/0QObcUbuu9bDSwV4lh3vnHfqy5Y1Q23t98FvGgRGz0ioYmjFPgwPgxmj1v
	 lcLkh7/eU29ApM40r7qja4hUI9ploAh2gmt2gqLTHoLEO4AohpPqTK6m+z0EgdLsZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Tinv25q5NwXkegyqrqVXPpS4xS56Uc6/rx+28jgVlBc=;
	b=EWGF3jy406GGR2H8/Jf5tDx6ukTgioHgQEF6wRswIzZ1JNkdHQ4yAC3YTM2C4POd+g4u
	 ocat7rkzOwgkpxQAmr8/JqFfFkcajA21syxVzVSe/itjo0zh6cqz/m7Ggz9QfDKInSG1d
	 1zSd6b/+eePGk3yzeD22MK5R8sHl37leNIoO/h2bMUMAPBcppULiea3sHGSH7uKHA8rKs
	 29g822qpcy3UL7p8MvgN9tkELAEIPYdkeeYQI3U1sEn2icO/o7Md4hkdEu6D0rgdJwY5m
	 LDOwaojXmDYb14Ful9CUAYOdRTnjO+n1AL2ThwWoQUSw2zgPuTisRdxe1SHq4BvRFog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTcs0zai;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C6B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:02:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72C6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lTcs0zai
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso6278005e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797336151; x=1797940951; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Tinv25q5NwXkegyqrqVXPpS4xS56Uc6/rx+28jgVlBc=;
        b=lTcs0zaiEepYEkY8bwUhzk4oOowqAV8zazqkaumwA2+FSMOT5NEOae2CJu9SWynlFR
         Ph2ez87Tc/5mVAZBG7yrWQWFoPDdrKHiJEKz/nFGA6M+1PJcnUDv3eL0puE1ZHqwZ2Dy
         DwNo/lzGRgvXWrstsCeb/3l1ZuaAftXupsP1wZfYr35OQ/jXVbtZ0+n9UMuuE8NQewc6
         C2JvFVm/anWnhgNct+hTERZf+vxr2fC3LIPeFFrkON7kq6dFwHqDwAdI/bxyt35IrSww
         c0tCLplk/3ftlW5N25XKDinqJM2x70LNDWs+1A9wzHyaWLcOpuCcRpFFU047w1aX12ll
         t2OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336151; x=1797940951;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tinv25q5NwXkegyqrqVXPpS4xS56Uc6/rx+28jgVlBc=;
        b=GHNq/0KQq0O9VL3cpa071jsrj4q2PY2fVeASuvi5iKEqD5GjzgPRtCDbNWtA1aOpCS
         gYVjWQqD7zdwMG/H8MvyLeCoktT0yQKKaxMtDhd91qkA8DVApCAAEwTyyKJfyKiUQwH2
         pxs7rbhjby1D0TfQYqU6x3UJFijvwNkti+cPd3S/7nfiJl/C/HlXY+wPpvcf/hSzjaUh
         gaWwYCs9cGr7bzz6+YhKeVcPQsfw3tM0pOr62LeJBa62xsHQllATEaoP5LM7FO8ygpsz
         rh4gIiWgW/jdxNFCIDxtGwNiUP5RyPBv3T8E7hZSnavjDpJmc+tR7yPUZP9Gtdn5JkiT
         XSgQ==
X-Forwarded-Encrypted: i=1; AL+hErGSFYcjtffopCulxqG9Yr2qR8rSmwbxKWBboQSfA4hQeyGBALvNELJHmPH+2ctcgENGpJnpxkmB43/eTdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUfDITB5IcaUQ6hb+tgzE4e8idwTsqnyflhpRLmONgFJ9WAxnR
	a++qFhRla+1zbBAAs1uIB7EwR4skgD/0JSevLkLwAf9PmIfpEiGtdMWM
X-Gm-Gg: AZFdTZeAwWxTBKUps6RkCrXD61/jg8LczuqFZVZdazLXZ/zs7RYYmYwXB5nWuzSSkOx
	XUkcmLdFH5cwJ1lcYE2BnheqRd5WG6n4lEKgcX72N26UoPeurlAeQiGnF+M+Dm2LVJbBlY5y/eO
	VP/TRRmtFZ6zYNc9zMZz2ZapL5HZ2pl1U+9ClG0/hnQ0QRnwL/t7gonuN7iRyCLnU7Ffk4j5Sge
	pKkrY0HTH/fjtCIEknj/G5srIEEj6WcsNhAYJ8TayWthDLoVxQvXxnQr+1yW86HB+3D386O3Nbh
	26ykEaslKNjO2gPVB/HL0TOwg/mCYissnQvABt1aTe6clSbCxlOQ0kMQBlMAFk5yzGH9MLP5pt4
	dwcxdIat4W1jkuK127qnOOKM2mECuQTQSzn4v9wS9+wLPh07xdVQDZTfDfTPx4mEFuTXnnEc+7N
	7iUZVhW1hhnmtAyTelE0sSO8vVW6voyca6lRXgFwvK7JTE0hf9Oldi9OKqhD29c2wDFlKuVHCUM
	ZG2znOL2WXtoEM8hBaB1HwGs7Q0DESHW66XCz63ufiBeDQ4XOvgsmarUcpdDBkcApxLRRia9p0n
	1yLbF+uVkmWTidV2SCWxZAQOngGgMlFpfxNFIFt64iuI9jEeAH4=
X-Received: by 2002:a05:600c:5254:b0:4bd:8175:c4ea with SMTP id 5b1f17b1804b1-4bd8c1cec66mr34537355e9.7.1797336150457;
        Tue, 15 Dec 2026 04:02:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm67333165e9.0.2026.12.15.04.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:02:29 -0800 (PST)
Date: Tue, 15 Dec 2026 12:02:28 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Will Deacon <will@kernel.org>
Cc: Josh Poimboeuf <jpoimboe@kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org, live-patching@vger.kernel.org, Peter Zijlstra
 <peterz@infradead.org>, Joe Lawrence <joe.lawrence@redhat.com>, Song Liu
 <song@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org, Mark Rutland <mark.rutland@arm.com>,
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
 Herbert Xu <herbert@gondor.apana.org.au>, Miroslav Benes <mbenes@suse.cz>,
 Petr Mladek <pmladek@suse.com>, ardb@kernel.org
Subject: Re: [PATCH v5 09/22] crypto: arm64: Move data to .rodata
Message-ID: <20261215120228.0184dd91@pumpkin>
In-Reply-To: <ax_M3Ienu9ewumSO@willie-the-truck>
References: <cover.1797232818.git.jpoimboe@kernel.org>
	<3485a8b7230a5d23eb51d1c3884085161be1be80.1797232818.git.jpoimboe@kernel.org>
	<ax_M3Ienu9ewumSO@willie-the-truck>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 14 Dec 2026 11:02:52 +0000
Will Deacon <will@kernel.org> wrote:

> On Sun, Dec 13, 2026 at 11:28:01PM -0800, Josh Poimboeuf wrote:
> > Data embedded in .text pollutes i-cache and confuses objtool and other
> > tools that try to disassemble it.  Move it to .rodata.  
> 
> Sounds like an objtool problem to me... Can it handle compiler-generated
> literal pools? What about kcfi hashes?
> 
> Which tools apart from objtool get "confused"? What actually goes wrong?

I remember a note in one of the Intel docs from the mid/late 1990s
that said it was a bad idea to interleave data in code because it might
get speculatively executed and that instructions like ATAN couldn't be
aborted so the cpu stalled until it completed.
(They can be aborted now, but I suspect even the slow decode path can
cause grief.)

They've known about the cpu executing past unconditional jumps for
a long time.

David
 
> 
> > 
> > Signed-off-by: Josh Poimboeuf <jpoimboe@kernel.org>
> > ---
> >  lib/crypto/arm64/sha2-armv8.pl | 18 ++++++++++++------
> >  1 file changed, 12 insertions(+), 6 deletions(-)  
> 
> Worth noting that this perl script is inherited from openssl, so it
> would be nice to avoid changing if it possible.
> 
> Will
> 

