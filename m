Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421427;
	b=DAIivLPZN1SYHtPkElcoDnt+GSIrOGe50zTDtiwxdPcdamd2sR7N+ney5HI+zImsMror
	 FlovnThiovoNdZgw8LkZ+DHyvrvHZ+iK3R3EfioIs9ywqnk3gp9PVEdmlW2APdlGowHYC
	 BQg0XeV5wVRcs5+/uqLl5CpZ0yTHlV0MAT+z1B81PaQ+ugj/Y1Pq2LRrgY9JSJD5xUgN1
	 8YVbhiEn2CAqLOOcYR/3WI8Oc2ABmy3xVcQ3vj8JRS8fE48J7hetPuZUCZcob26AuI8Hw
	 /0KM7HEcAX7PgxAC8IyqWySVB5NHibXdOYTG4ORbJxZJ9WfBCgv45aUE8epoIHpr2Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
	b=Uy792yzUYXXpDie9I4iaolOEwThdYDZ0dt5/SE1XIVs0wkQljPPwCdIjWKPtoUDpWrr0
	 iNFUokCS5+rFFDt/XxZ/8ffeOv47isYjrxB974jqHG//Lmcgn0D15DtxYVcMhE+W0Cx7x
	 w/zIoAvEwZiS6CJC0E+81TgDdbgjsVC8jZyRR3WQze5eVEwwB/Na0wlx3s2QUSZG7L4Hb
	 XZcwXkeQtf3pBepFUE5J4thOYDhcu65Gjs6onuh1u5me+1Jb0J6/eDirtI2dzWPc41TAG
	 mqfzUONhHzmyZu7hazZK7YaVBB+QkVFohQ3rZxrV3OrWLmbabQfdqy/XN+ophN7z5dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IdebG6Ml;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F9D606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F9D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IdebG6Ml
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-491846221ffso1323325f8f.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:43:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797421424; x=1798026224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
        b=IdebG6Mljv0NE6DGiZU4h3KZmZIZ4f97B7KCApy6p6M3CPAHA2HSEFobNSJ5tSKDLa
         5nECa5wDTVrt2tRDbqE2jYT61uYLGX9RkHQ2JdEeTFj4eJclnP2WfLI7HacHEw3qwWuU
         bvKy5A8eVtk6nnaFCz4gPMFiptVAAIo8KCDP1P62nz/4sRJdY3KDZAzADEDy+CClbHvF
         sgZK9B65wuuAzby2tUrkjymH/ZHU7vHjwjEZ8rCwu08jpvj1Vg2xgEjx+IolYoZU7Svb
         mMnTfQ/80Qz7+V40dEENaMNfcbWrbN+AcuhrI1RdRWq48sIFB8aWZ3CMcQruzkz39o6N
         wnqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421424; x=1798026224;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nvbXokpkANcw3JYxBu2Rm4lAge8ef8I9FlkzJSb23as=;
        b=m8qWQa4VoKqO/CFeaJRp6UDJFZ0hkCmCts5U6TBme9CTtIQSxECiyusxmfjoYsWp7X
         p1/dxE++ijz4yB4e9P7ZpdwS0Wy8Mw+KjrDipOZCetNfaW2DckQf6gwhWVgbQSp6m/a2
         KBfugwdUkav+fxcWwsg9Dk8u+L7YeNIk2W77A8mrQBRDdRa+aPot/CbYVP6cz+4Ixp0J
         QDudx28EyMIwS8LL9Xf96pXhK6a4dk6VWDL2mnpF5dEF9CYPfuUuIQsncvghfnbbZUhI
         3j/9Vlzbz8vTqNAzqVXNIQFPQwEHAGCUzsaOy8V3MqToVuePtl7bQwqOTiaZ69naasdM
         bBdQ==
X-Forwarded-Encrypted: i=1; AL+hErE8XFXpM2oq5nAeWMqri4HeoblcDr9DB5vM2AXR8t8Ie7e3rfKwq/2Ui/jflpUy4nheKaPbVvGsl7tTsC4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEknLH9+J6M4wwQ9XrGWgHdAgGRhuEXOfczAZN2f/kaDe5/Usys
	XD5E+NTausoLCgBoeUNYC9zFHFOupR2JtYPg3RJjK1BVWS2AsgG+woTAYr19ikQtRW8=
X-Gm-Gg: AZFdTZeQHJgv6Vh5jphFgw7uMGlx+pEt9fvz/HQlGBrLb3NR13kTTsh2H72FtcInxp8
	6Rx+lpuHhIO0BLhkWlLn2dTNfjaXJST2DsQ3JQKqZ3oGE8i6lz3z205equ7ZUFZEo97xZmNvXn5
	+pFDtAQDeVGlN6jYlVVV194Kf/JMWVQgyympjUzuYPfvnXb9Ucr22MoStVelj90xQ9FmSfyvBF4
	SQDaCvV9MP++7eZedjHSR8u384K258R8NIL1E+rY3jjq8fUp4d+TLfsmYsX83WMRm88/3E6PCaa
	KGGELsUqShzP86+1qeDnEeXWimpH4UUJOi9wbbY/AgWfAZAqD1qu/jwX2mQuOsED7tgAaJQR5IB
	2Q1+YuNTY8d3Pyqrl4QsBCMM0ElPZrRlsNqfYO1hd7ADsXnAoo1t5KFVQ2FrsTbBVkZLc+vgu/b
	sXxsXCQ3IFjV7DwJz0Xi/FftDrpZpRX78aaoumaRfZjdwRybu6NzX+9fgyrjEyGaqFsErrga8L0
	YtLAUvxwHZ9lK341fY5X67hOi2GZjy4QeFAZ0CtsQGkZL4Hm0bN1vO1EjHmiFN/hG4Z57ETh+4j
	E6vUHaf7wpX1eaS+lpVsXCShsQjc3uToQ5ncZOV5iKHkdpswM/QnlMMxrZKb7efrc0qDqHAyBd9
	vLO/F
X-Received: by 2002:a05:6000:4b1a:b0:4a6:d298:8328 with SMTP id ffacd0b85a97d-4ea5cea91a0mr4767218f8f.54.1797421424333;
        Wed, 16 Dec 2026 03:43:44 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41cf49sm4626922f8f.43.2026.12.16.03.43.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:43:43 -0800 (PST)
Message-ID: <e2b7bf5b-1abe-4625-a574-c2dd7e51df40@linaro.org>
Date: Wed, 16 Dec 2026 13:43:41 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
To: =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>,
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>,
 Juan Yescas <jyescas@google.com>, kernel-team@android.com,
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

 
> -static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
> +static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)

nit: now that it returns the bits, acpm_tmu_get_and_clear_pending_irq()
would say so


>  {
>  	struct acpm_tmu_priv *priv = sensor->priv;
>  	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
>  	unsigned long mask = sensor->group->mask;
> -	bool pending_irq = false;
> +	u32 pending = 0;
>  	int i, ret;
>  	u32 val;
>  
> @@ -433,16 +433,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>  	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
>  		ret = regmap_field_read(priv->regmap_fields[i], &val);
>  		if (ret)
> -			return false;
> +			return 0;
>  
> -		if (val) {
> -			pending_irq = true;
> -			break;
> -		}
> +		pending |= val;
>  	}
>  
> -	if (!pending_irq)
> -		return false;
> +	if (!pending)
> +		return 0;
>  
>  	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
>  				sensor->group->id);
> @@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
>  		dev_err_ratelimited(priv->dev,
>  				    "Sensor %u: failed to clear IRQ (%d)\n",
>  				    sensor->group->id, ret);
> -		return false;
> +		return 0;

nit: if the clear fails, the bits are still pending, but returning 0
makes the handler return IRQ_NONE. The level IRQ refires and retries,
which is fine for a one-off failure, but repeated failures get the
line disabled as spurious.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
