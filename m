Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547085;
	b=S+MvDuCbu1oYQEWd1D0qKy1+/p7SxGzMDeuTnr0J7P9+oB8uAw9mY/jZQJgQ04Sg6XC0
	 xGS9n0F86kbw13OZsN2TtIoVnLZ9YbxI1t6W8R9L1yuR+59oJ68Ok7LpV1IfV3Gw+HJJy
	 nx4Pe5G9Oml/8jdB9FgoGZq/WnRdgLI1eYAGWYOi67vwCsVw2q1rAkToby3OV9DMDe9jn
	 JVIIBQRTy8I5s7btLJmDKxsyalki6+G7h0Wy9GQAVXIPA4R8R/KgbaaAqVUb5AzKQ4sKv
	 Qy1tcbEFI/h11bsW/W+C+pN+REDO6XgHt7Fo2Hb0eo00A55F2PkYmBwqZIJpEwJDBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547085;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
	b=vS+Y2HHxM0Y4jWwImOCtWUk8jOEeQo2IjKhS3B7lVF8J1rHCBF3iMa8e4YkGdubMvy0w
	 yzu8DZXwI6EyRMU7SGA0ssLOdvRC48GpjMEBu72U0I8XN11CMtAtXhbU9FeKD3UwvRoCl
	 hD9eUuFcMVSgGad0DewNcgJurkbOV7hzewqerWPerJvrYVWUz8MvLCz8vPG08kBc++Buo
	 Fgb1WAxtJh5e7pFG1dbc23V0NGy4bhS3Fk1Y3wym3yVaBERGZcChMRJEyNUJPBZcu8/W7
	 T/OCzuJRb6iL5ZOufPfrDkfLSI39Ez35Q2RuMP2Tyq9JqoRAJzskcFXyQad4X1LN9Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="j0o/UeaV";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1753C606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1753C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=j0o/UeaV
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so224345566b.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797547083; x=1798151883; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
        b=j0o/UeaVgWp3KQ6sMs1dQY0M1+WNuk/d+GavfU3anCCIPBQxRmfZWhbZn07gs8BPW8
         72LJmrNGstrJfJAfu+tlusRJ0JV3xFYnfxxWZB7lQQFff3HIYmua+2FyklVsZKQZ6SsJ
         viRrbJi/PTechYIChGHRX6ep5k18yf6mm7VqA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797547083; x=1798151883;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FikX3Oeq1JmS95eltl1x6d57o73VkUCs1OGOVisUank=;
        b=v5owmoflkylf7T9O6+5Pz6F5HXqqOsPwK1C5aTjQgovmS3oj9IB0b04N/LDuHyTcH2
         anD0N2KlO7vcdsqhQATtqNdstwgWSmNGOYIN4vfsxP9bMj3fcOveIbkTrI6xKRWGdtK3
         5F43pDDSe8WXT2bgvGJtgsB5zl1v0wUbMY1S4qjemnQgtd5rCny6+KBrL51S6xMysw6m
         CqwDhMxO2TJZUC1bfYLOACQLhqjWYJAT/JD2Nzv/xbo/ll9zij/AqZ55nP4pM3Me7dAv
         9LvtNccpHgN9L7Jrt8tskGfwi/qwSDAeRx3UNSFd32Pug+dcu3sW0YiukebrcfN65dsT
         rKxA==
X-Forwarded-Encrypted: i=1; AL+hErGJwwLpqTVRsWCIDh+MggVzr59i4VG3xYmBL1FXE8mB6lVaUOWEabF8G7T3kLIHtOMoA/vG36J+8PgdBIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3V4S1DD8CJj5+KPlbQYiB10y4ozaIRnB0qPHmfav9XrPjWIVo
	19+QY27G2YwE+L9fmC5EdnOj1Yph7kPJ+B4fsxExTdPVUrTqm6SGaz9qvgaIJ3epMlopzdo8UiR
	cMJiDQA==
X-Gm-Gg: AZFdTZfpdvApfE07LSbfHWRlxzLCT8YQL79AGPGwsYBdrPp4ZjRkxQ+lTesEMkhRHKg
	K/AblzpHTK10ktQ1n9UgtIGTyuiR5nU8Viht1Jl2ST8mtP6ruaRLIYoby91/rinuyV/9NBanzRe
	0tY/mSCCxHpDSjF1JyhWBrJcDOqfn5VQikv5pzOf8thLv4887QoJYIcOQ26Fibhsk480WwcBzUk
	cA78sZO3WU+Cd/L4G5k0zLBGba2OEiiJgQ0JL/piJ9K0HbF0THk0L2wy8pavnovZBDq1Z/w50W4
	EJomMUyWl0eOm2tz/6oVhVBZ0Ps9+NTdPOvmIqnLrY/OzhUKLkA9rwmFqdHY8ULX3rcd+3bcC/3
	ksc6PhFfgAnycbt8/FqZqxCRPP6PfAGCErWdNXygVY3zX2D/J7tiuiDa9jjHbvTtmnEyPX+YZvj
	8g6LjJP7IJoMsNEdXYxbt7cAaZp/w1X7V+AgJyXXIuj/JWmSzxLobQ2EnXyXw1pS1RxwoI4KWZp
	Zcf2NdIR6Op9EsCvd2+3U+Qoa4njtJSMyV5aR1W0qjx+6fe2KnDvXVwzIakVUQttbQ4Ok7Dzx72
	aEvqzg/LXDgWPsUbCjp7moUJNigGJzkkbM6ZycTNFHbmh/hYuNrz2sN1kil6nKlL8Odlb0/mHum
	fih7l62fqdRsvZSMtwi6jHdygjrGXdmzfpFA=
X-Received: by 2002:a17:907:9492:b0:c51:e671:1263 with SMTP id a640c23a62f3a-c56a359fbc9mr234837166b.14.1797547083471;
        Thu, 17 Dec 2026 14:38:03 -0800 (PST)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com. [209.85.221.46])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm213788266b.49.2026.12.17.14.38.01
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 14:38:02 -0800 (PST)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso742779f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG7V3+WeFCfBxIDPPnbYHobjhiaap2S51Yl76g9p2QjEUXC3ob965jcN6Kz0BzCJ83VKNS6QLXjVXPNiAA=@vger.kernel.org
X-Received: by 2002:a05:6000:25c3:b0:4a8:2fb7:e610 with SMTP id
 ffacd0b85a97d-4ec1a8836c8mr5980530f8f.2.1797547080586; Thu, 17 Dec 2026
 14:38:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com>
 <20261216094143.440240-2-vamshigajjela@google.com> <179749153113.21796.693056214841981390.b4-reply@b4>
In-Reply-To: <179749153113.21796.693056214841981390.b4-reply@b4>
From: Doug Anderson <dianders@chromium.org>
Date: Thu, 17 Dec 2026 14:37:48 -0800
X-Gmail-Original-Message-ID: <CAD=FV=XznyxsoqR94bed+=egnW_30YajRz+zvOnDCc39o5zdOQ@mail.gmail.com>
X-Gm-Features: Aa3M54qvzEtlfeUO8Zq8eWEzN-WHJjOeNJ05YmfwbbJxsxsXSAio_oCwknzp9-4
Message-ID: <CAD=FV=XznyxsoqR94bed+=egnW_30YajRz+zvOnDCc39o5zdOQ@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Vamshi Gajjela <vamshigajjela@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Jim Wylder <jwylder@google.com>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, google-soc@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, Dec 16, 2026 at 11:12=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.o=
rg> wrote:
>
> On 2026-12-16 15:11 +0530, Vamshi Gajjela wrote:
> > Document the device tree bindings for the SmartDV Technologies MIPI SPM=
I
> > master controller integrated in Google Tensor SoCs starting with the G5
> > generation (codename: laguna, canonically written as "lga").
> >
> > Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
> > ---
> > Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
> > - Make "resets" optional (not required): Tensor G5 has two instances of
> >   this controller IP: one exposes a reset line to the AP, while the
> >   other has its reset managed internally by firmware. In v2 I had focus=
ed
> >   on the AP-reset-exposed instance when marking "resets" required.
> > - Add optional "interrupts" and "power-domains" properties.
>
> Please send complete bindings, not partial ones which receive review
> being later dropped.

FWIW, I think that's what he's already done here in v3. When I
reviewed v2 I noticed that the bindings _weren't_ completely
describing the hardware, which is why I requested that Vamshi add the
extra bits to v3. In response to v2 [1], I already mentioned to Vamshi
that "the DT should describe the hardware."

I assume your comment is to ensure Vamshi keeps this in mind for
future bindings, not that you noticed anything specific wrong with
this binding.

As far as I can tell, v3 looks good. Thus, I'm OK with:

Reviewed-by: Douglas Anderson <dianders@chromium.org>


[1] https://lore.kernel.org/r/CAD=3DFV=3DVLjPe1U_6LOtxZO=3DZkc0sRHH+28PgYVq=
yCGckEJ=3DnAtQ@mail.gmail.com/
