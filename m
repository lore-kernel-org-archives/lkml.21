Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798723498;
	b=sAyhPC1HKfDTz9/ZKTKeF+wGtStpnWMwDCI4Mk5LaBmM3oQrayb+TVSaMjezACTygnTc
	 LYaAU16eWB7RM2DiFbgczhD01fJBlbZ5jpdsUM0bLI4Hf5AG0u15DdgLybns8LOzX3yDB
	 PHSEQ3yOCB3dezp7s+5Lt9TrpLVIn2y92UoWXvDLEFrAtHE5mfXgDcu3kcYNpH2c9jNtI
	 ONsHKH3gOaYJGvLUEWUF2qVapgZ8BnOAOdeU9ixF9hIlmql5OWpg0nAGlRBKEqJg1iWOY
	 c/vVI+W4V58OWREdhaLapWlhNpMk7l5wPRjou1TPzFa0dWSehB9CNnEv4eIMrzYLigg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798723498;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=liBZAhVumhaVQXJepWKq+/ceKt/UxYhdTe7atnhPjrw=;
	b=Sa4cSdTSvtyGVP/An4Vsta//JFUVlrV/CnbUPzJ+Q0o0nPwnBqHCINA3vZCNTj9iQxdQ
	 L+e3ZhvHWobKfj1/zCcHicrZ42I9N+wrCrDrRCuyX9zsIRJrE+8nsSpMqNRrRuaEHHGaI
	 ZZACZwu0vpSs/UNVG0TQ1Itkwp3ZTmePmbHfGD+MnF4IatuKpGrnbwYZZ4yGBgWd1SzXp
	 v3w0I/7VVl99vCHs81GHa7FbhWHeqfmrjDAt/EV3eBNE2x5ePYcW8KpCpYP2S5mpKZweA
	 pC6qwOJhTyYdXJK4BbtJBEXiiU3OzGfqgG/k/CscU+WMpL8+x/dz+E5xPKMAc7H+tPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4op3DUT;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D9B606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 13:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D9B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4op3DUT
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so58514705e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 05:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798723497; x=1799328297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=liBZAhVumhaVQXJepWKq+/ceKt/UxYhdTe7atnhPjrw=;
        b=K4op3DUT/AKipMjNTbf7CO3jdM1coUwNQ9BkmbHkuamr/rgaOPRspRFd0qN5OsoYF9
         8ssTV5juQVBwYROPePzU5sQ6lo1x7IH0Ienwx4CG7ln1OiGu/ksG1gGho2gbPOqqsgqn
         AJHfak69/HRzSPKxIS8B7Q5gCQLTS2Lwi8EGmWAN/ZbkXeclZq4bk81p3Jw4zmG5PxcT
         uL4Cg+yuFtH+8Vh1zAvTmaXJhaWToP2DkjUdlzTNevM8hqDvcFy9rY3IUzf3w5giyXx4
         nvNT/NcaTWKlH+AnNCdZs38ggjPiFSP1KtRgYzJtHqbTgAQUGTHiiOoWnshWb509BeOG
         V3EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798723497; x=1799328297;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=liBZAhVumhaVQXJepWKq+/ceKt/UxYhdTe7atnhPjrw=;
        b=aarEKYwpD4LfODR6kS5jcmfoWBEah517UGH2UHO1hA9Db5KRybtlwsL+fBt8TR2APb
         lPm66ZmZyrGmpY0lMJj0h3Szlq5KeQh9NHcjc/sxouM6Pk8YEfeH8G6MwKgUlZrcU/JI
         nR7k3oA6p3s/0xLtmgi3HTpz095F70hcrbWNiG/FM0ihONHBfhT3jxoGMsrVn6+tm5qH
         m9nXgCs6mSYhh5YKavaL/iCHJZK4vknaSiu4hllA2Npe7pjWXmYSbdbMngr9PEwjKXpk
         VBItDrbg0NCIECIMelYkWan3mmjWgAM1xO9X/vVrbw7+/D6PKnQXjmiMqD6MPprT/oDf
         +reQ==
X-Forwarded-Encrypted: i=1; AL+hErEv0xhJUzTy7aUV1SU2+u9Rgyl6HXkb+2Cevv7jAc6scZyNingDCfuViBgIkLFBJdS6Ij5l/eIL0xI+8p4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXcDm2kIpkIxExBpLBXAdfFGwUXGVGvVg2yVHKw8LezMF/oWVa
	zEx4BGq/902HjAP+gcn4SsD6nroHAFbD/S965YqAKSks5PNmydl39dwQ
X-Gm-Gg: AZFdTZcX7WY9DAppHPSTLoYev8pvNFf3KHN4VMLG5qzcQbHEBm56I8lA0N3812WLC/7
	XXM9AZM35UugP6kfalQEW921ccG2Ri9i+ar59V3MP6uGrz1ypEnRRNxU/zbDbDAmc9IA13xfHGd
	Tt7slerG4/bgg4nMsaHxf5KzH8hyrBV67vgNSsd6F200VANDg5osOhghZ2nROlrBQ/lNc2ouul3
	iCOS7PLAf4tJHbLevrF+V+VVOgRh7sVxVR80NOamlX5Q/5vDjP0jNsTygJo8lcUKlS4PRVrm/X+
	D5zBoNCUb80wzxCuy3MqM/fb0RkxiBnhwvl/dPmzI/8N7UgVAJekPp9RPu3xRas1yhE5r7qhvN/
	mE5z1uzu9l+Tx4yuLLVXjCkHu+8Pi+pklgS1AxRfokqkcd08xQpJHzK7jXitHjD02f4sIyu1pHi
	7xAsA3w58bLA9V8ps2Hce9XrNEFkwdBIipKQ/r0QwPmqaMIre43EPdO50gjyrHqh7FYX7VCXo2c
	wILO+PwVQ0x70KiuT2aZCX0CiUjbOhA7k9RndYQojRCLFuLT9rezj6djeyTzfNmdG62GeMbeBbm
	juWOocaxPQn3w5DOhWP94NLjjBUc6s3F9u5eakjIXWzn1/cQPIghqsB0Ek7JXbisyqBjYQdWeWD
	LD05ls9mMLZA=
X-Received: by 2002:a05:600c:8b74:b0:4bd:b28d:ec1b with SMTP id 5b1f17b1804b1-4bdcf8923ddmr439001475e9.6.1798723496395;
        Thu, 31 Dec 2026 05:24:56 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm624389835e9.2.2026.12.31.05.24.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 05:24:56 -0800 (PST)
Date: Thu, 31 Dec 2026 13:24:55 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Daniel Palmer <daniel@0x0f.com>
Cc: "Dr. David Alan Gilbert" <linux@treblig.org>, sammy@sammy.net,
 geert@linux-m68k.org, linux-m68k@lists.linux-m68k.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Make sun3 work again.
Message-ID: <20261231132455.1bce8bfd@pumpkin>
In-Reply-To: <CAFr9PXk-Uv3p+dvGfbUft8_FQWWeZsmzN6qkSYfWdSL_q3kcUg@mail.gmail.com>
References: <20260924111851.3501100-1-daniel@0x0f.com>
	<azWiibkZHDtSAlSe@gallifrey>
	<CAFr9PXk-Uv3p+dvGfbUft8_FQWWeZsmzN6qkSYfWdSL_q3kcUg@mail.gmail.com>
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

On Thu, 31 Dec 2026 10:26:01 +0900
Daniel Palmer <daniel@0x0f.com> wrote:

> I have been working on a completely static (no libc etc) userspace
> that uses nolibc from the kernel source:
> https://github.com/fifteenhex/smolutils
> The shell and stuff is very limited/crude but I needed something small
> enough to run in 4MB of RAM on a sega megadrive.

I'd start with busybox (which you probably are), but the nolibc code
will need some work.
- You'll need to stop it adding all the functions to every object file.
  Instead generate a nolibc.o that the linker can include.
- You'll want a rudimentary malloc() than doesn't call mmap() for
  every allocation.
  It may be enough to have a un-ordered free list and scan for 'best fit'.
  (first-fit generates too much fragmentation - I had to patch VxWorks's
  malloc to use best-fit).
  For a static binary using [s]brk() might be good enough to get memory.
  (IIRC the original sh called brk() from its SIGSEGV handler - I wouldn't
  do that far.)
- You might want a printf() that does buffering rather than doing write()
  for every call.

David
