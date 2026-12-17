Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797492195;
	b=OxOkRiErDkTsYbBGaItq6w3Mres5MCGEmg/jKwS2o3XPwLAivFXTEV5sep0KbDYth/oM
	 /N76jzQROdbtVxKRxZnSIBElpGFx6rVRHHHCpHAsAIcMM6spFoPa8dJ6gaDfYkpNb5h4W
	 QGRjp/7hSu8v0zjeDlFcLEz2PjW9z1KUoE8iTYy0jRvlmUlOZaFNSVpeetBS+MuCSVq1u
	 /pgDrw05kDROEa3tVu1cq/N2BXgTLa4DACAnAlu+I9E5qhON/g6KPfggxBdF7ki4KhaqS
	 pRGAvcu2i1LiZ+UkNkYUzAZaaJnbM9K1zzQlK+l+ulKWKBO3TCZtYasID/Qlc6Zam0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
	b=hKO73tu9rJ5AO1/gP6fFIASJMYzUc0jV7u7XzL4HJ2+u+sPB4AsMBX+JaWjVALWqLXeL
	 CVPyIDp5HVTfV9vI3JYDIXcV+uRBP8raf+4Z4yQt5JX58W4MacejhihhdgKZqgvYluMqF
	 1c2coHPAYDV2x+2D8u+Lt7EgjWHZY3QNv0lc5eh7srn30I8sajry/Uyow4RrlWyyfetTV
	 awjMvIlOfuTAHVVzY8ZnFsStbW7cVPHiHpi1r+CSiXAfaL8DJvnYRr1Mxtv0xTjgWlD+O
	 ahLfX8q60tUTRZw0sFEZSMypDFq2l0nbSpORc0dPEylEa+x70NH0OAgxrerhbO/9Yrg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W/fXK21J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF14606A337
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF14606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/fXK21J
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so647925a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 23:23:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797492193; cv=none;
        d=google.com; s=arc-20260327;
        b=CB9CBTzMZP4fkWWvf/k3Dfhn/uAPisK5zkIt3mQlvUb9+atVCR2io91TMwNoMA8rIq
         LljjSH0BrXmUvqiqX5gdZaSJPaSA+eqXdqAH0u1+FA4n2C/Vz762EuR6SSm8jSRAEVsg
         YHCPB5vJPGGAlJ9xube/lBPVd9fcsJYpu/zb9Gn/jpohVCAElZtTNOuCLUbWOA6TFIwy
         EfTh33+YyMcutDwNhfhWosAfDwzo4ajKBWdUC5O7ElskiE4zLczfkZ8XctqH1+JaHfLj
         vHkiil1UQxw0mP5RdEyb8kutxVTgnKpliCQFjs36R1je6S8L4LP5ShwgnxkNE7znEijY
         fIBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
        fh=9TgdPP2gM27YKxi9gqmvZqRbWuG4EiPPvCDv8+FKGsI=;
        b=M+F70avrwFfq0Ey7EYufEAZMpZR12vT7jggAX6HOKMP3nLZmnCs7SbprpD3vmr+nsm
         nlqXx5WVbWd+bol5hIUPpFmujtSP4+2q4g8jjlgbSoGBVyt2Nc42GaH5Rzcod5pFk2tV
         ZKHcLba+iaXLNbuwQHTO9WP5NA57q09ZpluWZgfm7jJT+CZNv1UcWHGn3oqyw51gHYjq
         r8xjpvepXDfE9AEIzEyGBLdoreQCX7yyCOgrVOlUYFhoyTJQy7pxAOChG3k6fO7GBo72
         SOv5ZSKOYOWxhBG61iwyg+IVnvrXZefqbLjQ3AcOsSOxo1Gi84ft6Y4hyBZjgjkfiAiW
         gT0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492193; x=1798096993; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
        b=W/fXK21J1Q2HZmrDdRM7Evva+b644N4xcTFYSkZXxRG2Bn3AxGPSdN6ynb7BgVUL2S
         p4P5Mh6krjC12JcWt7oefksYhX3ODSLqtSn5uhDoxsdKZewVK0MDZC7BEZXPm41Ul8Oo
         2pgpAt+2ZAuTkP4jZsiYN5229KmnXuuuIhAtD3bxFNlgqGJFa1xCaYAWVnjJ0+LEh/YP
         6eaorJSanE/mzG4nu440z1BElopEYtm7Y2RRe24k7m2HhMGdBpM4KfTcSomciDg5Vwi1
         QdH97NsMVXJ9MeUm5V3xzBbtrQd+M1Mri3ENHP5pu+cEALcsuiTt+QLqQ7Z8cvacJgUs
         qqKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492193; x=1798096993;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
        b=DM7Sr8Ea30N96Xku8BRS0hC9d1vVLkzDDHYK/B2CFZDxDohvznq7qVZH63jUak7tMR
         GBdFjcEwVH/5DumARQGHNHO0AP+gwoHcYIy2t5TeXFppINEwNO/Kz4m+Rkvw6Rn+qLq/
         oZBrfJGpiyO+4usAYO81jCvz0C7O0sd3Wg4gK+egO8xKQ64xM1k0G6idY2BTJVkh/OwG
         dcJsSrB+H95nRBHIBRSFS5i5NoAEBcpwNeIcWTghEHX5QbsQfgZH0aOJRzvhltfHDP8e
         CV1vkmAx3OK8HY+qLQD0EIRqocuG1LdKESGdMAINtlXlj27gCiJFQ6at46mjajrXp6Kb
         DG+Q==
X-Forwarded-Encrypted: i=1; AL+hErELqjjDNVtQUlE5iG3KuHbdopNZ6frUiG+lnfZM53ibgER9/yqJ1qfHEVYTaSjeb0Y97vtKjQVOR+yvDXQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE38adYOe2luqkJLYINEa/IXNXjGbWbxdsv7SWN+D9IZp3GGgUq
	wQGf/FNrtQHPhT1ovz20pxC9h89Vv1K+vvd0nbtftnciBL1z7HBLM9FrPO0148vSeZJt+VvF5kX
	vguLtwOE6mrUqB4pKpcxfZMKIVHqdU14=
X-Gm-Gg: AZFdTZdNIxG8uXcxLzAQwvKu99suaMcq4Yhf7V9M1PFgAwTPLNRmQjDS2qOdXBmafSj
	C7o490HHszDHPQ3cFUtzaMgpBKQxJSD3zK4STEcXWA6KeeUmfpWUDuGh2RMcMLvxfxUvVyJZPSe
	lF9nlkq3mhmhOubUy+VjcCPaCMkPcgl65ZzEHwartE904qjT3T7yOmFlm1ftVqveOULvSSArzs3
	vPZosMOFD6wPSgvJUF3QsKg8QiznefEYHQwMejwkoOu5uAg0mO+NUDXryjSEZG0GsPrPSfrLWv9
	W3C8DaAIFo3fDuLV5kcE4gi7zLakNkRyN8D170Apy0OoZ3u4Sft9bBqQTvPb2KFEMjfpoyxFMhM
	jhnybyOaCj2iUf4vxmq/B69YDA4uQaFDD3kIjfI/q09g4FPzI67+hR+VKn17aAsfYvxFS/nkjzw
	aedfJmbpHRUCcr
X-Received: by 2002:a05:6402:c4d3:10b0:6c3:7712:af71 with SMTP id
 4fb4d7f45d1cf-6cb33921641mr346332a12.7.1797492192938; Wed, 16 Dec 2026
 23:23:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAFOosa2WLf--T17cujJu5CUsN12NNjgTitOvno2LY7jAr1gfw@mail.gmail.com>
 <CAGsJ_4zMbunpn8XbqvNSr5zfM2i23eAZMQX-e9aO6xNhu3Ps8Q@mail.gmail.com>
In-Reply-To: <CAGsJ_4zMbunpn8XbqvNSr5zfM2i23eAZMQX-e9aO6xNhu3Ps8Q@mail.gmail.com>
From: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Date: Thu, 17 Dec 2026 08:23:01 +0100
X-Gm-Features: Aa3M54qc4MDGutvdpRhXM2B8SuKktNotvJceFaJ_HajP_aQvS7tnxFTv-dngU7g
Message-ID: <CAAFOosbzkvpuaGazJjFWbH7wE5tHtQ2PD4=mEo9A-Sjwj3D3vQ@mail.gmail.com>
Subject: Re: [RFC] seqlz: a compressor for zram, between lz4 and zstd
To: Barry Song <21cnbao@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Nice results! Has this algorithm been evaluated or deployed in any
> commercial products yet?

Thanks! unfortunately not, this is just a personal project of mine and
so far I could only evaluate it on 2 different phones and my PC.

> I'm also curious about how extensively the correctness and robustness
> of the algorithm have been tested. Have you done any fuzz testing
> or long-term stress testing with data integrity checks?

I'm a big fan of fuzzing, so I've invested quite some time in this. I've
mostly used AFL++ and spent in total about 25 billion inputs on these
targets:

* decoding, with exactly allocated data so ASan can see when a byte that
  went too far
* roundtrip for all compression levels, where the exact input has to
  come back after encoding & decoding
* differential fuzzing: I let a clean-room AI agent write a decoder
  based on just the specification document [1] and checked that
  this decoder matches the output of the optimized one
* A generator, written from the spec alone, uses fuzz input to generate
  blocks that are valid according to the spec but would most likely
  never be generated by the compressor alone. The generator knows the
  expected output for that input and checks that the decoder produces
  the same.
* Adversarial search: I tried a fuzz search for inputs that cost the most
  time, by counting instructions and turn that into coverage. I did this
  for encoding, decoding of any input, and decoding of only valid input.
  That didn't find much, it seems the worst case is pretty well bounded.

As for stress testing, I use a script [2] that builds the kernel with
KASAN, lockdep, DEBUG_ATOMIC_SLEEP and UBSan, boots it in a VM and puts
heavy load on the memory with a mix of pages from a real zram dump and
new content. After roundtrip every page is compared. KUnit and the zram
selftests run at the same time.

What I think is missing:
* Stress tests swapped out about 35 million pages, but ran only for
  about one hour. The format changed after the run, so I have not yet
  extensively stress tested the latest changes like e.g. level 3
  compression.
* Nothing ran on a real phone with current kernel, as I only have one
  relatively old Mi 9T phone that I can root.

Martin

[1] https://github.com/martinus/seqlz/blob/main/docs/format.md
[2] https://github.com/martinus/seqlz/blob/main/tools/kernel-port/stress.sh
