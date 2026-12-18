Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797630678;
	b=5lpEGr5GLbgid1N5jjeIqxJA39st32X+Ob1/fwLkNv54Cl84QKb6u3hIzvKRrd+hWucy
	 ExrWelqwBpPj+q/a/WJLjDjs3OiJtglu/gBTh/7jP4LKCWPTrmqnnDuwdWmTRfXfzbxT/
	 cbZQer0nY62/OTT7/e4H5eaDtzdWawMJ3BcYZ74nhFiHLxjopYE1mdj9gTAodXEz4bvCL
	 ec3DwGsNMDz0OG2HbBjNp1Or65HP+aKBVG+h6u/Jt7KezsJQ1Hz+WnnK9MrErJG144d4r
	 KSCOU+/MsAXlHxkJxQ/B/9z3krcjpBBuvJJ/TvUudL0iu/L0oqWu21u5SqAEV0EQ3Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
	b=qSRhCF+e7ZBuyF8NNbO8s/rojPVns+oxnfUtXvATNqGxyTYvd3vZRV5ezoYT36e5BJTo
	 +lNPK0TREiBvLFPleAbfhp+fi8x7Bzz+i8lTE3L6V5QY9okfhYKB+x1u///IxQ/A7pugP
	 WgfED5z8OyV/u46wxrfKFC3c1IHqfLWt7qveyRpddO/9THOxAoRZg2tC/UU0TGyC6VEvt
	 tOSMBKDX2+DmNIezQPhZhnW+jLJY5L6xVa8hae6c4BKjEJ29kvp6KgibHWW0MxUHzWIUR
	 CdjtHVjSwbkYm/pwCJVeiV/GJRHeaC8Un92WsCgtIlNPQfSDuNjIFmMEUg7vSffJSkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08301606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08301606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=nnrHzi4n
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c516a574bffso425185866b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797630675; cv=none;
        d=google.com; s=arc-20260327;
        b=booffLdPq423HsdXyeonLPATEaB1oKuqSp4C0kFAxEnCK7SO2DRLk8dx/ClFZURkHa
         blwtJ5NWnCwIPqZRV0YR7onhddBg725B2k4xdE6/ypRxXr6m5Xva5MA0vMI2Dqvo1+ed
         ZHrWx/0028FCfQXfE74q+12Oru1687qFBcrQ7Hp/FuaCKIQgHDDyj60Akkmk/c/gXe/m
         kQkMAIoZ1l+RXSVCFin6jqlsKCr/w9btZwhdszX3475GRdyhsZ4KqA8YxSIFatz3eWwk
         YtSYLK/SJwhQHTOP7PiR/Y7LmzZ+eSmQlpRFgL9Z06ar8mXkDtzDGs4z2vCWT6I/8uWB
         zbzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        fh=Ojj7xtFvdT2iXBsxuVn+9hP767bTtMJqRSvpcctyWuo=;
        b=DZGMdark1e3Ek/x4J5P6sBH7t+H8PgPURZ7ccx54uqvMoRXZy5jERgiQubY559eIYK
         MdsmY5mJVQUGR2eYf+vKs0hsVowo5HPxa4hmPl8EFNN9cDzF9CpLh3dB7LrzbeC2MSTB
         QRA+2m2Izo9z95INUymFymifoK7F5eNkDEh929ee/hOpx5owHJbflg1Ld3clKTF6ov5E
         xW6r/cua4xO3P9Ti+8CtQKmcljlXqjZ1iIWLdOpKG+MzwMVa9swj9Jm7W0bLRFJ1HiBR
         lY57Uf4M6+H41FusmlPJvpl1wBtDe5bnDUXs1zyAPGL33DjDxy/BgYSHyQHza6lDLDkM
         ZOLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797630675; x=1798235475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=nnrHzi4nHXYAAfym903CrtHUQIzofmEJpkMCCIPxGre7kzE5oEXP0c4xKot1ivmci+
         Ogu2rF9SLf8J2tyCU4o2DtKI2cYmeftYMcLdLEt3crlwYFR4lUtHFIXI3XEy+7Fw8S/x
         ON3N/Waa8el8dfl1Y6Nz1BJJdM0z3slmabSk4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797630675; x=1798235475;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=giswN13Pz8P9y0+brYidVJOk3u3aJ8WPhoK7W8X/PD8=;
        b=GpqPQEnMuDRh9D25BNXdJsbHK4C3SXjb4pzT06COdY4RmxRBYsPA6EeSBBhxs9U+N7
         6heYV/h0L/fFRJ0nGm0RVTXP2GLEzOmoZZhFSk3nsWvU4yzDUIaFWiiJK4Yo4oGZVr+5
         D0tfumYdvi+UAZ4zGFWrMN8ri3bdhzzWXCGxM3OR69JW7J8EIYxVxdND8osocgzUSDJq
         pvsTerqvjMf+9zcRekOWigEEftSP2Y6MTWGXyy1jea+xiVeZBJ1LThuE07+82ZG37XKg
         5UxboZvGQ+gW/CxUuygDpSci/nFou7SrinJlRwaXZWEfF4eKHJS/MCBRCtdGHUAfQ7Yk
         X/Gg==
X-Forwarded-Encrypted: i=1; AL+hErGDUHxclCUc1rVYj+lvr+fueoSwP+h+U77TCMPtYctBvyvycMIfW8uLX2NoAw7dRqdOjXlBANBcSOfKCH0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGB0K0zjG+GSgOfWnGADzXYo9ZvxEP/qxn5Cw6+vM3xu0yvPJYj
	R9rdJ8sk8aT3CRyRAGxfYE88Fk00dGnkHrzVsn2Y9qwl1f4+ryKqR0QJYj9aiA7R6GqkvNEVaEN
	CsNXsXAdsKOePSB74bHiTSZ7yYP8jpI4kun2KFZcJ
X-Gm-Gg: AZFdTZfiQGtoYaPZKhmXBI7EpWMhr7SKqbs/GppdBUr503iK5ze2ukUaoaJT/UApnte
	+Pnb/yl+uZdgVslRqE4vAr1ZuvnPu95hpk3JsrrwvZ03UAUTbvQ6wZOQFdh5kHOylVYHf/i1vsH
	ptK4qW4OhBkiDjLoV4yGjFObs8yP4IIT0/5soiBkOBAVaZyLjX1Upwss4SBHkKeJhNXKfgxVnXB
	jl1y8OHSxPmlEImgMcoOdDTTBuE9wop6rKYub6jpmUkP1h0pon6NUkebSW4Rs6e/78sUNCzl2N6
	zfFxtN2dQ1KpDcJpmwWWvmle4/XUjdLui/W7P9zMioQMJBzHQdpj/15bVSw2F+6DjA+2wxX/POZ
	yJIMDOXaHuDK7U83BAhrParqTABE5RyQJ8ICgCRxJvHcbunwiZi90iNKw3XzgpZ8YOhrZ8QJNbR
	KiOd8cXmmpxESbGUSW5DHyTJYHs0FdhmNfp0I60A==
X-Received: by 2002:a17:906:c106:b0:c55:a19e:e2b9 with SMTP id
 a640c23a62f3a-c56a35bce69mr456937066b.24.1797630675454; Fri, 18 Dec 2026
 13:51:15 -0800 (PST)
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 21:51:13 +0000
Received: from 415065739583 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:38:25 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
References: <20261113210918.356261-1-dianders@chromium.org> <20261113130858.RFC.v2.4.Idfb669fd6c518bc86e45d8555f159c0ec611a6f9@changeid>
From: Simon Glass <sjg@chromium.org>
Date: Fri, 18 Dec 2026 21:51:13 +0000
X-Gm-Features: Aa3M54pYs2Wo9Lb8fBpi97R8VyOcL_yGBc5ydsXWpqojevc9Sc1ZEVamfxGo-Ps
Message-ID: <CAFLszTgqXhQwCWbj9pqtPJG6nm+fa8CVPH2-p-6UhBMS_cn1TQ@mail.gmail.com>
Subject: Re: [RFC PATCH v2 4/5] arm64: dts: google: lga: Add lga.fitconfig FIT
 configuration file
To: dianders@chromium.org
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, Michal Simek <michal.simek@amd.com>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Douglas,

On 2026-11-13T21:09:09, Douglas Anderson <dianders@chromium.org> wrote:
> arm64: dts: google: lga: Add lga.fitconfig FIT configuration file
>
> Add a FIT configuration file (`lga.fitconfig`) listing the Google Tensor
> G5 (LGA) Pixel 10 family boards (`lga-blazer.dtb`, `lga-frankel.dtb`,
> and `lga-mustang.dtb`) along with board and SoC ID/revision metadata in
> each configuration's `match-1` subnode [1], allowing the LGA FIT image
> to be built with:
>
>   make \
>     FIT_CONFIG=google/lga.fitconfig \
>     FIT_COMPRESSION=none \
>     FIT_FACTOR_DTBS=1 \
>     FDTFACTOR_ARGS="--strip-local-fixups --single-base-dtb" \
>     image.fit
>
> NOTE: At the moment, Pixel 10 doesn't directly boot from a FIT
> image. However, packaging scripts will be able to take an image as
> built above and convert it into a format that the bootloader can
> handle.
>
> [...]
>
>  arch/arm64/boot/dts/google/lga.fitconfig | 22 ++++++++++++++++++++++
>  1 file changed, 22 insertions(+)

>     make \
>       FIT_CONFIG=google/lga.fitconfig \
>       FIT_COMPRESSION=none \

Patch 3 says that fdtfactor handles compressed FDT nodes, so why is
FIT_COMPRESSION=none needed here? If the Pixel packaging scripts can't
cope with compressed images (the kernel or the overlays), please can
you say so in the commit message?

> diff --git a/arch/arm64/boot/dts/google/lga.fitconfig b/arch/arm64/boot/dts/google/lga.fitconfig
> @@ -0,0 +1,22 @@
> +[lga-blazer.dtb]
> +match-1/compatible = google,board-id
> +match-1/board-id = 0x070406
> +match-1/board-rev = 0x010000
> +match-1/soc-id = 0x0005
> +match-1/soc-rev = 0x010000

The match-node text in [1] leaves each scheme for the vendor that owns
the prefix to define and document. That covers the properties and
their encoding, how the bootloader compares them (exact match, mask,
minimum revision) and how the scheme combines with the configuration's
compatible string. As far as I can tell, 'google,board-id' is not
documented anywhere in this series, so the numbers are magic. It isn't
clear how 0x070406 breaks down, or whether board-rev = 0x010000
matches only that revision or that revision and later. That matters
when someone adds a new board or a second revision of one. Please can
you document the scheme, even if only as a comment block at the top of
this file? A short document elsewhere, linked from here, would also
work and would let other packaging tools rely on it.

Regards,
Simon
