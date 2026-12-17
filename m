Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507181;
	b=hWCaqLrvkzhaBT8BF4yrBSf9vak0D9qm3Cko02wtA3NPgK9KyqW3GTtI9yP3Ojoo/aoB
	 I3HHdPyqGWnGzlldZviSceAqpCgmo5O3eHwZq/R4Z/wsFl5oHy9WzDCLocUA7QELQo7Vs
	 lCMb5zzduQkGfEHx0Rp5fRv+arsbZXWl2GlQAPyF3XE8WWGAVevLiv2VrbExz3oy5C/q5
	 wvwvkliNmUdgIMRRxtaXan+6hwPXIUFIvopKz4FnLjve/Kg0fmQxS/9+xvvKhLumQFhq3
	 O2cvVPPxDOa4uIuRGxdIiCjh+YQNnoM6RJWXuM1zet1o89ZNyGyfdMHJRFQ76OvA0LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
	b=Rs0TNEsLod2Uip//jJut0EqdTqRuGY61SVDv7/lfIZmtbrIDvfXzs5TOZS3Bg0IMpp+g
	 tsH2m6bbpzts+jMTD8Xl9nYDhVNBcwko08WghNbz1tdpoqTZ9UAzm7UUfwWY9HSJTGKzI
	 6Cd87q18VRiQOgntwzPwmwrT+hIDIxurqxVIjT3Gg2xy7evw4Gv7yZIHkr9qbhU9j5fvK
	 3csVZ6xUzEtU1jr8VvCGZF2bAiW6PG7HdzcKUFUuiVwq5YtEobsuLSkLyJkAMevOsm5op
	 sxo06mPUWA3hfEEjhyrl1McXSOzr8fpohfbqUJ7HvrMPKObaHvHR9lZZnGxp1rnLW3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hzcp5+KF;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D2A5606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D2A5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hzcp5+KF
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so434418f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797507179; x=1798111979; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=hzcp5+KF+fGmpUctljfmEslZdN0K0/7r9hCTvgm9VKuStJMvfo8QWLUtayb2b5v+Ju
         01FFFmGHcSt2UnXE6ShE+NQKs4SsZ62ue4DquBFgSmp5Eza7G3lNMOBYHQcyCrhybFgk
         SdFCPZ1tjI8a0RmoUocpYKgVtlutC2ecKEEnjSHtB8R8RGzKTeSPoLqW6a4IMBEr1ZXp
         U7iQXYLNlyCRhCqdPp0SxeV/Zt11xQK/aa1uHIBS1IqunwpGlZJSD+qfLjySHtDFg4hl
         Cq8GJBuvc0E0sD8M6Qbc1sb8RpGk7/628knl4D1JuAVDTRsh3Bx0Gfw3Sb6SpDam6ZAX
         Y0zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507179; x=1798111979;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dG7P1yyIIF9M3kxE2iIECSVdMCYE/zO49b55W/CR98E=;
        b=PWogeansZX3EzRJkPRORgqqdcXDHNPL2cvUf6eSjHuJ5meaFJttW5iWaZEIx6MlDMd
         PFswH1JDjoZSCCzgOyc76ooU2QZ3rll+ooGmBCY03fD7Lq2ggLUu4nRDblilfi2lG+Ey
         /ZWX7l2hm9NdnVKPOPlf8D9RKr4m5zaoXgUyWLQTwrIHSImbSQEAVxhdWIeIGjyPo/6D
         K5ZSZ1cpTXb54JrJFUeWDPZ/Mxci7xkq0crvxxGwDT72N7r/VAjkG71hAKe09dlYC/Mh
         S/qDmhX36/R1c2VKhcD+7moTMSrG1Pbugb4DEKDl2V1G6HxFCMTL3f6rjTOZhil8+gEV
         EYxA==
X-Forwarded-Encrypted: i=1; AL+hErEgO2XLG3CsbuD6UdcOPrVlKcwAqvnUUYqsl3rA32q5kRyuC/lVvVreeMftZCMYiGlsHjXEm23jwFA/pkA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt+k/iO/NstpkvoBe5hQLNDYmyOjCAad4RC/VMcweKv1MkXM4M
	M7img4TuAD81JdOu1ReM8PlQdQam47Nw/QYHCMscQxIKVAgxOZHCx0nVKn0Sx0g5Rw4=
X-Gm-Gg: AZFdTZfzvBOLYPEJRgvRCTLhDPL0kfOz6pjr4kGJZpqBZzRbtuD6aTol7MXVldCrBF/
	xL6he55q4wOjWPrx6b3DQULIcsMDFzSc3Sk8hNM3r6Br7Nv4PgmGxfP5VoLRl9TdtFH4MA65Qam
	NfC4N6lic5maeWdJxAbjTBgwIul14jibY85BySva6m3FiWse4eR04qKbgkx1Szo5mbqXpj7Vj78
	cTElSqdRA2524aDlua4kWvmZErlK2A3sTuLoUwgiFmjM+rwfdqkcu8neWdVFcjRRpo8Ml8e7uyb
	txKSwEM43F/qm/HX1gJr8XZL9l2HBfvkIorOdVALvb+vIkfXsHK3Mf1dCCVcomE+nSkdPcnDWaD
	IQe6ZZSi58PD3kP78jThlpMBi/LlbfEQcK9hLjWAh9CBRrfmh85Hr83dmFGOyoJZxZIJaW9Ykua
	z8hXlPNtcrDA0aJ4I9JWL196Es7w0UEbKDn4HwRThDsN81rfYQk4S2cAMFnv2oYlG65JUvah9T+
	WCSFWp2HKlE6RoDFA1pWdhwWcFGTwvCxzdzgg1LdPTbwOfXaoMOwUmO/GHhuV/I1YQrCOShOwMI
	oEAJwWWnjPqamwll0t1cXQH46vvD+5ZJWLTxIx78y+vH1yR1Gldfy2FLJBQPoICmplqyqZbK5Y0
	tDg==
X-Received: by 2002:adf:e197:0:b0:4e9:c425:3c9f with SMTP id ffacd0b85a97d-4ec20baf48cmr2722186f8f.57.1797507178866;
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm13389489f8f.4.2026.12.17.03.32.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:32:58 -0800 (PST)
Message-ID: <d977902083e66f2c33960e7ae6f8b7f7767c7992.camel@linaro.org>
Subject: Re: [PATCH 02/11] dt-bindings: iio: adc: add samsung,s2mpg10-meter
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: Conor Dooley <conor@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, David
 Lechner <dlechner@baylibre.com>, Nuno =?ISO-8859-1?Q?S=E1?=
 <nuno.sa@analog.com>, Andy Shevchenko	 <andy@kernel.org>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski	 <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Peter Griffin	 <peter.griffin@linaro.org>, Tudor
 Ambarus <tudor.ambarus@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
	linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, Vincent
 Guittot <vincent.guittot@linaro.org>
Date: Thu, 17 Dec 2026 11:33:37 +0000
In-Reply-To: <20261215-bring-brisket-683fb5f88e6b@spud>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
	 <20261215-s2mpg1x-odpm-v1-2-4e28d6b77caf@linaro.org>
	 <20261215-bring-brisket-683fb5f88e6b@spud>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9+build1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Conor,

Thanks for your review.

On Tue, 2026-12-15 at 19:11 +0000, Conor Dooley wrote:
> On Tue, Dec 15, 2026 at 03:44:12PM +0000, Andr=C3=A9 Draszik wrote:
> > The Samsung S2MPG10 and S2MPG11 PMICs contain a power meter that
> > measures current and power using a multiplexed 12-bit ADC. Its inputs
> > are the outputs of the PMIC's buck converters and LDOs, and three
> > external rails per PMIC, each sensed across a shunt resistor. The power
> > meter also measures the voltage on the VSEN_P pin of each external rail
> > and the battery voltage. Up to eight inputs can be measured at a time.
> >=20
> > Add a binding and specifier header for the power meter covering optiona=
l
> > channel labels, shunt resistors on external sense inputs, and consumer
> > references. All outputs of the PMIC's regulators can be measured
> > without further description. A channel node gives an internal rail a
> > label, or describes an external rail's label and the value of its
> > shunt resistor. Consumers refer to a measurement of an input using two
> > cells.
> >=20
>=20
> Please note in your commit message why a fallback compatible is not
> suitable, or use one.

Done in v2:

    samsung,s2mpg11-meter does not use samsung,s2mpg10-meter as a fallback
    compatible because S2MPG11 has a shifted meter register map (an extra
    control register shifts BUCKEN, MUXSEL and LPF registers, and moves
    LPF_MODE from CTRL4 to CTRL5), a different set of internal regulators
    with different current and power scales, and lacks S2MPG10's DSM offset
    trim registers.

Cheers,
A.

> > diff --git a/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-=
meter.yaml
> > b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.yaml
> > new file mode 100644
> > index 000000000000..9533915acd57
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/iio/adc/samsung,s2mpg10-meter.y=
aml
> > [...]
> > +=C2=A0=C2=A0=C2=A0 properties:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 reg:
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 description: |
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 The regulator m=
eter input (S2MPG10_METER_BUCK* / S2MPG10_METER_LDO*):
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 4 .=
. 13=C2=A0 - buck1m .. buck10m (S2MPG10), buck1s .. buck10s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 14 =
.. 16 - buckd, bucka, buckboost (S2MPG11 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 17 =
.. 31 - ldo1m .. ldo15m (S2MPG10), ldo1s .. ldo15s (S2MPG11)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 32 =
.. 47 - ldo16m .. ldo31m (S2MPG10 only)
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 minimum: 4
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 maximum: 47
>=20
> I think this should be presented in hex, to match the node address.
> Otherwise this is going to be a massive source of confusion I think.

Makes sense. I've changed this as well as the defines to hex for v2

Cheers,
Andre
