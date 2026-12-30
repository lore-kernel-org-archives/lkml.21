Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613660;
	b=IAfZBEcqJurP4a1HkAfuDsSLzFR8daHKH9X3PbmmTCH5qIo3kY2VKsB9Dd13HozvYWUo
	 c2O+t/FZfyoF+ZZrSbowv+Era35wMtyw6NgarseybI6W2QCXDGiweYYxhqaaGnpXs59Y1
	 TL0PeLLOYi7w1d0NjeiyAVjCqCLtY54Rj++lw0UiOyYv550YyhhM+CrezmO2myy9AKLKW
	 e0xRIY5gZs4AHXMFR4MAgrFdBNezXkuc2QEGvelDLzUcZHq+yKjRkuU+myvFER9Q/6geM
	 Xa+VuezwgIglP7SWqjteC1MfSePdG85oLVvXSdDXiKdVE1MTn6iMfbXjD6iQOCJed4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613660;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=xZx/+NI5MljBsnSOy9TkleeBkdjh9IStc5aF04CqQ6Y=;
	b=eo5qQgwu+rvTASy9PoPNMJoobDQD3ztyK9fxldKRTejprRTysIVA3YiLDpyA7xtf4ZH1
	 mF+WR+OY41gOB6MfnJG6B6EweHNEltog/ZGvLfmZB8m/gFlYIy4hNJTTYxxWN0YUsXPdP
	 Y5sBYiEZPrkpNUwbxKryCnHpV4kHSIIXSyPF52MJV0bBhUfdEeGoD6WEnvGWowaIflEDf
	 wB8OQUTRvB4jVcqAH7I1qrUzPzzDQasT5sebrvMwvMU00gN3U/K7eMrRToVzxh/B/fKJA
	 JigRgBdGp8Fbv12ATiofdPwLgPArylB+GFMB6JJ4qInrFK9g2gu1MQkGdHBkBbtUJ/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=blsFRAKO;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54660606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 06:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54660606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=blsFRAKO
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so9129785eec.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798613658; x=1799218458; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xZx/+NI5MljBsnSOy9TkleeBkdjh9IStc5aF04CqQ6Y=;
        b=blsFRAKOiBoI9C9o02ScNekhXljDv+JxPyoU0dUUv3nJOVxz6cSn0sShz5I4uU6uAb
         LcN8yxj6lckwza1ohVxGnCWNPuG9ZmVp2/Gd87hJa/nR5BcvzvuTxSjD6WXoS6GOS2YH
         rXMNhkoeCnR8o83R8TfyAupEsFta1OjCgdAdyYK3FjZ+6ywX0qPogb7TK0hHUYvRwQ2D
         PScDV4NYBejieSsTBQU1kDIOsvdJoMOCjaDRbp2M3cpGpSunlal06++Sxzi1+sYBkm1O
         3ToZIz2VOn93IdOgf1G1xSgu5BdnOmilSMLRaWnhCh2aoA9f4lLzpNlw044ndaJma8zC
         PEQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613658; x=1799218458;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xZx/+NI5MljBsnSOy9TkleeBkdjh9IStc5aF04CqQ6Y=;
        b=cC+v9Dr0DVeUOlHwUH1S8jw//jyFHPe0m+lLVe/umdZqqUYx3tCrMKOM07QK545fnc
         JumbVWEBQXhqAVrB35l1SPcuv5OMLe5d7W6sfOnad0CfFZgjGuyclY1SWEhLOIFoWqCP
         1j6YZJlT3L7GnVfP8WZhCEf6vcDLFgsXqplbExSYFWR29Dh0wFkpgehi/G+XzDRJ8ZLm
         rZImsxgIkcfwTvHXS7GWHmj+YNYPrVGwD5nsWU+alU1XIX+HU7i2skA5/CiB2A38DeWM
         Nu2K2o9y7gyAc1IQ0sKKPQmDa0IToZy4ELtjFZ2+UqAvqpuWfsTc7EG+sJUpAgeNG9f7
         OlXw==
X-Forwarded-Encrypted: i=1; AL+hErG7EnRriZ3Qhbuo7bMlYa6elpiP/6GiZvi2uH2UQeGODX/TbkGHl7eJ81ir/6x3DSmgvfbyDjaA0goyqcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCTOoyNotvB6XxneiEBvg6SBIAel071OXquLwuzgJyD7HZ0ZcG
	/pzupkYbIWfG91LuzIbe++EyJftYlJrtgmB5AbMR2sWbcGiz+EipLaIf
X-Gm-Gg: AZFdTZexC/uPHzucImE4OHw2WmtlPqdgAzhcFPblUmmEmitAuKo5oIaYD3ZP/PZKbnt
	EpfceUqXO/ziXwBtGZF00s+6c7dI5FB6q6xJbm2zv7H1FopCO05bTv7gf/xWs22mztLrlnytZRL
	onROIgMEAUsd69eLOO4JFaKtdXjp5ZsLZCJbgPsGZ+V8OCh1U6FA9cIufhcii88/bWEoC222Tn5
	4g1aWt7Xj/A8MiogwlWq1YvlnHgEE70DhQRWIfjACPRYC/fhSx8d/QgIjcnaBM4Z8sOPU8WDlVr
	/gbXgRXRCn5kVsZFFkN7ndpi5VcRQoLiewHsvOn3wt7Y1kZfdZ6cK2AIatVyT3BGg+gpSxOjNCP
	XuAAWcBbYzte4MTLHfaEdhb2pzl5CjYmztK+p2pZxN5a7bL5cA3HbIX/gh4rqkDqhI8tJ/C8dqK
	kRQ85eZ5+ALw2QfT5N2IYLizB5S+BHqhOdDO0CPkIyVduFGn/GdjCY+UoRCDA/QT6hBWH8Ys2U5
	QD+r8Gn7Q3UlxqbbhcWn+wEZ5WDichnHcncpIkaB54n8DaMthO2/FaacTFcV3w1rTmtme0+SIbF
	N0y2JQI9Uid537AJOGNHcpGtAN7+6a8GsWsF/5g3sf+Z7IUwbuaf6i9Z1j5pjNZP67aK2cyoDr0
	Sj5wV4x8HCjMqJHat
X-Received: by 2002:a05:7300:1481:b0:38a:42e6:fa9 with SMTP id 5a478bee46e88-38b23e5c3dfmr37711058eec.27.1798613658198;
        Tue, 29 Dec 2026 22:54:18 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:4692:3d12:1caf:f002])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm64585840eec.23.2026.12.29.22.54.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:54:17 -0800 (PST)
Date: Tue, 29 Dec 2026 22:54:17 -0800
Message-ID: <3d4853198af57c9f4eca4165001453f7@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Harpreet Saini <sainiharpreet29@yahoo.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 2/2] input: misc: Add PixArt PAJ7620 gesture sensor driver
In-Reply-To: <20261229-paj7620-v7-2-346b8d6e3b83@yahoo.com>
References: <20261229-paj7620-v7-0-346b8d6e3b83@yahoo.com> <20261229-paj7620-v7-2-346b8d6e3b83@yahoo.com>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Harpreet,

On Tue, Dec 29, 2026 at 10:26:38PM -0500, Harpreet Saini wrote:
> This driver adds support for the PixArt PAJ7620 gesture sensor.
> It implements hand gesture recognition (up, down, left, right,
> etc.) and reports them as standard input key events. The driver
> includes power management support via Runtime PM.
>
> Signed-off-by: Harpreet Saini <sainiharpreet29@yahoo.com>
...
> diff --git a/drivers/input/misc/Makefile b/drivers/input/misc/Makefile
> index 415fc4e2918b..964e4835ada7 100644
> --- a/drivers/input/misc/Makefile
> +++ b/drivers/input/misc/Makefile
> @@ -59,6 +59,7 @@ obj-$(CONFIG_INPUT_MAX8925_ONKEY)	+= max8925_onkey.o
>  obj-$(CONFIG_INPUT_MAX8997_HAPTIC)	+= max8997_haptic.o
>  obj-$(CONFIG_INPUT_MC13783_PWRBUTTON)	+= mc13783-pwrbutton.o
>  obj-$(CONFIG_INPUT_MMA8450)		+= mma8450.o
> +obj-$(CONFIG_INPUT_PAJ7620) 		+= paj7620.o
>  obj-$(CONFIG_INPUT_PALMAS_PWRBUTTON)	+= palmas-pwrbutton.o
>  obj-$(CONFIG_INPUT_PCAP)		+= pcap_keys.o

Please rebase onto current input/next (CONFIG_INPUT_PCAP has been
removed, so this does not apply cleanly). Also drop the stray space
before the tabs.

...
> +static int paj7620_init(struct paj7620_data *data)
> +{
> +	unsigned int state = 0, dummy;
> +	int error, i;
> +
> +	/* Select Bank 0 and clear sleep registers in case supplies stayed on */
> +	error = regmap_write(data->regmap, PAJ7620_REG_BANK_SEL, 0x01);
> +	if (!error)
> +		regmap_write(data->regmap, PAJ7620_REG_SLEEP_BANK1, 0x00);
> +
> +	error = regmap_write(data->regmap, PAJ7620_REG_BANK_SEL, 0x00);
> +	if (error)
> +		return error;
> +
> +	regmap_write(data->regmap, PAJ7620_REG_SLEEP_BANK0, 0x00);
> +
> +	/* Poll part ID register 0x00 until it returns 0x20 */
> +	for (i = 0; i < 10; i++) {
> +		error = regmap_read(data->regmap, PAJ7620_REG_PART_ID_L, &state);
> +		if (!error && state == PAJ7620_PART_ID_L_VAL)
> +			break;
> +		usleep_range(1000, 2000);
> +	}

There is no stabilization delay after enabling the regulators, so the
initial PAJ7620_REG_BANK_SEL write can fail before the poll loop runs.
Could you add a short delay and use regmap_read_poll_timeout() for the
part ID check?

...
> +static int paj7620_input_open(struct input_dev *idev)
> +{
> +	struct paj7620_data *data = input_get_drvdata(idev);
> +	int error;
> +
> +	error = pm_runtime_resume_and_get(&data->client->dev);
> +	if (error < 0)
> +		return error;
> +
> +	enable_irq(data->client->irq);
> +
> +	return 0;
> +}
> +
> +static void paj7620_input_close(struct input_dev *idev)
> +{
> +	struct paj7620_data *data = input_get_drvdata(idev);
> +
> +	disable_irq(data->client->irq);
> +	pm_runtime_put_sync_suspend(&data->client->dev);
> +}
...
> +static DEFINE_RUNTIME_DEV_PM_OPS(paj7620_pm_ops,
> +				 paj7620_runtime_suspend,
> +				 paj7620_runtime_resume,
> +				 NULL);

I do not think runtime PM is needed without autosuspend, and relying on
it to power and initialize the chip breaks CONFIG_PM=n. Toggle power
directly in open() and close(), and use DEFINE_SIMPLE_DEV_PM_OPS() with
pm_sleep_ptr(), checking input_device_enabled() under idev->mutex and
disabling/enabling the IRQ around power-off/on. Once the IRQ is always
disabled across power transitions, data->lock can be dropped too.

...
> +	error = devm_request_threaded_irq(&client->dev, client->irq,
> +					  NULL, paj7620_irq_thread,
> +					  IRQF_ONESHOT | IRQF_NO_AUTOEN,
> +					  "paj7620", data);
> +	if (error)
> +		return dev_err_probe(&client->dev, error, "Failed to request IRQ\n");
> +
> +	error = devm_pm_runtime_enable(&client->dev);
> +	if (error)
> +		return dev_err_probe(&client->dev, error, "Failed to enable runtime PM\n");
> +
> +	return input_register_device(data->idev);
> +}

Please power the sensor on briefly in probe() to verify the full 16-bit
part ID, 0x7620 across registers 0x00 and 0x01, and then power it back
down before registering the input device instead of deferring all I2C
access to open().

Also, check the return value of input_register_device() and return 0
explicitly.

Thanks.

-- 
Dmitry
