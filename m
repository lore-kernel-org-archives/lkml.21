Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797845604;
	b=sS4D0+3s0vkRpFtaR+OjZQ2qUWlE3Q5RHzWmmOAUfUnnYs8Zv9tMXFuUlXiCAhKOBJqi
	 Tb+CZRERvtiej7Fq8otq6aldfnVOCoiM8wl2zH8t+sPby92Ten9iKUVdgjY2X+BN4daCc
	 JjNNijT//36d8ISvf6l7HZ015B04gctcOw6rX2B8+Oeyzt6gOLKs/hEyHGZ+poL4rCyIe
	 bW0OnG6Y7S6sPnWlJ9to6SRDSuTQVSuZs/ZJXafZfF6QKLKlfftdbk0VUO6sxi03VLpY8
	 o/fVXTHrfsGbJEkzh6lH6PbJcnprl8OI5ESGBNnr2pmq5AAsSj7gp0SN5CNS8DyOZNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
	b=sfn5EU/bRXi9Tuqo1fWeWU+wXbqJvtuJGt3iDjhxnXiFaHowQphNGKrDAeOX71ZCokKB
	 GFNViGSzUCnJZ61JNNj/9vm6oGZEGzgfPtSUR5P1QkXtd1LTPFOl4I1av5R1hoMxOTXXT
	 GHj5nQIhtlbwbjMjldEzSSufOQ/oryFl74YCgHsZ5ZyaXvkagn9BjGl62AP+jEBKPaixO
	 mE6sHmIDN2C33c0OUjZDTepdAwpAvjsrPAOr51/9uxFkPq6rw4ZCBXl5NTZnt5LiZsmXM
	 CG1d6MMLX9c8ZGOj3j9FW1NZobOVepI3oxAnCgCnLbK01AvfY7dlX4XEGyzwzYI9jmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iLgNVbV/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23728606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23728606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iLgNVbV/
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92479b22e94so1919416d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 01:33:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797845603; cv=none;
        d=google.com; s=arc-20260327;
        b=Jc6N+2m/xuVgq2giODmiUfRInuwUps0fqAEDMe8hBcuy+2izBKA0BvkTUg/lzHF3dH
         LaZ6RieuBEJsiHliIQp/9Br7x90dR9KHmrGaEZEXQ/4WODbXRLu2LRzeRuf/L9MqVnyD
         i4/8sxhyGA++oaEDzsk23BrYLXdhbahR9lv+JFrMi7L6jkkWguBBDJEqJ2daS+nGSmEq
         /F8sycC0J7l8ko5p+StpCio996yUdLipqBq2JSvwNjRoYUZw+mw9VUOvnOwSwn3Il58B
         SpDas7rhtXKbl41hTw5LwnSxMas5cDT4+7vzR3ERyp55QINA/WY5W9VjWEx65GKKBWVH
         T7kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        fh=VkJ4AhtYJece+BrOlQTFOPXILBAifdz7Az1Qo6aYUu0=;
        b=Q8fnnM+hBXN2Yi3Rh+n4BnbNRlnNJ6cwHVrb8Mb5ylypKJricP9EWg2fCtegNvadim
         wNStJB8SJ3QYlHcNblDsKNgqtWJRz0smUT8ag139CcbV88c8/Hbiaj33yYO0Nmr3VZvA
         0p6vW4e0oX6d+lXIPTTJmW4vuKSCCbho/nzu1XdX6euvB+/6Wkh9L8k+/Ks6pxEGuicm
         CET9XcBNx5QYkc2wLYCkKCKZ71HjJzOTLI8lH2L1YWzIli0PN07W42yOj0CQPAxwXnZ5
         ulZMOuhci70ggpE9u/Cr5ROIjrCG+NgCijio0wyIPf6HpoA++JjMNafDF1lXe5roY8ZY
         iqrA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845603; x=1798450403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        b=iLgNVbV/8w80QxyJTd5EiKnDf+lcEhG1qhsdUoLwY5mD4TkfhaLoJ2mD9FBXGgIjIR
         F5vEnUqWEimn1zC4p4UQXtbYuPG2a5YW604P44hi4VjR5TA+APAJ52uArqQTSjCZN1mq
         eEIJVVi38cJ4V3DCWdaIgRvQOFdiZcQXBA06Hjf4O103nYmDRK+eLUm2du3c4R6e/mcA
         hoJJs5lEgTcz4k9WCZj3cDcxtM2Dh4FQLyxZRyM2qX7mpAK94uAXT2xO4EE0pBLfv865
         JmYjrXgO86jn4rdXNeEzxoROAs/FHhL2T910bQJFgGZjcjNemLfNdD8uevJLbfrbx9bj
         TXQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845603; x=1798450403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDLiZNVzSHY9otPAncdXm6UDq/dors9WOhCXnV+/fGg=;
        b=KnZmOGwyocX7oGkavuxNvndlZGfBH2NtkSpo6IjAuhUglAxOvE5vCaNdkaRqsOZ9tJ
         rHa7WXFes1cIimLagz/gaaw5ZtBh9rJrCHdXQG7uOsi1m8njr+xKlbACKkJesvVMU+0/
         MRiZ0LG/WWr7pxaJAs9T3820YI//v2tYf2jyaD1Tkf897DenYPTp6uxL3xpdHL0KC2b/
         fXxHLfx/UN0ZGnzBUpmpL6PX5JyA/BamBK57SXhurTJmRvh8+CVHzXR//CawWM3uiNOI
         zHQyBwTJPNmRaaSGfzzzzb0lYcX7qgJVBKLhNuU1l+BwVflG2AuQRKEHEqC+J5F74RgT
         kWsQ==
X-Forwarded-Encrypted: i=1; AL+hErH+Dn1pfPDpv+MmJrSKWxJ0Z/SgtRfmQ7XrGL2/v520Sip5+m/jAejKde/B9WFSPw9aPPcCAFRBVVnON8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uESbnXSNkCe7Bjg0Dof8pERbR51gerV3JxZm4r/5z9+2Bzx++cZ
	KZA/eC5vQN7Ma4Oe8lO1pkhEqBpA2T8Aozm0KeCVbU4K6a/e484fE6a0hGlKs8oHPx4a/ODkic3
	6Ew/6nj5gzJmRaoWcJneEZNb5JojWYEQ=
X-Gm-Gg: AZFdTZeKJvguvOxR6PBHkcO/kZtkvylAkEznu4ABZgA7zNAuC7ONT+oPibr6GBoYk+A
	ykEOFEHW/6Llv+qDgEFKSCBwjJqC60OgH31E2pEoQvn/p+4G+yAGvArwa8L16+ovfB6tExTg0Fm
	dLo8todV+HW+XjQRm2uvTZoJvjBM0qDiosGW08a9jT/Qf5ZRGqGA3a8pKnzFjs/FDmB+aEL9qAy
	U14TfSL9WeyQXopeevlMML749xzdawxPa5h0Ws5tvGZQKyU4CSvH86pwwMQto5NDRoIH1e4gff2
	7pHOFqwwx57ZASaBSVxnvC1NqMEzdi6faec8eaXSNNsQhsvQ570MJ3smclcdDlWoZzlINryltKa
	U/4wKVIyyrPfqMm4rNbHEuJB9xI3e96TtO8m1FWSfOi82yiYE9/BIVKE5Wg==
X-Received: by 2002:a05:6214:400e:b0:921:d284:4340 with SMTP id
 6a1803df08f44-92471bbf10dmr168967026d6.3.1797845602871; Mon, 21 Dec 2026
 01:33:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-sc2-clk-v1-0-89127d2e7feb@gmail.com> <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
In-Reply-To: <1jqzfc2exd.fsf@starbuckisacylon.baylibre.com>
From: Mayank Raut <msingh2127@gmail.com>
Date: Mon, 21 Dec 2026 15:03:11 +0530
X-Gm-Features: Aa3M54pQEfijeNaUlKu3dLP4VCwb_CktQPRfnufTFpvTrMftnKgQbWO7ODa2lKY
Message-ID: <CAEsGsFkTZiFM98McBHi2SJqmS_NOCCq=sDq-KZhAUSBYdEJi4A@mail.gmail.com>
Subject: Re: [PATCH 0/2] clk: meson: Add Amlogic SC2 support
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jian Hu <jian.hu@amlogic.com>, 
	Kevin Hilman <khilman@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Yu Tu <yu.tu@amlogic.com>, 
	linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jerome,

> Being that close I suspect the ip are actually the same ip, just not
> documented or implemented in the AML SDK. If it is not necessary, I'd
> prefer to not add another match for this.

Thanks for pointing this out. I overstated the hardware difference
in v1. Amlogic's 5.4 SC2 clock header [1] omits CLKCTRL_DEMOD_CLK_CTRL,
which the S4 header [2] defines at 0x200. That doesn't establish that
the register is absent in silicon.

My concern was that the S4 demodulator core and external ADC clocks
both access that offset. I tested SC2 with those clocks omitted, so
the boot test doesn't tell us whether the full S4 table is safe to use.

The PLL already uses the S4 data, so I can drop the extra driver match
and use an S4 fallback there. For the peripheral controller I'll wait
for Jian's input before posting a revision.

[1] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/38269=
44a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/sc2.h
[2] https://nest-open-source.googlesource.com/manifest_repos/kernel/+/38269=
44a9160b6e9b8cc883d9696bc516f4cf019/drivers/clk/meson/s4.h#91

Thanks,
Mayank

On Sun, Dec 20, 2026 at 8:10=E2=80=AFPM Jerome Brunet <jbrunet@baylibre.com=
> wrote:
>
> On Sat 19 Dec 2026 at 11:02, Mayank Raut via B4 Relay <devnull+msingh2127=
.gmail.com@kernel.org> wrote:
>
> > The Amlogic SC2 (S905X4) shares the S4 clock register layout, but the
> > Amlogic 5.4 vendor register map for SC2 lacks CLKCTRL_DEMOD_CLK_CTRL
> > (0x200). Both the demodulator core and the external ADC clock use
> > this register on S4.
> >
> > Reuse the S4 PLL provider and clock IDs. A separate SC2 peripheral
> > clock table omits both clock paths and the demodulator bus gate while
> > preserving the IDs of the remaining clocks.
> >
> > These two patches apply independently of the other SC2 series.
> >
> > Testing: Booted next-20261217 with the combined SC2 and thermal patches
> > on a Jio JMSC200A (S905X4) into Debian 13.
> > eMMC ran at 50 MHz and SDIO enumerated in SDR104 mode. The clock
> > list contained neither demodulator nor ADC external clocks.
> >
> > Tool use: Claude (Anthropic) and GPT (OpenAI) assisted with porting,
> > builds, hardware tests and drafting these notes.
>
> Being that close I suspect the ip are actually the same ip, just not
> documented or implemented in the AML SDK. If it is not necessary, I'd
> prefer to not add another match for this.
>
> Jian, could you comment on this please ?
>
> >
> > ---
> > Mayank Raut (2):
> >       dt-bindings: clock: amlogic: Add SC2 PLL and peripherals clock co=
ntrollers
> >       clk: meson: s4: Add SC2 support
> >
> >  .../clock/amlogic,s4-peripherals-clkc.yaml         |   4 +-
> >  .../bindings/clock/amlogic,s4-pll-clkc.yaml        |   4 +-
> >  drivers/clk/meson/s4-peripherals.c                 | 243 +++++++++++++=
++++++++
> >  drivers/clk/meson/s4-pll.c                         |   4 +
> >  4 files changed, 253 insertions(+), 2 deletions(-)
> > ---
> > base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
> > change-id: 20261219-sc2-clk-c3c16df667f7
> >
> > Best regards,
> > --
> > Mayank Raut <msingh2127@gmail.com>
> >
> >
> >
> > _______________________________________________
> > linux-amlogic mailing list
> > linux-amlogic@lists.infradead.org
> > http://lists.infradead.org/mailman/listinfo/linux-amlogic
>
> --
> Jerome
