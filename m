Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276736;
	b=BQ0Lkj/Fn5KuBq0q6DPm6O8qHHvta7I3hZID/Ly4a8dupzXAkhqU9WJO4S1lfGzXC2j2
	 Pf18ps35w/FM+OEsncMcCGCLwUK/XeWcF+Xuo+rgeiOUiKJ7hnghQQ74TEhlOHXcPnsmK
	 ydn8V78szycP/6AUuXMRDFfpP8dtNxLEP0ayDzjR5tzj/5pL2P98cASXfscyYme12ykEj
	 KqW2pJTRyDdYoAwHvir+U9Z8VwPnaBS8+1jAt4kPotb0yfUmvbBGYBw/AfGei99KYoPeS
	 1Ir98LYXuTG+fu3vwPjo+4q0QUniPS3FSqZyAagD7FX+Lo2qPOnCw/AZURiCNWg9qRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=;
	b=qbQZ5Ij5bBVKlCmykU9sqmmqQXCDJgK9bZ3lXmzwQJGTLU1es442mFXLS6WRo4ATnEAL
	 A+VXeQ9a26G9iW9OcNnAkr+AfXwe7/ineUg6zYQ88bU6F1aQDu7GcgeNsdejMJrTiP6Fo
	 ssYh+O7a3emn4y5JKFlDBDmbyUhTc4IcPAwE/xVLAMSRrkc/W/U9mWcSZ8GUpc+NkIplc
	 7TX9dAWr9USutuRXXSFBaXxqfhTpkHiKjFoYYurL0Xp2IeED0tX9g30u15miQ9/tHMtFm
	 7xa7o3gw9Uqfu7B+uGzfaDQTF/9ruHLoPxnS9Yimjz7Zn5RdsgfZozg5B8vZwAZaD3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=a9PzIfKM;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AB6606A33B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 19:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4AB6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=a9PzIfKM
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso690627a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797276733; x=1797881533; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=;
        b=a9PzIfKMMAhGG7ZwPeOQqVCHbCGbf5U6c/uFbuLSykdMTxLjrko1FICm2QaP/06csK
         P6s5PK31SY239q2wPyHyGBSJLbjtx4jU027zcWd0KjmGyaXgnnT7A87U5m2pvDxpqVSM
         UXxdNJPYOIXqhXzG0DyHr4vHgcReGbHzL5U9g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276733; x=1797881533;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EN6DFDNaulnqpoS/N80JgWKfa0tXsOPwtBLQ3o+PTkY=;
        b=0YfQSkYIjO0yP7gP2or17MQu5pgMtu/iSIgZxCclCVrNRw3UNDXbQcllb5sCcYK1nm
         mXwUYy2E69uCeFPrlujsiSkE81w2tPxrbaS+YxYlvFvStoCYN52pI/qT6qWCaz4ZPKch
         2RUfgBsZuWPVHEPHeQp1sI6PyV1xBcvIk8zESbSaeuh17wDJnsM18s8GHUQdPXG5xRCP
         rG+kl6YzIzd745ThWdLRhNx9gxyXcPflWyX09O5P36ZTwGHRG3pbRboD25DvZQZzy1j8
         EFYj231pVsFHxVEw12U9J0k4Vh4OdEwfgkGcAcqWyr8nj4i4etFIp44JVrlvDhlsWED2
         Pscg==
X-Forwarded-Encrypted: i=1; AL+hErFRPLgWKDm2rO6wIfNFVXawWAQitQpfFbXL9FbFBYaNDHaIg88l9y1cR4BMjmnln3Yyr0dB8ghmGQVFR+w=@vger.kernel.org
X-Gm-Message-State: AB4q+uElrPsStcgZCZj5l8MVKTMDxLlcsCTHuz1C6TMLhFtKQERHIQjR
	FIMyJkvV54TGURa8YUJYQOz6VdXhA1VPO789r6rz+7OymmtUmJ1AczA6I5QqkKxe19ID4xD7dfI
	WIVwf4PKv
X-Gm-Gg: AZFdTZcFvjRbPVCBHmzYgvGfK8AR+6DK7ZlgtJMxHvrD9XirBKQx4GG3BzSLvmjUGJ4
	+Y8rGRzGL5kwV6aICmx0ohevySuqL8FNDTIP0kpNH45/pUm8S1nMluwAddkWKnQ8WhE4R1Z7ElX
	xukIzP6QQHzWyrwSpOZ0E07ZpX7p7kQ+9idFX0HX/zTydFQT4KMLDsNZO53YCLBPOB+jEkMxqai
	jvnForvdpNmDMyQ40pua4wDnENTGtgRjNFJV/A4TaCnJ8WfiwvM4pdcgL1g6Qwu1RLPJUu6Flwh
	YjBm6qf8hrqJf1EnLVOVGRCdaKvQ6Sh3VnxKELvW4cq/fJaHN/ZKutWwUIGS03KPp1kPX1ptvqt
	AvKn3IKvwUBS4U3pnF5OASwUTkVKtP8cYPmxveAjqEytSzNWXRyRMyIClDq/4ZA4h1Gp3Bx1tVI
	Bor96la+285JvTBdZH3C+d3nAv9+McvdDTDaU32RIDwZXDvZ4tS3EjHD9inPxjzx2+swwAY/O6z
	IJVUM9XMHrryFljV4ADo6YbsN7jhnuE8bW0xIiKnaw742rULkhXR4vlLFiV98JHk67jgXGz068G
	uk6tslJgAi8hJhNKwEtZnD5qCpZyMV8W1jjaW4n+NYaQ94CJ2d73X1E6lmwFWO7N4cADVhb9qID
	BP1THnRBeLe143w==
X-Received: by 2002:a17:906:100f:20b0:c55:88ad:b4 with SMTP id a640c23a62f3a-c564b297b60mr2803366b.1.1797276733110;
        Mon, 14 Dec 2026 11:32:13 -0800 (PST)
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com. [209.85.218.41])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681413sm218171666b.12.2026.12.14.11.32.12
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:32:12 -0800 (PST)
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5578d07096so60418066b.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:32:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGiYbWtjS1V9t27fMUCfkuIlEHC1An1vi8AdIujOVUzt83bWlcDLVZM8JGLsTRHuyMXI2CBgvtxv2ikDVs=@vger.kernel.org
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id
 5b1f17b1804b1-4bd8b919cc2mr716935e9.9.1797276251317; Mon, 14 Dec 2026
 11:24:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211025619.3129204-1-dianders@chromium.org>
 <20261210185604.v4.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid> <67456838-60e7-4789-877c-fde9e922c621@linaro.org>
In-Reply-To: <67456838-60e7-4789-877c-fde9e922c621@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 14 Dec 2026 11:23:59 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Ur6PKVR64cS1MwcM5x1ZPnLy4fxTs=goWUofRFd-_skQ@mail.gmail.com>
X-Gm-Features: Aa3M54rquXuGpA6UFrsaTLHonhCN7B7eBK7NYcqAGRx1UTqH3IjpFHIH7dhpNbk
Message-ID: <CAD=FV=Ur6PKVR64cS1MwcM5x1ZPnLy4fxTs=goWUofRFd-_skQ@mail.gmail.com>
Subject: Re: [PATCH v4 3/4] dt-bindings: mailbox: Add Google Laguna MailBox Array
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Joonwon Kang <joonwonkang@google.com>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Subhash Jadavani <sjadavani@google.com>, Lucas Wei <lucaswei@google.com>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Brian Norris <briannorris@chromium.org>, Peter Griffin <peter.griffin@linaro.org>, 
	Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tudor,

On Fri, Dec 11, 2026 at 3:44 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> > +  Conventions will be supported with a small number of properties specified
> > +  for each mailbox.
>
> Nit: a short mapping from the conventions to the properties would help
> DT writers, e.g.:
>   1 (RX):            google,rx-payload-words = <N>
>   2 (TX):            no property
>   3 (half-duplex):   google,rx-payload-words = <N>
>   4 (queued RX):     google,rx-queue-payload-words = <N>
>   5 (queued TX):     google,tx-queue-payload-words = <N>

Sounds good, I added the mapping table to the description in v5 (with a
brief note on #1 that omitting the property gives doorbell-only RX).


> > +    properties:
> > +      reg:
> > +        items:
> > +          - items:
> > +              - multipleOf: 0x1000
> > +                description:
> > +                  0x1000-byte aligned offset of this mailbox's client register
> > +                  window within the region mapped by `ranges`, matching the
> > +                  mailbox's index in the array.
> > +              - description:
> > +                  Size of this mailbox's client register window.
>
> Nit: since the windows are 0x1000 apart, "maximum: 0x1000" here would
> catch an oversized window in the schema rather than at probe time.

Added `maximum: 0x1000` in v5 and verified with `dt-validate` that an
oversized window is rejected by the schema.


> Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

Thanks for the review and tag!

-Doug
