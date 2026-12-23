Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797993285;
	b=Var5HOPSo1LZ2t8++oeZ4+qg8AmqE7JJxAtIGx9KAH7T0fygQ1N3EXWEpsUWLeah4psy
	 ckS4q89Hr7taxuWEaUhVIA1JXoSc9BWTwbqoDvHybqNWi1pwTlltnkCyBamUQxqfFrd2Y
	 mGKlnXyXkF6bf9O2e41N9SaIEfxIXw9ExeVLFVrvZVpaCtalXgUyGMCGa6qPT5766yiGx
	 nSjQElV/4Jb0c+p0d0QQ2idnFNHk4Rbwt1dcg3PmPe1+RN/atsfer05YlHePoE9C6le6u
	 SSr7X4W+C+EM9TE7nhNYt9F5eY8Z3zhtgEb3IJFBwQ6yzsaFENtMMQLbpp4wPjI9/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797993285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=;
	b=JW4nltWO0HmZAAAFb5n9xxE4posJ995swJXj2LPYEHOPIL4GSym1rro8gEJqiclI6pef
	 uPLCOze/deAm3HM4dxppBtEBVy21eNKZkA8igCnu7TFbOw6J5WEGUKPXIlItcDzSYV6OO
	 xRZVN4kf8Ptisx6LwvjHGj/bD/OkpyFy+6rvjeOeMph5SQDiN2UroEH0nOJPSld0Nl27K
	 U9g2wXmWI+Ayn8vMv2p0IILbPH/1I8gTK59srv3t3jqWogZRCPWXg6Kf7kbL7oaFeZxpK
	 k0t1UpFEPkN/gCHu0LLInRjwXkgKY8wxDH73CqC/Yi8MCFLMkTcSiB0c80PnyKqiL5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVcaAKUT;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C11B8606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 02:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C11B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVcaAKUT
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1068024c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797993284; x=1798598084; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=;
        b=GVcaAKUTiZS8pr4HmpjqzjLjFvf/kotXZLoBRjWIvcydFJGo8ceBxCGvrOrc69WFaf
         FkjmoKPMcUasKIu3HFBJCQh79zx/us1BP5QYTdpuSRwcxGnjJFYTKtsfF4a4o4UthCIp
         iga1Aq+yxhl5tOp5z4y2lSCDhXriywnVOFh6YVsWonCFowMIaUSgATy9BSD9Uq3Q3SU4
         AAS1G/YejCcqQuBVYOo1jHMQWF0lDm4TBmLiE/yEsrUk4TonhmOnqNTkptoiMSAiiBEb
         Lrmq7jJPSj9YYKHRhuJLmBzaWW4XrdFbiqYbUiluSBqSU7h0f5/Rydnqrvzn9NVcZIlY
         1J7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797993284; x=1798598084;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zBHGfcGZXtr+h4WW1tUXKS+TYEeac53Dmwau7qzNOq4=;
        b=fEHK/tvBMgr3Yh5/vB5SMH7pm3V6gf+83vjrIyrybLpM8OoEKm0/n8O2c96eq7JtOE
         A9IH7uY9ihSZytCJPXiLtf2+S1yL9+7y5TnTFfmuj48d6BK1q5kSVQQJEjuD3Q1iOamL
         eCiKvD8Rt/B8krCD+QAlXZMg5X2a/ecztbTTslXc7XVeJdSo2c/4N3BxyoQzuhQTPH24
         MEt38GCCFJYXdUu7zpkfc7q5zrZ+uApMvLZ0z2wfEE3n+KJ0KwyKTcDEi5dq48weTEsJ
         9BlF5p1gLJpYY4ZOO9teMf1kbBFdr/u1d12Z1CMkxDZMZJqBYGHWv9rR65F6kc69shSg
         P4nQ==
X-Forwarded-Encrypted: i=1; AL+hErEei97CCHFelmCnQ9tTUb1HAuX20JAAcXAwLXfy7/eOsScdNgdyBmiEXtrYHC3vN/KGiGaHnZ7amFbadWw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjeMYMQb3vMTKv7V+hVMvnIKCAVdocvmFdXPwTABZ5dnCzc2Kf
	S33zwJbZw1x3bhy5Oq33h47V7Luaqm46FmsCGXLL/pyf4Xmg/HNRjJWN
X-Gm-Gg: AZFdTZeIe4NYnDh5bWyuBiYtgGjbQGiV1FE+MLNSdPt2ldlNrkxdPFY58s54UH6nyQO
	d7l0n5kXEts7yyApBuTs6ysZdJ7cVwLNXCfLX0f1PFlP3jIHtrM4cQVuoxDkbyzrJKT2QX5S+fE
	v+WZMp9dYVXMSherEDF8naiz16CJnqRfgHizFCvPuM3pOEk2PXJ/M39F/FC3EZVeUJkhSDBa+Sg
	d74PCfeu4fS5b9Qtxqrmn7A/8xlwXOksTSa6dTYAIn1DAnmsjVNVJCVLtVFjwAgYVS8Ume7Sfa5
	F/O7DirP/zMvGpiH+qyhVZV2FMVCcaMcyxqy0iSQ7zkVUmz65N5Kk+KR3VT3T/unhwYAAdAvhda
	M3p2WaUZetHwF8/Hr+rk88p8AmI2fwFbDpfrTEov/68sl5BNb2V1FvvH24ZKlxXLAV6ZYsX86LX
	uuLnmBRVLztRCxnH2bvS1fAE1ElDaUphA/8/f8KPuEeS9IdGKel2C8AngSNSaFBsPHY3E6R/KlJ
	mVsvEj5AGzfkpvG9PC3SWlD8X5qUDX9BgBxz41rZE72Y+3r/FyK0vI5HSjIV54czW2q4xZHuB+D
	N3yaux+Wacppr8HA3jXLlXUTZ4StNbKoIDvVq6ww8UHtRNpYghOd1ERz4DpNwxTxhJrUSNOTdMm
	/zX9j8vHpBaJ8Qql/J6KlmJMT9yG3MkAxOKaBgw==
X-Received: by 2002:a05:701a:cbe2:10b0:1b6:195b:e76d with SMTP id a92af1059eb24-1c9b8b31cfdmr3756668c88.22.1797993283821;
        Tue, 22 Dec 2026 18:34:43 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:805a:cc78:fd7f:8838])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm37463208c88.7.2026.12.22.18.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:34:43 -0800 (PST)
Date: Tue, 22 Dec 2026 18:34:40 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: yogo.0917.sabu@gmail.com
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
	Adrian Hunter <adrian.hunter@intel.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Russell King <linux@armlinux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Linus Walleij <linusw@kernel.org>, 
	Drew Fustini <fustini@kernel.org>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, linux-mmc@vger.kernel.org, 
	linux-doc@vger.kernel.org, soc@lists.linux.dev
Subject: Re: [PATCH RFC v4 08/13] Input: add polled SiRF AT550 resistive
 touchscreen driver
Message-ID: <aysx1MHm8LKg3Md3@google.com>
References: <20261220-at550-rfc-v1-v4-0-15a6f2a10d4e@gmail.com>
 <20261220-at550-rfc-v1-v4-8-15a6f2a10d4e@gmail.com>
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
In-Reply-To: <20261220-at550-rfc-v1-v4-8-15a6f2a10d4e@gmail.com>

Hi Yuugo,

On Sun, Dec 20, 2026 at 04:02:38PM +0900, Yuugo Yoneda via B4 Relay wrote:
> From: Yuugo Yoneda <yogo.0917.sabu@gmail.com>
> 
> Add a polled input driver for the SiRF AT550 resistive touchscreen
> controller reporting raw ABS_X, ABS_Y, and BTN_TOUCH events.
> 
> Preserve firmware settling configuration, explicitly stop acquisition on
> close before clearing pending interrupts, reject streaming or AUX mode
> at probe, and rely on standard touchscreen properties with affine
> calibration handled in userspace.

This looks mostly good. Just a few nits + what Sashiko reported.

> @@ -119,3 +119,5 @@ obj-$(CONFIG_TOUCHSCREEN_IQS5XX)	+= iqs5xx.o
>  obj-$(CONFIG_TOUCHSCREEN_IQS7211)	+= iqs7211.o
>  obj-$(CONFIG_TOUCHSCREEN_ZINITIX)	+= zinitix.o
>  obj-$(CONFIG_TOUCHSCREEN_HIMAX_HX83112B)	+= himax_hx83112b.o
> +
> +obj-$(CONFIG_TOUCHSCREEN_AT550) += at550-ts.o

Why empty line?

Also this file is supposed to be sorted alphabetically. I know we did
not do that for the last few additions but it would be nice to move this
driver up closer to the beginning of the list.

> diff --git a/drivers/input/touchscreen/at550-ts.c b/drivers/input/touchscreen/at550-ts.c
> new file mode 100644
> index 000000000..80cd28047
> --- /dev/null
> +++ b/drivers/input/touchscreen/at550-ts.c
> @@ -0,0 +1,123 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* SiRF AT550 coordinate acquisition. Layout cross-checked with AT551 draft. */
> +#include <linux/bits.h>
> +#include <linux/input.h>
> +#include <linux/input/touchscreen.h>
> +#include <linux/io.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +
> +#define AT550_CTRL1 0x00
> +#define AT550_CTRL2 0x04
> +#define AT550_INTR 0x08
> +#define AT550_COORD 0x0c
> +#define AT550_STREAM 0x44
> +#define AT550_DOWN BIT(31)
> +#define AT550_VALID (BIT(29) | BIT(30))

Please aling values with tabs.

> +
> +struct at550_ts {
> +	void __iomem *base;
> +	struct touchscreen_properties prop;
> +	u32 ctrl1;
> +	u32 ctrl2;
> +};
> +
> +static void at550_ts_poll(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +	u32 data = readl(ts->base + AT550_COORD);
> +
> +	if (!(data & AT550_DOWN)) {
> +		input_report_key(input, BTN_TOUCH, 0);
> +		input_sync(input);
> +		return;
> +	}
> +	if ((data & AT550_VALID) != AT550_VALID)
> +		return;
> +	touchscreen_report_pos(input, &ts->prop, data & GENMASK(11, 0),
> +			       (data >> 12) & GENMASK(11, 0), false);

I think FIELD_GET() will work nicely here.

> +	input_report_key(input, BTN_TOUCH, 1);
> +	input_sync(input);
> +}
> +
> +static int at550_ts_open(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +
> +	/* Polling keeps the interrupt sources disabled. Preserve CE settling. */
> +	writel(ts->ctrl2 | GENMASK(15, 14), ts->base + AT550_CTRL2);
> +	writel((ts->ctrl1 & GENMASK(7, 4)) | BIT(11) | BIT(10),
> +	       ts->base + AT550_CTRL1);
> +	writel(3, ts->base + AT550_INTR);
> +
> +	return 0;
> +}
> +
> +static void at550_ts_close(struct input_dev *input)
> +{
> +	struct at550_ts *ts = input_get_drvdata(input);
> +
> +	writel(ts->ctrl1 & GENMASK(7, 4), ts->base + AT550_CTRL1);
> +	writel(ts->ctrl2 & ~GENMASK(15, 14), ts->base + AT550_CTRL2);
> +	writel(3, ts->base + AT550_INTR);
> +}
> +
> +static int at550_ts_probe(struct platform_device *pdev)
> +{
> +	struct device *dev = &pdev->dev;
> +	struct at550_ts *ts;
> +	struct input_dev *input;
> +	int error;
> +
> +	ts = devm_kzalloc(dev, sizeof(*ts), GFP_KERNEL);
> +	if (!ts)
> +		return -ENOMEM;

Please spare a few empty lines to separate logical blocks.

> +	ts->base = devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(ts->base))
> +		return PTR_ERR(ts->base);
> +	ts->ctrl1 = readl(ts->base + AT550_CTRL1);
> +	ts->ctrl2 = readl(ts->base + AT550_CTRL2);
> +	if ((ts->ctrl1 & ~0xffffU) || (ts->ctrl2 & ~0xc2ffU) ||
> +	    readl(ts->base + AT550_STREAM))
> +		return dev_err_probe(dev, -ENODEV, "unexpected TSC state\n");
> +	input = devm_input_allocate_device(dev);
> +	if (!input)
> +		return -ENOMEM;
> +	input->name = "SiRF AT550 touchscreen";
> +	input->id.bustype = BUS_HOST;
> +	input->open = at550_ts_open;
> +	input->close = at550_ts_close;
> +	input_set_drvdata(input, ts);
> +	input_set_capability(input, EV_KEY, BTN_TOUCH);
> +	input_set_abs_params(input, ABS_X, 0, 4095, 2, 0);
> +	input_set_abs_params(input, ABS_Y, 0, 4095, 2, 0);
> +	touchscreen_parse_properties(input, false, &ts->prop);
> +	error = input_setup_polling(input, at550_ts_poll);
> +	if (error)
> +		return error;
> +	input_set_poll_interval(input, 10);
> +
> +	error = input_register_device(input);
> +	if (error)
> +		return error;
> +
> +	return 0;
> +}
> +
> +static const struct of_device_id at550_ts_of_match[] = {
> +	{ .compatible = "sirf,at550-ts" },
> +	{ }
> +};
> +MODULE_DEVICE_TABLE(of, at550_ts_of_match);
> +
> +static struct platform_driver at550_ts_driver = {
> +	.probe = at550_ts_probe,
> +	.driver = {
> +		.name = "at550-ts",
> +		.of_match_table = at550_ts_of_match,
> +	},
> +};
> +module_platform_driver(at550_ts_driver);
> +
> +MODULE_DESCRIPTION("SiRF AT550 resistive touchscreen");
> +MODULE_LICENSE("GPL");

Thanks.

-- 
Dmitry
