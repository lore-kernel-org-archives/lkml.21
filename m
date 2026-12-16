Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419820;
	b=REpKO/3KhLe8Sw3fy7CNclpqcm4n3eMT/GTSqyd94hKxmVOwoYyKgM7cP5NsovXKFCRb
	 iLzm9Y09/QrLwR5hr1k5QgTQCWHWNyFljIYgzMB74P7cd3sq8IL9qkKa9CIiEfxYJIetE
	 bs43xh67TPgx36zTwf1eOHgsHUm6wYgC1OHbV2zn0bC8LCOyhpHXzFx8MV/vpYtEYPwq4
	 kxFKrxqpSNz+Hj+wDjOrKT1Tc1TUy8AxyJs/v1GRgNJwxtLTn3scfqcIt54MOBDhVuebU
	 zsT842WeQeHYW8sUIcDVzj5kqQn/aAnrhX+XlLOXuShPZGIu8NYc8k3UCJBqZZKpVXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
	b=GT7hrnzl8tu+sEI2psvtSpF3mQuAh/eseqYIpxuafKcV1Kqvh6H1lTHoMfh1qjwTr9Ag
	 PzYYZlS3441o6L9fOl7DmfWR40SpA0G1dIlc5tfFuT4sLAWPM6tuHeVr2h+mAgTm5cgQ/
	 lU6efTyg6RIvXqFIWv/+sIdnAaC3oze3U8rlCbcEfh3w90C+3lKiwkzT2r0uDCPmvlXtQ
	 DLr+czHD3uj51wP0vjx9sNAECvCpRp7sb+oSRnVBgsqbpHigeh+G//5vHBrddcEn7f9Rb
	 AUhySF34PxtRGOek1PZm2Qs+EB7Ncf1RyOmeDyQl/ga5Yj+aQbCrVgI/s6roxiGEpng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="yYtH/kfS";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F3A606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F3A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yYtH/kfS
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so18485575e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797419819; x=1798024619; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
        b=yYtH/kfS9vNVgT6yqJpoHG5CjAqM7X7SH4zca9RUz2JgKiAd+zBTQe2C7zirwQGvio
         UC7hYo7Fp6Zqhw1XBQ+Wmy42400m+tfpEsiRBxv//avDveMyAvcp+v0PiSMPMP4BGePf
         hPRARBKg7pEwqXR/Np++fMAuJZ/MVsJkVXbYnRQJWCd7ByG1PxMwf9CfEQObyu4TPPih
         JYRGICY7G7hopFvqPnwMewK/L/bjSZiAxCpqOsPww1fVlpHh0Jg5a9zRNiKCAWagDhRL
         jK0NYFpTy2UlEw9r1f1JYwYf8QPikk30Fvpz6fOPwqVM4KbDKXH/UQEAJlmumwtOVoxP
         IoYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419819; x=1798024619;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCYBuo9dfKD9FKTTmsDOgDa5NmMqpHQYnSVGfFvhsEw=;
        b=V7DBoCCt3/9gM7yVMsmmO5NsC3RDblZio42CQ38hd+SCp+ATfuQV5NKCBawaaJL0Nx
         S0TPPmprYxLWDbYBOsW9dHGGf1SjBXyI6sTqEFE7mWtFulYOcUNm+tttRjvqb/zThL3Y
         cCCYqz/AX47dhZWOgNHhlly+uaeS+POpZ/wTpqJZ+w3WwQ+CjpC6JxSKIKOdeAF6x4Ez
         xjxp7uQOKTq4V/xQ3I/okrkm0gBS6e4QyAzut+MR4oo+SUoVKEkwFIb2FyxC2jSb6+jU
         WIhvgA2RQ/tRz3RiHF/JUTZ7aDhAE3zxZrSkXwmF4b1/3brvkTZSsDw2nHZet5JHIgOi
         HyVw==
X-Forwarded-Encrypted: i=1; AL+hErHJpWPKTTK9nh2vY39x34iErU8MRX2u0eLuL4WVRxof1RgYBLYJZIUH8bKtJ0nz4RI6nnBITrZqo/rTXdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSju8VQeN+rBV+6UWZ4snZA2KZK5iUCB3wBPMYAqih2EgqLZTY
	2OqnY00/OTygUoUv7YyVy7fO6EiqGP0u6020seDSfsZQziVG22mQV0C4xNSWbiJpA5U=
X-Gm-Gg: AZFdTZdhRUrFWeT8yuIvrPfGBlleZgy2yp2pWVsEt35viLiU8OOROEXCEns1BhPh0Lo
	ER7qg+fHWOcw/tKRMMpkSAKyaGolvR9ZfLheX2xF8uxui78zK6zimwOh+MNvG0p5vaeV7sA5Vnj
	Ah+LGmG6xpROkUCZSpKbN9x2nG/sXtakgNR41e3DgsYqugBUSkWY4q10CQWjnQDmgB7IVopUDcV
	F5BRP/JNirrVu0hAvZlHQ2Rc+EOd/i5rhBLD/CqTVVzrmxGYXNOZ1azIKRot8mPz/AhKmx90hct
	93RfBGL5vHTHTCL2SgFh6wf/sRd+Le2KULZ0EM2Eo1jRaCUY+iqvls6mVhBHV6s1IGJiO6DxCvO
	eSsmkduN149SVBOwCH5wZ4iiySw8YNdDT67r9KSM4CukMxPWKki79YrlNji+Ath/KHASqKJO3Zj
	uXedvvGAVXchdVJd7hN37T76ZP67HLScsX5IPwpwPA1u285acXkbXvsijftnLRaX48zO+a4jnR7
	F4usCPfAKwYZM8ftYF+6llxODlknRlvVaD152kFlkSVuVINe0q8dPRn3dAhiTg+aqVrcMBjGUtL
	Lbeui+bNeFwlrycGuzBt6QZQwLbQf6JOQJf+uUPBu0UR1dRibfBY6XLGGGwQ
X-Received: by 2002:a05:600c:628c:b0:4bb:aa4f:c01d with SMTP id 5b1f17b1804b1-4bd9348e6b8mr36546535e9.1.1797419818630;
        Wed, 16 Dec 2026 03:16:58 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8911sm108700965e9.4.2026.12.16.03.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:16:58 -0800 (PST)
Message-ID: <5cd93d0d-4d3f-4ece-be36-63a83aa4883c@linaro.org>
Date: Wed, 16 Dec 2026 13:16:54 +0200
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
Subject: Re: [PATCH v4 4/7] thermal/drivers/samsung: acpm-tmu: add
 .get_trend()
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
 linux-kernel@vger.kernel.org, stable+noautosel@kernel.org
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
 <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-4-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit


> +	bool enabled;

nit: unrelated change

>  struct acpm_tmu_priv {
> @@ -230,6 +231,30 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
>  		return ret;
>  
>  	*temp = acpm_temp * MILLIDEGREE_PER_DEGREE;
> +	sensor->temp = *temp;
> +
> +	return 0;
> +}
> +
> +static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
> +			      const struct thermal_trip *trip,
> +			      enum thermal_trend *trend)
> +{
> +	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
> +
> +	if (sensor->temp == THERMAL_TEMP_INVALID)
> +		return -EINVAL;
nit: the THERMAL_TEMP_INVALID check can't trigger, since step_wise only
runs after a successful .get_temp() in the same tz->lock section. Fine
to keep as a guard.

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>
