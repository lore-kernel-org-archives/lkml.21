Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662755;
	b=fkX/A0CBA559oqaFppePAAyjRHVJAXAM3eHR9h8ZnuoFGSrINa64BlJuValikcTnoNBX
	 sPmZwv7OUljr8/SceEsCcY7CQKvIzTYyF7bPeK6+bBTKti6xBOtLsgOkqI7p8TZ3+nRkJ
	 6u2UjTSRau1007J4zJ0dsEmmvI5iJr5HkK9NhxK7CLVRZRYoYrZc+70zSsGpzPg4KZKaN
	 Tgc12GEiNLBebgZcHNiXcRXN/UyP5flfFihxLRwlIPaekj1TgYyMPSj8OQVAccVpMF2bV
	 RTe519kujGpjg6GFu3XIOgO6WqhOeEkeMU93y6igtXZc3aUW57oaLuJof6b9IzcvoBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
	b=J6xrL9F5UoRfn4FRktt0+HDJRpqDx70gGPUJeB/kI+2zR6CMljUc/9jyvaOl8t1KzbQ9
	 QCHGSbDwhrrRTcLZxFN2uo7w8amDOYK80HHmkremKFPJcaUxpCLbMW5hevEHD2wZAcRMY
	 8fiWM6maboz9F8XS+cTMWvxq6boyMDF5o1hr1aI8H8f5E2zzGnX9inCd3w4cbBt5heiwl
	 R9WCbEd0fiYSkBfKuBZA8cD2upkitR8Q60ORl7gBQoAVuZwi/zD+fXJPYZs4o/M+HLqQw
	 nHzPTRiZo3glAgjxHS2a83akBuLhnijve/BBFq8wmcc/Zdzv8zTXWCRxH6yCZdKUpPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZuOtAiL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF979606A33D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 16:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF979606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZuOtAiL
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b01d6c2194so2492601fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:59:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796662753; cv=none;
        d=google.com; s=arc-20260327;
        b=CmwIYJzka2GZpeAXe618WoEAPRB6PK4Ewm7kTQvZGSFxtZpaKYu1BjCBAbbThLumDq
         +Dr+xiCqVO2EOZym+IJTJ4NV1zupHUnUl8IRwMbo4gtUkdZMsMRaATZ04Pax1a82UVrb
         XIGVH1HDI/hYztm2neqhbCfNSHR+y29xaSaqgy9z/9EcEeWARnaBKbVo4f/gSKDQbjmL
         YtsO8LULD3rioI1+6Uvi+5e1t58Ui8PFcChpMlgAbGP5HKGzeWOiTiwr7nS2uSnVDVSb
         Gs5ufj6KKnXbgjKkNpPlj9TsVW2zoojRjJ560inS47bNN+Un3d7TiTiIX+P3rypvWv/i
         fOPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        fh=S4P/MHmcRLqDWj7iFpY7g5XX+uyUmqpXCp3N6oM5YBY=;
        b=lAUq8ktBaP3HrnFUVkce/czI+AsimFatdq5zDgweyBUKbqYHjMDf38CUA7frDtNXBw
         Gyuj8Y3xt6ACVkiWyA4chySjpeuhewaagLu1gpugjosdZp20JouCbCToqwDPkDe+4S/J
         sAV59iJroSNTYBq2d3MuW833MzfsicWCggeJ1yWXBiyARyYW94+OVBW19zHIfPHUZokJ
         /B51LkcgIMX6H4Jd7bhvSJg1YfFrRmItYNKFvz2iF3PwKigwS0QAZQs7LhsxUSeciZzD
         B1Q1r67tFR9BNnVKamCjy5nSnLuUBYSUsd1PE5vSFphZNSmPh0/Lj7JnSNc4ioC07zGM
         Rybg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662753; x=1797267553; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        b=AZuOtAiLTD84RvHGSoX1crgs6bMhJCp9lrSW3xNachVgG+3P+GMoW+qzw6xSLRUx3M
         a2Eb8di7vS6OxuTHr7xpdMYs7GhuJh5e/sA8omrN5ZO0xjYbTtE7I+URD6y9AdrhjFBO
         NlDaXPJy2HlwRZP2W1oG2cBEZSNUUwz+z7eq8iuTU5jokTveeHbqs0DBPvGawdCHzgbW
         65trmK5NhKoNYlOIzilnz7zQzsxBtLLb4l4zAbTQk/+b9C0ZWgpuGKagJFtwjHlUu3+W
         /3bkaOirYWyMyunN26pYCee5HQpjwDUe8iSjjH3HJckZ5DSMmyiCHIbfBG3A5J+dUV12
         4yPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662753; x=1797267553;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLnupIWW1GRwVs5Kk8EM5+65U9kB2YHdBC/Tj+4gRks=;
        b=zUEPwfGW7BAo5n5GJwSRwmvzPwZDChwWR2pj5J5l1HvxIUBbqZNhrU+SJrYdUjqSns
         uzqINKaN4j9x/28FpypMWsHDurQ4eNXKAdgJuZrqoeWtEzWkltBUlx8mPXPgdLRsG9vI
         2qbC8JJ13b6jF/sCrD42kczwF3owqpBD6J68YDECzEUc4GLoAho02ZLivzOR0eY1kgFl
         0BAIXNHGkmWOn7byEUm7neMH+aBEMEYRkSv4ip3GaHNHdBvKeJ4NHpEf/340YRQe7EDL
         nTJclFNaQTm0qZlcFcZa5MJli15sh/NMDSCYX+F6SFgAcbOzZ8MUcFyt9jcGlpBr0+tS
         fPvw==
X-Forwarded-Encrypted: i=1; AL+hErG/TKoYnGEIE8Qkt2216Uribi84mXFZRt+uFzzi1HP8mACCrDr1Aqy/VrrbtpWhnCY0pJiEJ8LCwmp4538=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvpUffBIDN6df9YyOfOHGU4mDcP0dI6IGF1cM+6prm4TBfHCMG
	DhFKG2YDboC5Ff9ZZCA3CG+FYj+tiDbWRH2Dhkw6TPg9TPbdx10YIokIyhWjNcrwKDGmHoN4spQ
	4L29Wp4L+eu3iuO7JFaDobzueMjGbNY4=
X-Gm-Gg: AZFdTZcwqvcxtlSjAiRv+n4iXz+Lq1avePCyraqobdwYn2XNILE4+M7c9rzi5xhoBqJ
	FsAO8Nfd5jTP4L/LYrRm4aiRQWYrb8PkHKMX4VzJ3sHMlQPCWzSP3aRkRaAQP1wac7nf12GYrSH
	alzFFQxBWKDzgnFUn0VcdZ21YASV9eK9GTjJ01yYFwbkzeaVG44GU0ksbhAGkGlVpuhOFI6Ht8w
	xLl2ZuUrzbNrEeAeVbPphWv0Z0HmUFq7FaYqdtxIFpz/aNBdxDkGyyuRXbMAK9D7bkN2bonuFgi
	pAQpiqIIAlrkuAzhe3NEfSNnMmqaYqtvt3gOTkkTCVEi3BVQBu4Ww9oDO/HKqmVE9zb/Td9HuL5
	0GrAgB74RKxdMTbBWfpSt5qZN93kvFPx4AWavlRU82F2MhAWuCgZldup6Y4AX4z5vjfYi0rm//i
	a1aKJjBAw5iiGXlbBayIJMpIraOPA/F8piu+MdBXcCArwD11VAScH8ZlwNMhGD64UFUaGMgU28W
	PpGYJFF5ySfXBoMFhac0IPW8I8ZDnYqn5FdDQwsDqPLGQw5SChiVxweNerjXYY7M5s7CZSs+Ovw
	U/b/AbUMU66uGqNGFg==
X-Received: by 2002:a05:6512:6203:b0:5c3:99e3:900c with SMTP id
 2adb3069b0e04-5c399e390ecmr1193676e87.3.1796662752652; Mon, 07 Dec 2026
 08:59:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112185748.8877-1-da.gomez@kernel.org> <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
In-Reply-To: <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 7 Dec 2026 17:59:01 +0100
X-Gm-Features: Aa3M54r-wdpvWN4lGpCsYi9dbxOzzEa4qcovoexXcq-JFCaFofej-_a7W2zYduY
Message-ID: <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
Subject: Re: [GIT PULL] Rust XArray for v7.5
To: Daniel Gomez <da.gomez@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Julia Lawall <Julia.Lawall@inria.fr>, 
	Corinn Tiffany <corinn.tiffany@inria.fr>, "Liam R. Howlett" <liam@infradead.org>, 
	Philipp Stanner <pstanner@redhat.com>, linux-fsdevel@vger.kernel.org, linux-mm@kvack.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Samsung GOST <gost.dev@samsung.com>, "Matthew Wilcox (Oracle)" <willy@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 10:33=E2=80=AFAM Daniel Gomez <da.gomez@kernel.org> =
wrote:
>
> Would you mind picking this up for the next merge window? It has been in
> next for over a month with just minor conflicts with other trees.

Perhaps Matthew does (which I think would be ideal), since there is
still more than a week until the merge window.

So I will wait and put it on top of everything else I will send if
Matthew hasn't picked it up.

Cheers,
Miguel
