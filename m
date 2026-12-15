Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327989;
	b=tEct0S8UntHb4ddgn2yLpWKaoYEFTaB19eUjqmZB3Ke+Xxig3hezlAEgS2mc/1DrWUAj
	 nHOfNPCQ5e+k4G00mOuw5btMopP3TIcS+yKwFnm2K+PJd3Mu8zQsW37yviJkLRLrFXQQz
	 Rt5FH4Pqm49OdUtWGWtbteqqAIYtjeeVglxAb8HJCtpB187udd8bpJmHB+V1kWglKlQ4r
	 cQtCUxNCleFcHUwK5NFgwGaacpGdAa+uVPS8sE+RNCUmDO7MT8KAie8etdzMpsM6EfvXz
	 dxPOEdTgYYYKYqzZ2F0SX1TOQCbonPrrMR13kFPyfRyfH7dmc3/mpA1U1fT6NhF3IOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Mk8hq5C3KBbAcTCyRv2cS0t2d/fgDvRLdm2nubiIbAE=;
	b=0YuQYXlkYeJSyhHjIR6Yvz7ctuniMT27IVEK8EInRcjSXkf4hQHsA0H0k2rHjQDhwwhS
	 rfWHfl9m/8DTz57HAgu1SW8sn0WJEDdszB8mfaxnSFVhmYfHCcM+xSoXMo48r3W3obmkq
	 iEFgTkNzonjxNOwFThBi+j4d/PdGlHTrJOISXa8EnQZYTQ1f5KSrciFdSQDImjCT7vPM0
	 ebqxKiaa1ct/C0HB1DW3XKLiSwTSiJ8U/XII3MKPS5NZ/bTGyYEN7yCV1f6R0K+bKJkyL
	 xbRp+3ztwF6JSZVIUKAV/adduhhy0T/6B+bn9lNS0bK0Vw4CMexS9h9rHdKchxAE8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phROsmS3;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB68F606A329
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB68F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phROsmS3
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so340701f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 01:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797327987; x=1797932787; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Mk8hq5C3KBbAcTCyRv2cS0t2d/fgDvRLdm2nubiIbAE=;
        b=phROsmS3sjK2tnPtDioFlmr24KyqNb/FrWq686XeJNkx3TFkHbCfQkYXwTVNM/SXci
         SSs5Wjdb5v2CS+wu6Ow6gSqbieG3qaAVA+iYFw0nh6ig+NAYkHZK1No1CKzCm0eYsTYu
         jNSc0ODPWjOECZ6TW0jfnMLGfShQbntvCYXGfIaIRElon+OkLGfqnGLVMPvEIJ9GEuK9
         Pcj8DIONzoVAJGRczdduqB4hxtzxVZdR9/0TvfPyctKWC8PSjBimaORRrkW9lzjBuagq
         5hbwDkw0Cs+T5ZQzu0SBIfxNoM3ISuJXrn6iXfR1TSc3YAk9d+Yb+wffu/Dq8mtH0oyz
         1/5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327987; x=1797932787;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:date
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Mk8hq5C3KBbAcTCyRv2cS0t2d/fgDvRLdm2nubiIbAE=;
        b=jU29VsYrEEGb9Nl1WTe7OjbKXGm8fLvwBii8ma7tATg6pMdYdj1tAA1DEiPmyn1Mnr
         W1EtMx2GAtMsrGXZddj40yywyOT+JULccef6G6N6J0jmaudGIIrRyN2eXM6TJ5hQV6f/
         0hYuKxrZHqgnfe+DZy7pLzSQy1ZWuy6eE5lPHnLY3R+wSEEkxaIgnBU/vIFhxeTakrmM
         c2vl+n3pauai3Lzmui8JgRYsyXYTt8NGUhjLinBmkLd4JIGWF/5xqylnN434wRvAWnvw
         dX7gDyOez3t50Pz3WIaSyYOLUmInGproGt9iksvXn6fY4LRMODkFTGuqyO8S8seZRtBU
         GuzA==
X-Forwarded-Encrypted: i=1; AL+hErHYurS+OKoLXPSsj0pUIeZhs5lF94Fn6EZ/FGRRO3HMjsu9exR37f7ytv8Hg9M5yYuHvXXm4gnv/TcJ21c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+gVzi8GeTqeqqtHdIRVwIaXprtvarTH38fv6mt75nyxj3bs8r
	xTqTE+DYskoz8m8BEtiZRgwinSQndKz1x/4+UqmVuxThAxYVhByzf477
X-Gm-Gg: AZFdTZfcc1qrqwtEOvJjn1r1sI+LdG0cgl6WwtR7YlF3V6qskOKlnAdXDjgq6PtZUvJ
	Krw0Fuc9SYDWJr3PQBa+VkhIrXemy2V5lnJV97lcSF7B8ug5duDWI3qQO4fgII3Le1zaKoaO4PC
	uTRuRtPI9G3pKQ+eJGbaV46DNp5B6Zm2sRd9WBET/3xjrc2M8K70Eqc5za4ZY764jkhqIL9KEVl
	HVHNA8sckEu/CJXqQ0kUc2Z9CBk0hCS3ldfTIPAg2y7SypIXZ44IdfbQhVegVZ/t6dVarI/ejJQ
	gEW/Cdlb8gUmBZ+fDUKlC4umOZk4ZaFryirt2eVd5exHr4bD+ebYF6Hiz6ZpCQ+yxl9S1p15l1Z
	cHKFNDTZANyPjsyFgXNcIqvvxhvZOKvg7qVLVP7v2Vm27+jhHgRv/NSG2iL+7g/P9ZROIAfL+2C
	iksDuXGbIOydNco+mqsqbD0PQBH9dUneScFZXkGmrjInK3Ed5rue3CT88qbzd+XKX99elGV+fKt
	WIAMO7G7Fv/b8PmmApB3anDNSEyRnrhfXOh4vuzxmPydWSeHGUeH+ReofusDvzFQHFm4bpad9Yk
	1c+xKUhSgP30xwrSZOR1ootHurfDjAe99tGXVu9AOTIKDlkQdf6HIWDA9Cdvtp9A7Vd+kEIHi6Z
	TcOWWQjP+uOpx5ckGs4sFgDTIaM24obCN9k8L5bzzt5gF1saXLt4=
X-Received: by 2002:a05:6000:420d:b0:4e2:9ee6:1124 with SMTP id ffacd0b85a97d-4e5572ea5a3mr17570505f8f.2.1797327986656;
        Tue, 15 Dec 2026 01:46:26 -0800 (PST)
Received: from RDEALENC-L01.ad.analog.com (24.206.116.103.netskope-rdns.com. [24.206.116.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2462176f8f.15.2026.12.15.01.46.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 01:46:26 -0800 (PST)
From: Rodrigo Alencar <455.rodrigo.alencar@gmail.com>
X-Google-Original-From: Rodrigo Alencar <rodrigo.alencar@analog.com>
Date: Tue, 15 Dec 2026 09:46:20 +0000
To: Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>
Cc: George Mois <george.mois@analog.com>, linux-iio@vger.kernel.org, 
	linux@analog.com, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-doc@vger.kernel.org, Michael Hennerich <Michael.Hennerich@analog.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>
Subject: Re: [PATCH 02/11] iio: frequency: admv1355: add driver
Message-ID: <rzpqwv2p2iazrhi5eawpa4blljrus4tqemdew32mz3y2zjpa5o@kmejqjqsufr4>
References: <20261207-admv1355-driver-v1-0-4d025b50725c@analog.com>
 <20261207-admv1355-driver-v1-2-4d025b50725c@analog.com>
 <20261214183126.d5b222dc3a747a44@analog.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261214183126.d5b222dc3a747a44@analog.com>

On 14/12/26 18:31, Nuno Sá wrote:
> On Mon, 07 Dec 2026 20:07:14 -0600, Rodrigo Alencar via B4 Relay wrote:
> > From: Rodrigo Alencar <rodrigo.alencar@analog.com>
> >
> > Add support for the Analog Devices ADMV1355, a 17.7 GHz to 55 GHz
> > wideband microwave upconverter.

...

> > +static const struct iio_enum admv1355_if_band_enum = {
> > +	.items = admv1355_bands,
> > +	.num_items = ARRAY_SIZE(admv1355_bands),
> > +	.get = admv1355_get_if_band,
> > +	.set = admv1355_set_if_band,
> > +};
> 
> I think Jonathan already mentioned this. IIUC, input mode is DT. So
> maybe lets not expose an interface if we can't handle it.

Yes, IF channels are not exposed, setting num_channels in probe makes
sure of that.

...

> > +static const struct iio_chan_spec_ext_info admv1355_rf_ext_info[] = {
> > +	IIO_ENUM("band", IIO_SEPARATE, &admv1355_rf_band_enum),
> > +	IIO_ENUM_AVAILABLE("band", IIO_SEPARATE, &admv1355_rf_band_enum),
> > +	{ }
> > +};
> > +
> > +static const struct iio_chan_spec_ext_info admv1355_if_complex_ext_info[] = {
> > +	IIO_ENUM("band", IIO_SEPARATE, &admv1355_if_band_enum),
> > +	IIO_ENUM_AVAILABLE("band", IIO_SEPARATE, &admv1355_if_band_enum),
> > +	{ }
> > +};
> > +
> > +static const struct iio_chan_spec_ext_info admv1355_lo_ext_info[] = {
> > +	IIO_ENUM("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
> > +	IIO_ENUM_AVAILABLE("sideband", IIO_SEPARATE, &admv1355_sideband_enum),
> > +	{ }
> > +};
> > +
> > +static const struct iio_chan_spec_ext_info admv1355_lo_iq_ext_info[] = {
> > +	{
> > +		.name = "calibphase",
> 
> We already have calibbias and caliboffset so maybe this can be supported
> though the "usual" mechanics? I can see Jonathan wanting at least a
> second user of it though...

admv1013 also has a calibphase attr, but in a differential channel.
Then, maybe I could have it documented under:

	Documentation/ABI/testing/sysfs-bus-iio-frequency
 
> > +		.shared = IIO_SEPARATE,
> > +		.read = admv1355_read_calibphase,
> > +		.write = admv1355_write_calibphase,
> > +	},
> > +	{ }
> > +};
> > +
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
> 
> So with this parent relationship we have:
> 
> in_altvoltage0 and in_altvoltage0_i|q? If so what does the .parent adds
> when compared to just defining the channels to be on the same index
> (being one modified and the others not). Genuine question as I still
> need to get myself up to speed on the parent work you did and what I
> mention (yes, it's an hack) is what I have been doing to express the
> same ABI.

Well, a channel that has a parent can be considered a non-physical sub-channel,
so they influence its parent channel in different ways (e.g. composition,
mode or profile related). in_altvoltage0_i|q are separate channels on their
own, but not exposed externally in the part. Indeed, the modifier with the same index
helps to create a relation between them. Adding a parent makes that explicit.
The existance of parent attr may assist userspace tools to create a
hierarchical/tree representation of the composed channels. The real result is
ABI reuse, where a sub-channel attribute would influence the parent channel
behavior.

> 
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

> > +
> > +static int admv1355_write_lo_rate(struct admv1355_state *st, s64 rate)
> > +{
> > +	int ret;
> > +
> > +	if (rate < 0 || !admv1355_lo_rate_valid(rate))
> > +		return -EINVAL;
> > +
> > +	guard(mutex)(&st->lock);
> > +
> > +	/* With an LO input clock, the frequency follows its rate */
> > +	if (st->lo_clk)
> > +		return -EBUSY;
> 
> Is this also something we know during probe no? So maybe we can just
> tweak the mask and don't expose it at all.

the read operation is still exposed, so the attr would not go away.

> > +
> > +	ret = admv1355_set_lo_filters(st, rate);
> > +	if (ret)
> > +		return ret;
> > +
> > +	st->lo_rate = rate;
> > +
> > +	return 0;
> > +}
> 
> ...
> 
> > +
> > +static int admv1355_probe(struct spi_device *spi)
> > +{
> > +	struct device *dev = &spi->dev;
> > +	struct admv1355_state *st;
> > +	struct iio_dev *indio_dev;
> > +	unsigned long rate;
> > +	struct clk *clk;
> > +	int ret;
> > +
> > +	indio_dev = devm_iio_device_alloc(dev, sizeof(*st));
> > +	if (!indio_dev)
> > +		return -ENOMEM;
> > +
> > +	st = iio_priv(indio_dev);
> > +	st->spi = spi;
> > +	st->half_duplex = spi->mode & SPI_3WIRE ||
> > +			  spi->controller->flags & SPI_CONTROLLER_HALF_DUPLEX;
> > +
> > +	ret = admv1355_get_chip_addr(st);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = admv1355_get_input_mode(st);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = devm_mutex_init(dev, &st->lock);
> > +	if (ret)
> > +		return ret;
> > +
> > +	st->regmap = devm_regmap_init(dev, NULL, st, &admv1355_regmap_config);
> > +	if (IS_ERR(st->regmap))
> > +		return dev_err_probe(dev, PTR_ERR(st->regmap),
> > +				     "failed to init regmap\n");
> > +
> > +	/* All logic inputs must stay low until the supplies are stable */
> > +	st->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
> > +	if (IS_ERR(st->reset_gpio))
> > +		return dev_err_probe(dev, PTR_ERR(st->reset_gpio),
> > +				     "failed to get reset GPIO\n");
> > +
> 
> If nothing changed, reset has been the preferred way for the above.
> 
> > +	st->enable_gpio = devm_gpiod_get_optional(dev, "enable", GPIOD_OUT_LOW);
> > +	if (IS_ERR(st->enable_gpio))
> > +		return dev_err_probe(dev, PTR_ERR(st->enable_gpio),
> > +				     "failed to get enable GPIO\n");
> > +
> > +	ret = devm_regulator_bulk_get_enable(dev,
> > +					     ARRAY_SIZE(admv1355_supply_names),
> > +					     admv1355_supply_names);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to enable regulators\n");
> > +
> > +	ret = devm_add_action_or_reset(dev, admv1355_power_off, st);
> > +	if (ret)
> > +		return ret;
> > +
> > +	clk = devm_clk_get_optional_enabled(dev, "lo-input");
> > +	if (IS_ERR(clk))
> > +		return dev_err_probe(dev, PTR_ERR(clk),
> > +				     "failed to get LO input clock\n");
> > +
> > +	if (clk) {
> > +		/* The LO input rates do not fit in an unsigned long */
> > +		if (!IS_ENABLED(CONFIG_64BIT))
> > +			return dev_err_probe(dev, -EOPNOTSUPP,
> > +					     "LO input clock not supported on 32-bit platforms\n");
> 
> The above is really annoying. Not sure if the clock folks have any
> intention of having it fixed (We already proposed options in the past
> with no feedback). Anyways, we could just make it config dependency. I
> understand 64bit is only needed if the above clock is used but the above
> is also not neat.
> 
> Bah, up to you.
> 
> - Nuno Sá

I agree. Not much to say here. The result from the above is that 32-bit systems
can still include this driver, which is desirable for my testings.

> > +
> > +		rate = clk_get_rate(clk);
> > +		if (!admv1355_lo_rate_valid(rate))
> > +			return dev_err_probe(dev, -EINVAL,
> > +					     "LO input rate %lu Hz out of range\n",
> > +					     rate);
> > +
> > +		st->lo_rate = rate;
> > +		st->lo_clk = true;
> > +	}
> > +
> > +	/* Release reset, then wait for the digital logic to settle (t3) */
> > +	gpiod_set_value_cansleep(st->reset_gpio, 0);
> > +	fsleep(1);
> > +
> > +	ret = admv1355_setup(st);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to set up device\n");
> > +
> > +	/* The RF circuits are enabled only after the initialization (t16) */
> > +	gpiod_set_value_cansleep(st->enable_gpio, 1);
> > +
> > +	if (clk) {
> > +		st->nb.notifier_call = admv1355_lo_clk_notifier;
> > +		ret = devm_clk_notifier_register(dev, clk, &st->nb);
> > +		if (ret)
> > +			return dev_err_probe(dev, ret,
> > +					     "failed to register clock notifier\n");
> > +	}
> > +
> > +	indio_dev->name = "admv1355";
> > +	indio_dev->info = &admv1355_info;
> > +	indio_dev->channels = admv1355_channels;
> > +	/* The baseband input bypasses the IF signal chain */
> > +	if (st->input_mode == ADMV1355_INPUT_BASEBAND)
> > +		indio_dev->num_channels = ADMV1355_CHAN_IF_COMPLEX;

here, IF channels are ignored for when input mode is baseband.

> > +	else
> > +		indio_dev->num_channels = ARRAY_SIZE(admv1355_channels);
> > +
> > +	return devm_iio_device_register(dev, indio_dev);
> > +}

Thanks for review. I would also appreciate comments on the custom ABI!

-- 
Kind regards,

Rodrigo Alencar
