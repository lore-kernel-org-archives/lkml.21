Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328648;
	b=YhTitEFfDcYzQF+CmpE7YqXA8jk1bJqgK9b8R8zevjl9R3ZDNjT+H9TB/1BSE3YWw1dV
	 gtGP29iRVAJxiyaML5X9VGR/WDjyTCBHqfMAKqMYKGfgDXXisT0VrKAXWeKkw5dgCZkld
	 8+34J4HWbolDjKDhuCnx+X+AeZzsSbFImBOD+JVuKDWos4HYWL1slT5OyFw3/L2lL8P8s
	 viUdL1t3nu1FylB2gaVR7yF05oEcRCCMb1FBldb4GGT/R8jlogOkz/vhQIHL9AyxBynCa
	 dCioocx6zNwivjCbZu+86jr613Ndkb6WDFwth4Y5Dk63t5DepdXqVr/d/FC8DwECtaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
	b=L6UTPwdChNu7CXQcoVgG/K5cupTHR5Es8DAUMrHWHA/hm15M62ExkzIW8E3bQgS71R/L
	 eZrs3B2d1rO14Du+fGm0gxHhiJim7lDkQIJQEJ/SjcmWRyPflMrQIT4ZQ2eqXzFryzoKO
	 mEEeSMxBHIugT4syejHHXWjYs1YGTLVTBQ+++cQpP5xgzmztL9FdEE3+HcyHjPMvgbAjq
	 FIIKnybEcMk8u3jTeJy3yQsx4S3BzXU42FtQph1jlVfwJTCjE+7BUUM6VU7gkx4kIy8jj
	 80lkXa65Iqh4sTQciXLIu/MHxizrBkfdVfrHntaXKHzX1z3YldnwxBQ4u9D5yl25wvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c764v3Uf;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A73606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68A73606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c764v3Uf
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so4877475e9.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:57:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797328647; x=1797933447; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
        b=c764v3Uf2F1Jtq9FIcqtruqfNEciCCzqcRfxZkqFqVuwwKeKnh1W81smPWPEe+bCtX
         UadqZjS67quM42PegvoZEHC5WZybMVMyhBQJaFoC/FGO8MW7z2BK0A1fiLn9otGlHq6n
         ckxC/fZVgzKcfeH7H3EuG18H3++++DXJ2obI1Jeo1IGS0c/3vOCkUSSne3aeJ62LzM7u
         LzaUSKsVLdl0r87OQy6VgdYyUoksZRYs3Lsb25+XEsGJdFdP/Mr3V3qxO7cY37O8Nxxb
         rrQ41Iu7hfBOiGXAw9UKwXugLTsL/UUoByxcwot/TiT3PK0FX5qILBo34zZ/w8575j2B
         bd4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328647; x=1797933447;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PKCe/dlbKVLH6hPFVkt0x6SXk4Cb91QPCGlUswRvwsU=;
        b=T3rPn+oG8G7K40B6OpnIRAi6kdaJ6OxA3x4wvsYahiBL+fMpQ3PCtM79wv+KwoKTyu
         hM9lv/SpuSWTRjkF18i4txdr1q+TYWJemMq1zbHTrLpoOl7zqmwoId9whcgEw/CCCfgt
         kEKdz2XXAYAklviIlcMuoOkKYNk4zLwAs64KGg5Gqm/pIRIGV+3m/1cDRWkyx0XLcu+j
         LtvuQfIP/PFcK/rLyMyO9XnqVTEIaG/lRJs/IAK0nItXwl76GkohXc3cd3lU48KRYUt5
         jyAMstMvRvakfIXH8zaPNka7g5mDy/6zHCvJsIOk/6X61nIDi/mPXcXIfq+r46kBM03F
         kGJg==
X-Forwarded-Encrypted: i=1; AL+hErHugDHyp3EXZs965iVEO3xy4KKuS33XeMFQg1HXSvI/nMA4BIfFSw8pbKBezGIlCKgxc2DjPWiJslof2c4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/WbJ2Ec2nc+oU3WIHPKMAUs+bsz7OWwZreHI+vJgVbBuxrq9yh
	kNPZZWc7yU/n33uQyxAearulGnHkV6kHJSxyIZ0M7djTTlSdw5gLYXr3
X-Gm-Gg: AZFdTZeH6Fghf2Vb7RkOwX71A3noyCsgBrCMlz7/yx1VeJxChegr2LHCtpVy96p9LXE
	+y7aDmytYvGvEtfkGnGQBIS8tSIB9hMjsVQE2PeYry97c623kn/fEn23DDizIeWM2fmQla+JeDn
	FcsFJHNAEwc87LTvBOGELtrow3YvA4Zum7zdie0VVBGXgeXepDUbLGszHAIQwmeJWv/rzD2Zgup
	Go5Ogvvu7MzwEkbZFrBCO4ovt9oGwA3ERZ+uZQv+WOuFUQ5C9MpKrNvJcOJR/QvHV1Ldtn/GTVh
	QBLhlyeS4eeny5ac/Ri5NnlofyNwOeZV7DWV2UK2gS7gTtrtbLVIVWlD6lbL3sMrWF0hi2m5t0W
	dv9G1W6JmrSfRS3631ObyMWzP5SFYDGw9DsSGVuqR3Mg6ZxO3a30EeqEgVtHveLlTjxbGR2NMEk
	Ym+o1bkwvM+iW0RGRZ4m50wRwKCMFo1VIq2VmaIOfSAN7nFZ6Zb/7JUsDoJcpkC2565NVX8/Ben
	uNtQbasb5IFbwGE50FKfoaZMlZCS3Tq1cMut6tFlN2rjzFN6mHPaQDQL1nvD+jOxHZR4j0599xl
	OTCBcjpPtltjjGRqEmpntxy9SPjH9/N8QH+SSgvQhHuyj9P9EbUJ7s7CU/BVIc+2LOYUe7aj/S+
	mWKUnCwsOcYv2mxABsEaIjavCngPX/ILVWnxvdwKYU7WOh4vvadM=
X-Received: by 2002:a05:600c:858b:b0:4bc:38f2:7015 with SMTP id 5b1f17b1804b1-4bc38f2711fmr116968555e9.4.1797328646758;
        Tue, 15 Dec 2026 01:57:26 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f1a0c06sm2305533f8f.46.2026.12.15.01.57.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:57:26 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 15 Dec 2026 09:57:16 +0000
To: Jonathan Cameron <jic23@kernel.org>, 
	Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Michael Hennerich <Michael.Hennerich@analog.com>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <ficwz2iu46rb3l24rdzblb65q2rt67yh6ntlaa5mtu6qecnaes@e4llbdsga7yg>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214042325.3af02a1e@jic23-hlaptop>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214042325.3af02a1e@jic23-hlaptop>

On 14/12/26 04:23, Jonathan Cameron wrote:
> On Mon, 07 Dec 2026 20:07:14 -0600
> Rodrigo Alencar via B4 Relay <devnull+rodrigo.alencar.analog.com@kernel.org> wrote:
> 
> > From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> > 
> > Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> > wideband microwave upconverter.

...

> > +#define ADMV1355_LO_IQ_CHAN(_idx, _mod) {				\
> > +	.type = IIO_ALTVOLTAGE,						\
> > +	.indexed = 1,							\
> > +	.modified = 1,							\
> > +	.channel = 0,							\
> > +	.channel2 = _mod,						\
> > +	.address = _idx,						\
> > +	.info_mask_separate = BIT(IIO_CHAN_INFO_CALIBBIAS),		\
> > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_CALIBBIAS),	\
> > +	.ext_info = admv1355_lo_iq_ext_info,				\
> > +	.parent = &admv1355_channels[ADMV1355_CHAN_LO],			\
> > +}
> > +
> > +#define ADMV1355_IF_IQ_CHAN(_idx, _mod) {				\
> > +	.type = IIO_ALTVOLTAGE,						\
> > +	.indexed = 1,							\
> > +	.modified = 1,							\
> > +	.channel = 1,							\
> > +	.channel2 = _mod,						\
> > +	.address = _idx,						\
> > +	.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),		\
> > +	.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),\
> > +	.parent = &admv1355_channels[ADMV1355_CHAN_IF_COMPLEX],		\
> > +}
> > +
> > +static const struct iio_chan_spec admv1355_channels[] = {
> > +	[ADMV1355_CHAN_RF] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.output = 1,
> > +		.channel = 0,
> > +		.address = ADMV1355_CHAN_RF,
> > +		.info_mask_separate = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> 
> It's a voltage channel, so why is hardwaregain appropriate rather than
> scale?

there's no raw value for scale to convert, and the attenuators are configured in dB,
which changes the RF signal itself, as in hmc425a, ad8366 and admfm2000. 
 
> > +		.info_mask_separate_available = BIT(IIO_CHAN_INFO_HARDWAREGAIN),
> > +		.ext_info = admv1355_rf_ext_info,
> > +	},
> > +	[ADMV1355_CHAN_LO] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.channel = 0,
> > +		.address = ADMV1355_CHAN_LO,
> > +		.info_mask_separate = BIT(IIO_CHAN_INFO_FREQUENCY),
> > +		.ext_info = admv1355_lo_ext_info,
> 
> So this is the control if we have no clock?

For frequency, yes. It also configures filter_type and sideband. Other LO control
can be found in the child channels.

> > +	},
> > +	[ADMV1355_CHAN_LO_I] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_I, IIO_MOD_I),
> > +	[ADMV1355_CHAN_LO_Q] = ADMV1355_LO_IQ_CHAN(ADMV1355_CHAN_LO_Q, IIO_MOD_Q),
> > +	[ADMV1355_CHAN_IF_COMPLEX] = {
> > +		.type = IIO_ALTVOLTAGE,
> > +		.indexed = 1,
> > +		.channel = 1,
> > +		.address = ADMV1355_CHAN_IF_COMPLEX,
> > +		.ext_info = admv1355_if_complex_ext_info,
> > +	},
> > +	[ADMV1355_CHAN_IF_I] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_I, IIO_MOD_I),
> > +	[ADMV1355_CHAN_IF_Q] = ADMV1355_IF_IQ_CHAN(ADMV1355_CHAN_IF_Q, IIO_MOD_Q),
> > +};

...

-- 
Kind regards,

Rodrigo Alencar
