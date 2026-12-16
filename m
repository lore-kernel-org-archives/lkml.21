Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797442319;
	b=QTkoSqwCb1pO0lSz1Ph86TmsCGOCEP1+ZUXJ2dFgVWVEjdFuPxFDm48zAkg6md8CZGC4
	 yCd811MGvCHfob0tn8ycayN/PPrzFlBauQG3QA2PgIEf1Hj4+cgmB+8B77xK/NipYvzTi
	 hwFDx1jullGDf2EEq6QkD1VfO4GrryqHM4ziiAg4WHmQXdjyoHX8UgdYzgirs+o8yBe+K
	 kUpHDzp5c9WOILMZKevBRGLlA/nNowCNPx+M6WKTPvxfT7/LZ4lB7XZmVMymzSr8FBQoF
	 l2WDX89euEQ5D/5hX2Bps0ULcE0r7BlZN0CiZZEQJSK7Cz/WnlMv9rcF4S9JCXvt7cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
	b=fGPZyfaIqIunxgsftyKPuhyTOguwOk0wB00380X9g5WdaPMUomY0tOjLDWAv8BToHmF8
	 g2qHSGIXKPN0RpWqYErIxAFd1sttA+y5RefBHPlcbXb/g3H1obpTDsbDIRazNjV3C+1Bw
	 Rua3OiKHN0/rkD07UAM7prJ3EokRLGzjooBsCKF2k0kJn77kSW7GkAZYPTRMRk7Z0xzqz
	 Ucn5F3M6mCS2lhfsLEG7iXZE8KUKqYU3JsTb0suuzqdSMhoXLZvXLsx70fIwT/dpvRY07
	 l2taJmsz7Q5Wul/7aWJFuk3702ysPX0rufIKBgKQw9OvNW5FNEfBkFEKKMEZ0s90mew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpenF9TF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3AB606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD3AB606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpenF9TF
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-99e145569c6so485881241.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:31:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797442318; cv=none;
        d=google.com; s=arc-20260327;
        b=oQctFIlQpDSNkYlqLMLMSZ20Mo6UWwIzUKsBeN1qHSHIu6jlMjKSSyl2pNpkykwacZ
         Pn8o/8jdgZeRQhPDH/hc0wxrkNFfgJxWZjE5+jdZi16af+On45uQiOVt7iuZo3E/5WYX
         LhNOWEX981TSd8SJQVvAeomtT31Y1KpZjkAUM5oiNn1q2bqwHSVkPpEuI2f4HnLl+M2b
         v7cskO1Sdut3vCReParVKJyJVoFQflgCpyo07wXOrXESO37cO+wh+miBMi1NLJMi4zHV
         2e02KBEyeIxvkqcbLtqXqzFEF8xD+ovl/rJD3eGe3ciOKchKwa+9M+yQdD3UKV+rEZEE
         /OBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        fh=13j1FD0XRumGCwUeb9KZ/vMWA2RO97GzNxoARyYsRqo=;
        b=iVov5ngoDVmX23ji4XwjENgbuko52ShVpyzk4mBWC67C0w8B2+oAxIauZQVdLyiiWX
         m55JDdNuFM3utyI5XSvmkWRt1xMRL2grazN7vSTQJj0YUxMlDhDfOcOPhUP/yj4jmjYT
         Zz8h34cyfNu1GA4zP7XACJkevqliI4oMcqdbIodjsWz26rltR2HJrNJkDO4Xa1955e3R
         uBttzDx/PW5uFZFseq957ppVC7V1c9x3vO20fDlFCcCjhPVxdu7uCCrkOqRmaTGQRcDq
         cIg8cZNQsCspDfXHcugL6L9VPgAkQoqUXXUP4F6YWP39knRdRSJUWlZxxFooD+tJQytZ
         vLWA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442318; x=1798047118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        b=MpenF9TFIu72YpARQQ5RSGV8lsT8q+owt/BoUmGe9zPE40yfY29kq4weGnY/GTMxm4
         jeJjMFEMbfo1Uh5VgbnS0qCANW+jdRmiw/a29bQ+LRm+WyEpvqVQjwQ/GQS4gtqDE80K
         IW17hqJrofS6ZftUb14CuWQeNttw1oTJeCn99wDd5WpIv1ZsGkr8ZawO+VyHLLVoFnTb
         E7EwuDKSx/OnwDnwz2uoGbDR6phKBkLZObLUGSoyGgDqbKm8rqyhExCikzmncGAgqRub
         c+snhjFlcvfgLW0CB+NBpQKqISTqX1gO8vKZRpGtUGoQghqv1aonDCVbG6MgQg++zVEy
         nOvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442318; x=1798047118;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLP7IizXb9tZ/38ZlTDebSZ8ckwMk5xK9Qac74OD/iU=;
        b=SIICjuQPN5P7quJBIq7fR4s49nxJC2pt8H4+77Sp5HgYuhiEOIGYx1nzlv3m1GN2ht
         MMmeqz4vICnxXfrqSkCaPIY6W2EbS0R+SKepsWzpN80E3jD85BJo39bQyZIbtTb4Fyj6
         DzCtOHzjPQkNcyEOQwpoxsdmMD68I/H9nPEdDUYEiiXOe2T3zgAKapV/AlGOUY8GWnn+
         qLR1mLIq2A+bLtVFewSIu2xkVu7bpBb3rWtxtfT6nEOFTFfkdOtIWVUOwqtXraf+BoTu
         8Fn2hMTHRKLtnBWwc68lEB026rMS2Y3QDE3CSkIqkvFm7JIaMDUV8BxbIsrpvL+yPGpo
         sy5A==
X-Forwarded-Encrypted: i=1; AL+hErEmBQEaB7IlFbEzbI8Ncwr+/OtY/NPB1feKwsq3Q6wc32uT1dypC3z3CPyC8dMRQ1gvZAKMaTxFO5Nl9bc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAY017s1b5abMYSZnhdqKEbbwYA62J19Gz69l/jU+6j3fYLTGz
	EjPBbf6g6mmY2T3uhY/Hm7JSDbefZ25KRJNb20DyHy2SgaPohbSxYxGpRnjlQkzJ5FVw66Reev5
	U0FGsS+3SZnUEzZsY+NyuC5dD2ABWT1Q=
X-Gm-Gg: AZFdTZfYQ9fIy5DW7yH4A12CJ3qdB9bqwsIMQOkyQtOFO9VAgtO+8yy0zqBdJbmF54h
	FJJqHTN//QrD1H2CJlfn5pKbnaVHzCJf6Uv4Vs2Ndpm9ipBGv+eBnJRUXDCs18L8/Ij3XboXaw5
	NsxawLCS7uZ406CWwiM/7ju+D70/bfJ1VjBe7AjjV5HNRIA31JA1YBVHweQps7TpYfYtwfpZGLD
	F6GRtND0X9BjSEX/kKDfxSs0FJnbziPCj7uAdlHgHFSB9aSo3bINu273KDb72lG7m8MCIt8kT+3
	CBOjGm0AxBLxk0h7QQDiwtuAFDv64VhT0Q4gd1NLQtVvRClNHyWXSz4KCfcmZC5e6kuelEOpzVr
	NJFQzLA8uimWaQ8GdhfBiSjBJbsrbSgOveRk+ZmUkiFUUR8B30AQOKF1129X44vjhQw6T1EQFQW
	ncCmHhIxOT7FOo+Pa/Wc6CLi8YAC7OrtS85uJcMiYVErbU7knBBTxMqzN0q6nvH9H9mUCfJHo6N
	MfsS9wKj+UY7OPCLNbZPpqGyBLjL6kEL6DdxrMMAEXC4MeGyP7hvkoMowmbjaGQw3vLo+k51g==
X-Received: by 2002:a05:6122:6b83:10b0:5f1:9ff7:f424 with SMTP id
 71dfb90a1353d-5f1ab6aacf1mr1555634e0c.15.1797442317542; Wed, 16 Dec 2026
 09:31:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-submit-serial-8250-fixes-v1-v2-0-db317bdfd2f9@gmail.com>
 <ayJPtwzHK0gRStfQ@ashevche-desk.local> <2026121609-stinging-audio-9594@gregkh>
 <CADvTj4qF8Wm-jCm6NQE5S_Kj2NrCja7Buik7o5_5AM2U2cwdFQ@mail.gmail.com> <2026121630-duct-subduing-f71a@gregkh>
In-Reply-To: <2026121630-duct-subduing-f71a@gregkh>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 10:31:46 -0700
X-Gm-Features: Aa3M54qr-4dQiJxILlYtCwwjsx0jhTsaIEFjwQyIDGgsAhMb5HjebEu386UXdIk
Message-ID: <CADvTj4psoN-jM0nW__A24TAQh71+m+=Kzy_mVUPUb3bSgM5ZmQ@mail.gmail.com>
Subject: Re: [PATCH v2 00/16] serial: 8250: fix port reuse, runtime PM and DMA handling
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Jiri Slaby <jirislaby@kernel.org>, 
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jisheng Zhang <jszhang@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	stable@vger.kernel.org, Leo Yu-Chi Liang <leo.liang@sifive.com>, 
	Raul E Rangel <rrangel@chromium.org>, Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Crescent Hsieh <crescentcy.hsieh@moxa.com>, "Chuah, Kim Tatt" <kim.tatt.chuah@intel.com>, 
	Vinod Koul <vkoul@kernel.org>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	Ferry Toth <ftoth@exalondelft.nl>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	Tony Lindgren <tony@atomide.com>, "Matwey V. Kornilov" <matwey@sai.msu.ru>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, John Keeping <jkeeping@inmusicbrands.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:17=E2=80=AFAM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Wed, Dec 16, 2026 at 09:01:33AM -0700, James Hilliard wrote:
> > > Yeah, frankly I'm just ignoring these as it seems like nothing is bei=
ng
> > > tested locally and they are using us for a CI service for some reason=
.
> >
> > I have been testing with local sashiko runs as well, but it doesn't
> > seem to always match up well with the public version running on the
> > list, that could be due to different model configurations though.
>
> Perhaps, also due to not good enough testing?

There are currently a very large amount of correctness issues that
sashiko and other tools flag in this subsystem, fixing them all at the
same time is obviously not feasible.

I can easily find more bugs that need fixing, the hard part is finding
a good boundary for scoping fixes so that they are reviewable and
so that they don't trigger Sashiko for pre-existing issues that should
be addressed separately.

> > > Perhaps a LLM gone rogue?
> >
> > You asked me to combine many of the patches into a single series which
> > seems to have made the sashiko bot more prone to picking up additional
> > pre-existing issues in surrounding code. I had kept patches split up be=
fore
> > to narrow the scope of the issues sashiko picks up.
>
> Putting things in a series shouldn't have messed with sashiko, as the
> underlying issue is still there.

I looked into how Sashiko handles this. While it reviews each patch
individually, it uses the state of the tree before the entire series
as its baseline for determining whether an issue is pre-existing. So
in practice it actually does mess with sashiko in a very significant way
that's somewhat non-obvious.

Sashiko has some rules to try and prevent flagging pre-existing
issues but AFAIU when I put patches in a series Sashiko then effectively
widens the scope of the regression analysis for each individual patch to
effectively everything the entire series, even when the patches are not
particularly related. This may not seem like it should be a big difference
but in practice it is as Sashiko is so good at identifying bugs.

This widening of the scope is particularly problematic here due to there
being many pre-existing issues in this subsystem and also many existing
issues even in other subsystems(i.e DMA subsystem) that then get
flagged when the regression analysis for each patch is actually being
done against the changes in the entire series.

> The point is you are "churning" out patches faster than we can review
> them, which implies that you are not actually testing them and they are
> being created by a llm, not a person :(

Avoiding this is exactly why I was isolating patches as much as possible
and not putting many of them in a series originally. It's significantly mor=
e
difficult to avoid Sashiko related churn when unrelated bug fixes are put
into a series due to how Sashiko works. It also greatly increases the
quantity of patches on the mailing list since I'm then re-spinning an entir=
e
series even if I'm just fixing one issue in one specific patch.

I actually was the one who added support to Sashiko for b4 dependency
resolution to make it easier to keep unrelated bug fixes more narrowly
scoped while still allowing for stacking of further changes that touch code
which has pre-existing bugs on top of smaller isolated independent fixes.

I don't know why you wanted me to combine the patches here into a series
when they didn't conflict and were addressing different correctness bugs.

I had carefully designed my original fix scoping and patch splits to isolat=
e
fixes and make them easier to review, combining them all like you asked
kind of broke a lot of that.

>
> Take some time off, relax, there's no rush here.
>
> thanks,
>
> greg k-h
