Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798270267;
	b=5qXZT0CwBn7K03cn1ZPWY4L7qRv34S+3by11+v4beSXcYeshG+XzW8mIjdA5d+FTToEa
	 O7lQsx9WYzaQaPvN8ujjobviOtMYJ/qWNJkeYn+Akyy5VXsJRzAehPJdc6lcJSHcHhnNZ
	 MG2lYpFdbEt4Ka0Dw4nLTdIUCexalTu0s7B+j1QSUHJpxKAIMKtHADWJmBFTAnR75tWRW
	 PEYtDq+kFLxny27yPJFBIPm8s3SxwA1YCoKHLSVE+vT5epskNDoTzsc2n7nH7q1NZytvP
	 Zjn9oN00qFwd27etZKkMm7YIsokyYE9oIavGkcZLg9OAuy+7Hhbk2ORrZ6bJHW2tLFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798270267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=ALmuWtKhlDLoG7qMTkhJfE8GeMbaySIbpPYH1i/ydfQ=;
	b=PTLTDeysp3YYe1fIsF42S8Kw1Cb3n+IgyGmcPYXPA7HkX4KXNEMRWwXQsIAIx7mSC5JT
	 oVINOQY9vdfykQEabL0nRmPDKqMl0jY6zIPMQTp9Lis0DDYS+Skz9CRMkixEggFmo15eH
	 cLFHUkHZJvRrtbyA9sLFbR2FZP5C4nNYZ0Q0Mf5DRBB8OdRNl19t77nn/xYMbhlIoV0bD
	 P8fBsTAjE9/sMpxXFBC0Iwh4iZOqjoZ0GXKX51zKO+l9LAmrkfsnWxH2HrTfPwbqxB11X
	 MFf8jEctKcEZABo7yLVTt1PjymKc+yM5fJxfu8s9Ir2I8ejv0PRTwBO0xJWNau5+vhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eYaSrY6F;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEFF5606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEFF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=eYaSrY6F
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so1510654f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:31:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798270265; x=1798875065; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ALmuWtKhlDLoG7qMTkhJfE8GeMbaySIbpPYH1i/ydfQ=;
        b=eYaSrY6FhCIAGOToO7qEDFkFcGu3jqnGlhMzhO86y3jyIpc6KN4v7ZyAl0ua8qJagw
         dCnB9gnT432X7GvHIHl/xu4sqmahvX8iRN7uex8upHk4u7xkMGqVGioeWYLTPyh9Nv3m
         PFvdcyxSXdFQ39PvrlSmZG+GSKtVmszKezAxhpSHd+Xu/b0+RoNMofnKFOnFTZxTHDer
         weejSZdAevYh2VW2qSlZXrBlnMFru402UMRkPMFiULm+OdAuJst7XT8iYzIjYqhWbuZZ
         fcnLxFdjLcsGv1EFDBoM3gHcxYv6nGKDGBc6yyPBy+5SiC/Fb+rNyPpdonSFz/eDLWyw
         Y3Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798270265; x=1798875065;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ALmuWtKhlDLoG7qMTkhJfE8GeMbaySIbpPYH1i/ydfQ=;
        b=T5524aPHXHRxku0FTqAn70Qumd/ojt7Zpv8bHPueyYc4aZzFSHkHjyFPva9DBoyo2V
         pdAJ3I/uosGufcBjYXUIoIVOxJzVbWClqvm2l/QzuH8FpH7SMsV2T8X9pCKbnd+/CV3X
         A2Cux2INWfBzHMWYkMmLf7onzQsDqparB2W5EcVed4/8c4GGINmcJHAClDkExdKI6VtU
         8KFJW4mXInLAM84MENTMX0HQuwM0+Fm+u2iuxv6MAvNpTJg+inh0Tdh1TthUqRdFrhWx
         qOIZuxQsNcvIdpp4SjgqND+GqCL5YjTMeyzoPkAwd1xP9dmD/+IFCYWbAD0l7nzrvD9S
         b08g==
X-Forwarded-Encrypted: i=1; AL+hErEDQvPcivbUbW5B5OdlqQjPwnotTS/eE0WSIUH9MaIsBxPewWCxO4e5o1R7z5YIwF8GRHpJz2JBU8w5CG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFldWgsfu9fvDYkv9WDUW8oQbA5hzvGhkIOqVPc9CARwkmVq756
	/n/B5sVVY8DxocUff16TWxmH2nKoFjo73LHtL+hrHaukguP3urJmswO58ZpQu+rQwawPjOe+G3l
	enHXQ
X-Gm-Gg: AZFdTZcXvJItcxz2b2GIzbiR/+6jpGH7b1blR0rPP0nasCCohM8Wb4ULXO6lszi2kNT
	cqMUYhUGiZWfG9mQhkhsPwhWIdAl4vlHOpq4nP6oh9MbNZBcdMTL5rLyEIOD0XDdfIBum0ADLre
	4YvsSiTCXZZWXnAlo45lJwcyUyund2tkjNCDYgfPt19JVf25onuZyypEem1o0f28UbSkWBdioT3
	fW++RjZoxWwBfuDtXt+zilBZ42XxM/f7aRDNBu/LDLA/e6IAhG+RnPyqP99uD0mMd3p1p2oOwhX
	FkPxQiYoq1XTPUdFgdbYXtXUI71txpWTPuNXjxjMixBWSZdxGo04am1nvJ+cJTYZnhGerLomOgE
	VjcOnImj52TzUhDI39hoiNT8/c6BjLBhSmQoV/P6JuHd4/az8mZqTr6kVTRpb1sa0N/kSpVOZ6k
	VAko5ITwICbp7/XvcgDXHIJ8fH6i7N2kYVayp+8GGgJHabmlH0bK9S9mgjKkgKgNHH57k/xuUxP
	dhcxFhX+aUKYukfU7xoclCCTXRGEiQfSF+gL5ou16mN/L3Iniy0E+6X5YG6B1j5ZmlVO8+BSFqr
	4gtxdfiWyPdnhJDkWbXVkYl6cq7fq6CZhdyuOAzBxymj/JnjEYlcEJo=
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr217667635e9.29.1798270265126;
        Fri, 25 Dec 2026 23:31:05 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm364144285e9.0.2026.12.25.23.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 23:31:04 -0800 (PST)
Message-ID: <f461c1ad1c3dbcf877a483f499528de147ee838d.camel@linaro.org>
Subject: Re: [PATCH v2 1/6] power: supply: max17042_battery: Treat a missing
 platform IRQ as no IRQ
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Sat, 26 Dec 2026 07:31:54 +0000
In-Reply-To: <20261224-b4-max17042-v2-1-56e1d576995b@enser.io>
References: <20261224-b4-max17042-v2-0-56e1d576995b@enser.io>
	 <20261224-b4-max17042-v2-1-56e1d576995b@enser.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-24 at 03:28 +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> The platform driver serves gauges that a multi-function device registers
> as a cell, such as the MAX77705's. Such a cell may have no interrupt,
> and max17042_probe() supports that: irq 0 means "no ALRT interrupt".
> But max17042_platform_probe() uses platform_get_irq(), which logs an
> error and returns -ENXIO when there is no interrupt, and
> max17042_probe() then passes that negative number to
> devm_request_threaded_irq():
>=20
> =C2=A0 max17042 max77705-battery.0.auto: error -ENXIO: IRQ index 0 not fo=
und
> =C2=A0 max17042 max77705-battery.0.auto: Failed to get IRQ
>=20
> This happens on a Samsung Galaxy Tab S7+, whose MAX77705 gauge is
> registered by simple-mfd-i2c without an interrupt. The gauge then works
> without alerts, as it should, after two misleading errors.
>=20
> Use platform_get_irq_optional() and treat -ENXIO, which it returns
> when there is no interrupt, as no interrupt. Any other error is a real
> failure and fails the probe.
>=20
> Fixes: 0cd4f1f77ad4 ("power: supply: max17042: add platform driver varian=
t")
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
> =C2=A0drivers/power/supply/max17042_battery.c | 6 +++++-
> =C2=A01 file changed, 5 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
