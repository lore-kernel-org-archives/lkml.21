Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797140747;
	b=q2zqIzWFxQ3xg0r0e71x9Y/nuxx0XF07UacCiCsPxX9xF3ih8H2E11V0hegH/Q8MUipU
	 HL1BOzZGWujFh1pjuV7/W+ItsWg6NT+lXByom3w/fXViU+vff+etCv8siLMUs6VX9zjTg
	 zZt5hp31L+RIdcgjM3NEpEtdiTqHiO9HVK9prDVnPuUg9P9Qk5xyzc7mdq5/h1LjxfQ0d
	 JY+6cy51bSYRxCpSeo5pPskDp5Du5Vgb1gZitnjy8AzAx/U9naX36l+1ufSL/spE15fkh
	 EXi4vo8Nh1A+fB/upQVOKzZSa09satwJeyf4qEMsKlKeFAb2cYzYocNknz80tq8Hqvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797140747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3oTNYznol6Sw9YTG0FiYQ4umZRkH++DL6jhWto4gEb0=;
	b=VE6YhfBvWahltqxeSGqk/Ri81X3/3cmuUIoMhz6xBKqzWhPOObogY3ocNFyxO8SKBUbu
	 gvhupCT6Yjkz+1RPMqrmlqICAOqmpR3cCszKNNGpIVm+7NLs+DmAYeT6UClfBlBSHxOqT
	 dbLcG7+vQYs00kCG7bNmUca3zrz3nh+gLGTcTfhP59WjKNY620N2n7cASfhINkPCwW2QF
	 6dQitnFF5UGC4i0/NJaGuHzie4nmZXw+/DXkb1Qa/4oFlq5ELcgRQOgQG065G7KCnIJfe
	 OXvKkLEuMt1ek4Nfhb4i4HNpQ7YsBpMXB7HH6bF21viEvmsjeiqZLqKEiXEFkGtGM0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erPyvqKU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25068606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25068606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=erPyvqKU
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-945e6d9ceeaso191581985a.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:45:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797140746; cv=none;
        d=google.com; s=arc-20260327;
        b=mxeIZjj65bi3k527vxR0EJoQmCc3fopzbzChLX2qDzYaKwpz6j9d/j6ahSbPji0r3Y
         EbWqiqUAjzIVgDED1IT+x3dsSn/cXbd9Fh9K7klIBKnJ6vINgwR5n6oRvLpwBCGUoGKy
         oR18jTEo+JoKndu+RexGcDLsouMHXliJ9RM3P3N4ehcSv8iS1EeS3b4s/KuY31qRZHVO
         es7gbZtMn1YCCBp/kdrTVfiJF9f6o5HGVOGBH5dF1zkACUEDaNszCirlByr+lqQQ8jcZ
         YPA8/BRvDLqO13e1hKBgxv60txkQxG4VK2Eh3UkTx3nRHVj4nu3TTXJuYO5QYkFwQbLE
         NTkg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3oTNYznol6Sw9YTG0FiYQ4umZRkH++DL6jhWto4gEb0=;
        fh=5mP0wJ9YEpFsy75Af2r5WFpJbfNT9WsNED7/IRNMWUU=;
        b=cOyGMWQoNwOyeoSBF2MeYUvIo2ogTCutmUKGHphtFtrcmW4aw3zp8euYIBol/FNYre
         F7v4HzpruruHWD2F+SlVH16EkCNSWjUgpkeyt2SpW49Mxsa7rEyee4/RiuFdfiP4CgiD
         JN0kWewDTFSffZTtqfPusbuHaFddJa3PhQW9qZhFdo2uyYAK0x4dnbauY4q/tneAoXZS
         9JxLtJNBlBqO9S/y8JMgUTGrvJ/pnTj74dqnJsc2ZU33k36kesuXEI0pg4TfR6/TX6sp
         5QWXpBs6GeZSbI1hdnKBCiyGTuuzcPzWMR07acJap+8XWJPcxj/k6EgFf8c/v3pXOXz1
         d4cw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797140746; x=1797745546; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3oTNYznol6Sw9YTG0FiYQ4umZRkH++DL6jhWto4gEb0=;
        b=erPyvqKUF8kIzJhWEdRrj+ALKzMpNxU26LzttWCumN7Nx9W2tuNP1HKrgMIkCsCuxv
         V+Rr8/shvE/9WHq6Fk4ud/RYeIfBAklwid1t9SsK9A4YZskDAdE/q0DE9oLvAx9bYLvG
         xeNiPCqu/S9APIwMKacXWOi1QsN4M8zeZJQowHnC1uSYZOtxA7+B7z+iCrr8qIoHmNSP
         GrX6htc12DGIsMkYLbk9eWrB/4D5WKkZ54xkoRIiOJBVDecGIFZrUOnw1mdOvP88SbGW
         f+FbVRfr25HBKI293lAXl6G59+ZPLDyv5WsxiQnVkxu/YK3LoQm0loMm+FTJWNVRaoId
         okhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797140746; x=1797745546;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3oTNYznol6Sw9YTG0FiYQ4umZRkH++DL6jhWto4gEb0=;
        b=dGZ/XJkCs+bmS23StS9cFAZJ11Y8fzNbR1HGe5bkh30bJCI8u22YpSEjAtF45hWlZZ
         E669MszOqqW+I+bOwHJQcso69kF4ophPcC0JqD3t2pvPXrQvpG5SXy3alEd35AB0r2d3
         mE5+b4QQDLMZAtRMP/FyFgj94SKGNJEAO+1YfbfwzZkWuXaD/jsnB1VW4DX8UaEf74Yl
         Cz8020r2p/DPgMgH1sty/7klgyvn+J5MgygGplK/cg6RUJQWsVw7HPU0Okc4RdDNatB3
         cuPdjgtg/5dCogoWjgmoo7Hc4GEbNO2UBRthXqQUwQVDzpoxVdYPx5IzsXqTvdHjrtEk
         EF0w==
X-Forwarded-Encrypted: i=1; AL+hErE9MbE4MgBoKv+wTKoAn+lC2MthROe+bH1fYAF7+o+8WWBcJq3oB6mKGe0NDfgcUhOgBSsVTAXSk34HQtk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8H5nDoMmWDpvFIqXu8tGTMEHvbawo0IJK2SN8om35XD/fEHxex
	mhanj2eTCKNnynUuGK1uZMJxzP2b7UHhI7NUzQBsL6DV3w+8QBa6lom1Y5d78H2UvgcMvbzBO9Y
	AgzXbeMxvkq+9D9ZWzYfO3uy1IIbNGS8=
X-Gm-Gg: AZFdTZcBcp+oWix5r4EYLBtI0zdv8lLeAbvAb+0FqeGZGnjCl7xs+U7EU4/hc+Yp34O
	cy5l9IbGTKZ8HDD0NjxI31InzcpXDgYzIl3tQ1YowCyeYnO7/VVLe7b4pSHIPnks7Z5sLFDCqPE
	8JjKPLWho7tj4ugEn5vvBv+xxpNPB42dYqWKP2noZdekV8V9xiVOc82X7sBL1LR/d/xesw2GbEV
	VRDZAjYfRPy80nopThQqqQz2NTFYN5Vzun7YRmXLUjqHK9qLI3oB4d0TK4EGd59EQ5knd3638yl
	5SAH50ezt+iaKCu2ca74feqXPtkmkq0DTuy24IO/Fgwj1lNKKYYNUHNEXvuJ2wSOUh6gyEOCmhp
	CAObaaSOQzht1H60isxzhPx0miQ8YlqJxoZv+me2XYm2GiNyASCQ2B6pH9q/CAKJDtvO3uBX8ot
	qg4AHye7Gg4mn9QAzXM+1dujKuqsWixsSRv20ndICnuj7zWyACdtlSnv+Y
X-Received: by 2002:a05:620a:40c9:b0:949:73f3:840 with SMTP id
 af79cd13be357-94afde49f27mr608126985a.27.1797140746112; Sat, 12 Dec 2026
 21:45:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201142253.1986402-1-shingekinocore@gmail.com>
 <CAMo8Bf+EU9G6For20ekOX+qYMAU_3R_m06UAsm0BhaeOV1W+fg@mail.gmail.com> <20261213050654.2617916-1-shingekinocore@gmail.com>
In-Reply-To: <20261213050654.2617916-1-shingekinocore@gmail.com>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Sat, 12 Dec 2026 21:45:35 -0800
X-Gm-Features: Aa3M54oOP1J4YX_NBE8-xzd0nFwMfl3Z9XOWoLSO_zAas1C7nY4Lff1EiEx4TMM
Message-ID: <CAMo8BfLm6gEjC=7GpR37vd9QV2gm8Y83Xt_DedXDb4f66SjsHw@mail.gmail.com>
Subject: Re: [PATCH] xtensa: bitops: use the builtins for __ffs(), ffs(),
 ffz() and __fls()
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Chris Zankel <chris@zankel.net>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 9:07=E2=80=AFPM Tzu-Ching Yang <shingekinocore@gmai=
l.com> wrote:
> On Sat, 12 Dec 2026, Max Filippov wrote:
> > > The builtins need a GCC built for a core with NSA, as the rest of
> > > such a kernel already does (entry.S uses nsau);
> >
> > This statement is not correct, currently the kernel builds
> > successfully for cores without nsa/nsau. All uses of nsa/nsau in
> > assembly code are under the #if XCHAL_HAVE_NSA.
>
> You are right, I worded it badly: by "such a kernel" I meant a kernel
> configured for a core with NSA.

I see. The configuration of the kernel is supposed to match the
configuration of the toolchain. This is the only supported combination,
there's no point investigating errors if that's not the case.

--=20
Thanks.
-- Max
