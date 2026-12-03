Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796283054;
	b=uDUyY/mM4tQ04XqqFwIiCzd1Ezj9r4RG4tfXOpdu/1Hq86YHWKfhfnnaid2N5fIV4Yj8
	 kSUyuDS4RaFkR/Gg3SK9jSF+sNNfJrrTNSsT8lmh1aYEodtpW/AYzUJs81a74yQLMz5cc
	 7xhXjAlEarVoqB1M+FQu6WmlFgpqFqc2AVdFxG+NZ8R84xR/YgOe11JgJhI5pgLFAUbMp
	 A9D4UZRmBZSRJc//5+EYkxPEtRES8Mw0/XxRhL/AKyL/l16AmzVwmtn5f5qmBopoHdyPH
	 czvZEmpL7vPXFhOiLCzBcE4EF2XdGGMyKx+9/3Yi/4NWdlYJFZn3fDuGDYhkHvecAeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283054;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
	b=kialUmyn2JsnwokxXjYp3SfqfQK0OqqqUTHff8Ia1Zhp1hjyXi5tLTHBfG+wfkoBGBjD
	 lPmYISziEiKoOQFZd7LOIv8bsWQ3uTqVOzrg+XJeKewY81s3KE7nobijFrgr2NxqwUJng
	 a5QPR8OzwoDlRA/SEcQp8Bl8Nxlg7eGTsWxVd2V59hxNYyFWl1UARlaRG2sBanKCHgvOM
	 ZD+j7YlxpCHToARAaqAz2WnSaxIsRH+LB+IsJI3DoH/eRe24oFxJzmjjnXF/f//gtStRL
	 2e/2YobMwlBhkE0yIw4iEvKZ5txH+qXXYAIKNRWsSeUIViNb1pSmLh6B67LTjB00YVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDZ2GqSD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FC360A2606
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 07:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57FC360A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDZ2GqSD
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso2102476466b.3
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 23:30:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796283053; cv=none;
        d=google.com; s=arc-20260327;
        b=iffjFaFi47PX5oG07efVR5iXa47tLBigVwofA33+a+uDo0/hQfIjkXKEaLN88YdaKY
         ymWGXu6P9PP+WkWBxPxvIVVrLTM+VPZ9W8YRMP/meb4/AkOuPYCqV7P7xQWEvbwokgHP
         URX1bDJaaclGGddIXdRYz7eTlayqUv97wwDn/6xjYLECvVSQIjO5WwRdGWVg6Msn9Fed
         h6LaRRhhoI9YDzpWdsG1PQpflYX6KjNo5LTtFHJZuS5zoanEEbHgC/1GbmRk0/PN52j6
         OTnO0J8V4l30L2JEJ3Av2iHcbXCxapQZWeuK++5BkRDVBAnxSObDIJtHIq1v633IaxLm
         Xm4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        fh=YSZiD3D6FE/zwtEWRim6mdo1kc/sQ8KuxspXvaAhsyg=;
        b=ju9GBuXBOLF7r1baxr1Lm93aJklL5ZCxzlCt21FgWB9H4+OB2TEr3qyvNinjZvpOl3
         w0ZxZjQ5trZvJ6t1o7NS9gUIyxFIpoWZq7rbbipu1y1drOKVh3IcZ5C9Y4wdAeFr88L+
         /g/2Hm2sCHLhreuvt2Yyf2KVE+4J0CPn/vZqti4ZvY7TcDXgoSzh11e5DoV6WbsTyTWU
         ScN9O1AZAT2pc0O9GRYQqVxcYg4XXYd1c0qTGShJjmvixum02wv7syZjYUm23ecxreOd
         8WrmKYH2HYx60XgUZJBXvE3OsuiLAdJNEkEXhOplYTxRnGrEENrlPQI3/mltV6LY01L0
         C4CA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283053; x=1796887853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        b=hDZ2GqSDxfwJW5QRM5Tb2vcF0B01gTQMGLefmqa8LW5pC3c4sNmANJ5zWnFz/EMngu
         5ZaILuvLLXi6on1m3F+Rj2r2GBG6F8mpoaGynLv0PxuWtejdGOC5X1Ucf0SDE5y/J7xu
         Xfi0hWyGNBjj/uBXq1ZOKB40w3pmOMvlwhVHqjCULyEO1LKcejDv1i1+n+TbiAaeMrm8
         ybg6l8twQ79nl7d5jHyhG7anDRNMBGPiQgUvBt/fVzSZ2CftIoQgJoFHb7GtSb5+Fxf6
         MLIRTtOUC//YoixIfWV0M/ivNHA/Xf+var31e29qZRNe4q8fUv23m6SkMMFZPbaS6EXL
         uDAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283053; x=1796887853;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hvCNoRUcQ+AAWV+dpgvxdCgONbfximnH9JA27/04xFo=;
        b=AZgLO3uNTPqOWeSQzLD56bThClUKTbPe9NzlQcMMsXcJQjaQ0GfBzl+0BffvQ5f30E
         H/BBJ6Q84gDY403CiCY0eWUuysyMt72L7Zl0b2Gv/GM7lWExttgyuLX5o+BhUiLuLtA/
         kaOuNMcl1lVunFKxp86oSuA4psSTmSIEr6nVweUHXC16I6rWKZhlYA28xAblUTRi8M6d
         JSdInW8LMbSPv0F9Xv/gmi7GqgD9q4i3BoPBPfg6LSDWiX+PxMFpxWobmVaOmmGN2aKm
         5RtWuSIr9qCUcS4c8XZpX95RWo25U8J6xIfuWtym4UdN2ezf6GCWrf8ZcSe636mS6QNj
         oxwQ==
X-Forwarded-Encrypted: i=1; AL+hErGp/in9cLVe1IBVKyCUwmZl3EULdRsrNhnXRqXwDxyb56HfxfvgreYyW9ISfxx7PXMlHTDWHZFwiWG8gZI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Oa0AXYqnrL841hQVXp72VDcKvBYsvYTHnCdzam24vXiU7E9lq
	hdjy0rP7/XpJq+PWuBxWIQtMIn6OfV5OZ9AHRZf9HBxFM+mfxhJFBaavkaU/Nvl8m0wN6gXOvBN
	zpWdziMPoQND/xbpigm8238RceLf8r+o=
X-Gm-Gg: AZFdTZfDeE6zqBkeigmWv5Wkt972NIDxnEpUIgDfsQ4ZHX4K9g7hHT66lE1kTLge8s3
	aX2aOOzlT7nuvggzgkpaf9vf2XpMcM4Jgpfs2JzUV0aqOp2mP5cAwyWLXgTStCnNErM0DR9M7co
	3cK0VhYOMjtBBS+0Tj9FCrkWy9scr26KEQatCY5rrRlmhWTLrOz7Nxt/j73yupRPIX+jQY9cPkz
	dthlMaZGp2B7ri1CDFr4A1KbwRhLhXCgUYNXZmehFp5m+9BZcJQK6INqI8pL4CZMK4N267x712o
	i0e2vskA+lcOdCOWSLwakznszb+YW2/sx05CO3KOppdPyxx4/sFnV3kQRRy6/M6hmoUR0vUycoy
	VfYp5QAfATJ4dU0C8mHQAyKXEFDd9Ht90olKHfw==
X-Received: by 2002:a17:907:1b0c:b0:c51:e6ed:9e0c with SMTP id
 a640c23a62f3a-c51e6ed9f6emr1435486666b.12.1796283052603; Wed, 02 Dec 2026
 23:30:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
 <20261202144329.3167956-3-a.shimko.dev@gmail.com> <6bead654-3177-4326-909b-c7b52fa4a4ee@lunn.ch>
In-Reply-To: <6bead654-3177-4326-909b-c7b52fa4a4ee@lunn.ch>
From: Artem Shimko <a.shimko.dev@gmail.com>
Date: Thu, 3 Dec 2026 10:30:40 +0300
X-Gm-Features: Aa3M54orhhWg4qLKwoH2VQPwEAYExSF3hC4NvRp8vtZn8eDonszx2DlDJT34Do4
Message-ID: <CAOPX744wYc7JLrjcePWWpAyU_Uzbd37hsxBfjwAmUYRwu1nWow@mail.gmail.com>
Subject: Re: [PATCH net-next v8 2/3] dt-bindings: net: dptel,dap8211r: add LED nodes
To: Andrew Lunn <andrew@lunn.ch>
Cc: hkallweit1@gmail.com, linux@armlinux.org.uk, davem@davemloft.net, 
	edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, maxime.chevallier@bootlin.com, 
	pavel@ucw.cz, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, netdev@vger.kernel.org, andrew+netdev@lunn.ch
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andrew,

On Thu, Dec 3, 2026 at 2:45=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Wed, Dec 02, 2026 at 05:43:25PM +0300, Artem Shimko wrote:
> > Document the optional "leds" node supported by the DAP8211R PHY.
> >
> > The PHY exposes three configurable LED outputs, each of which can be
> > assigned a color, a function and a default trigger.
>
> It this needed?
>
> >    - $ref: ethernet-phy.yaml#
>
> contains:
>
>   leds:
>     type: object
>
>     properties:
>       '#address-cells':
>         const: 1
>
>       '#size-cells':
>         const: 0
>
>     patternProperties:
>       '^led@[a-f0-9]+$':
>         $ref: /schemas/leds/common.yaml#
>
>         properties:
>           reg:
>             maxItems: 1
>             description:
>               This defines the LED index in the PHY or the MAC. It's real=
ly
>               driver dependent and required for ports that define multipl=
e
>               LED for the same port.
>
>         required:
>           - reg
>
>         unevaluatedProperties: false
>
>     additionalProperties: false
>
> It seems like you are just duplicating this.

I was initially doubtful about the necessity of this commit,
since neither maxlinear,gpy2xx nor other PHYs (realtek,rtl82xx,
motorcomm,yt8xxx and etc) have LED descriptions in the yaml bindings.

Yes, let's drop the dt-bindings patch, as ethernet-phy.yaml already covers =
it,
and the number of LEDs is verified within the driver itself.

Thank you for your review =3D)
--
Best regards,
artem
