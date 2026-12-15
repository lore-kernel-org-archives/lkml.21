Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340757;
	b=CSTc8wH5YYyGJM82kFLtMdWBWZlgjOo/f9njvfalwrH+6U6+OOWZqTM2DvBNlV34w3Iz
	 rgGKDwYqVhc15VHER+yhpaoV37BnFHktLwgC3m3Ez7UszYfPpxam7jgOQophw/eGKia2F
	 PpkQ/DIfepztGBpB8HorVoNgRi0FZOqkHehA3EmLUdhfI+ds5OzHFfUvQHoBFkvd7zWr4
	 SU4E+dAoaz1h8rrs8f7QukkR3Rx/iW0I1ZntqR3aU8yaM2dveROQtJtZlnAFME4hvZDXJ
	 J4VsUAivEnCHHpJFSA9qWfnZuYwXJyagHU4ztAdR88sXXkc/vc7yEM6N0cP9PojRqww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
	b=fS9HlLEVwegP5mJNb2VJ2tflSzFgmflpgwoOQSQPTY/dODIY5WK9+7G+lkgsA/kvI/J1
	 U9FsZs1UsE2/s+W00L6zNe76r68omI7NTyNI22J2X9BI6ULqTrxz9Da4ps18Ju/co/IDS
	 tJA3H4f8U2Cxptj2thEq4hd2dojR5vuRZEuOA2ArC14ibCWzhVjjCWExZgnREJROzIsVx
	 kjS1OuK2L58mMFyJyNKiYCTLE9o4KlZTrL/fS5PFhs2dZQbF9z8LsCMv9bRlMeyKqyd0b
	 r5IbBDzLbiRsXAkW7fTGEHVGWrUBauRuHcKPnkv1/SuUEmzLgEIG36T2UakcAJOBbRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zS06TX3o;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B69606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B69606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zS06TX3o
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55435ba668so137081866b.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797340755; x=1797945555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
        b=zS06TX3odpz7jrvpI905ndLgmadd0xhgpH1HyASSKmJ3J3vs6nOqhL+sWU7nhb0wjy
         S7kLZzK31UZt68SknhThm3TYj6hKk7J3nTUo3/VbSlnA1uo+FX6iADJYuhG4EN3Tn7Nb
         KYiQb/JfyjincnqO+S0pC7YIkOGvkGcZcF8U+wiu7dukwjtaQLOm9/c0Vuj7DbhGw4J7
         z3A6YESBh6ksntr6/M5JBwLH/nub76Ut4IYTEmheVRqreSIHLp2L30TV7cBvZcahxT8p
         colZ5NRFqCPmAnY2BFS7nVknoQrm+P/ksDEdSeP0Ji2QdKcPFSOX3MyfmdF86snw32E4
         febw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340755; x=1797945555;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EQZu/oVl2bRLQjODfhErZyKCvikGdCyXAzDuBmUN8bs=;
        b=qp/PUKluGzKLinnBr9ZjNZnnWDoIBtWAKeiQnbiCRFticmM/iocgb3igVje6ROKJ0m
         sxFgibjvuhnNMb245oh/on45Hx33PnQrWN19wmLSRnoBLhRekJs0RkxjYU92OtgayxYy
         ft6gkb2PXMpCB7g93nLHbeyqzKRKjjfEikCLYql637wMTCOXmnU/wap8KLzFzqRi82Mr
         NDEIcRta2y2vWR4c0EuDGYzGeZfYINY37/8k7PNN6v3ad4G0sjMyUuBxLFi4VN79WRo6
         gmemeYow6Q9x1cptjzAk33XO2e3x7jctF5TFStCkWEEo9YTzCr21ppU5dtTMe+x+wYX8
         ewbw==
X-Forwarded-Encrypted: i=1; AL+hErEmAyIcFEaBQHYl4gMIZ1TTJQtssNKdOL3u8t1SyRryZy8qt+8ZA4ZWgAVnOKL+4vSktTgLLh6AmGYzylk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtfp+nb66pwfwuJ4bNSvUN8VIvdoUcB3hI6hs32WR8p540VpNe
	GpWZ2zxKnSG0tCULJ/1TxTCss9S2On7DkWq8szwrGftnPiDNTdpT2xdAWUCjMK4xZmY=
X-Gm-Gg: AZFdTZcJ7m/E2cGSX8Nu9DbwESrb9RiPVnZ/yrcDjNxUDbb3VxYMarRGOG/aFSYMqXH
	BvmIy0j9+HEtNgy8EEPQB/hxFZ7zdU84ya6KFqz1Dkw2W7/FgnHQnCAd6zl1Max2zAqASVhH4fJ
	iy/P8sbsueV0KGoZ9cG5C1/miNwEyuRkzAOCCInpnbLFkN0Ci8vitKBCpuppEOqLTX03NroWXzI
	6r/s1ICCDHoYw2SNKizQgIrBDhJ9H4EOi3Qu/ZDjckxjBosX1SqiSaa/TeDOIExoGq0aCm7mmUx
	hfUxAlPQLoM5sKkmlBISXVaKkwXxJ7SLJQLQ8VyYGPwexHzTp0ohRqjqRXUENopn2t2g4DbQ7dl
	bcg6GjzHkG1KyPX6OQO4xHMbGenT7yslHwmxcFuRbCO6invuIfKaZ7+YxcxNebENZzod2JzHQI1
	40eNjrzE5+usuG8xsLZZL7f4Yo/tqPW5NWX383N+/ct0/mVFvAZn18ep6p2HJtbqAOHsBNDdj6b
	k8A4UDuA4jF0L8W4pqSS0KzHOUn5fEa/BwmbBuUF4QV2bNlSNuiD2BFrZ6kGTelxF6p4mtjO/tl
	AJM/u7J8szRxX/kKRgscUhBNidmp8BDS1tcCDJg=
X-Received: by 2002:a17:906:f51d:b0:c55:c7ee:93a2 with SMTP id a640c23a62f3a-c564b2a4bf9mr194353266b.24.1797340755292;
        Tue, 15 Dec 2026 05:19:15 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fdf5sm3776142f8f.3.2026.12.15.05.19.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:19:15 -0800 (PST)
Message-ID: <aa3757dd-5c23-4da5-b30c-154218c9115c@linaro.org>
Date: Tue, 15 Dec 2026 15:19:13 +0200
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
Subject: Re: [PATCH v4 1/7] arm64: dts: exynos: gs101: tune CPU thermal zones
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
 <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-1-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

The patch shall go via the Samsung tree:

Reviewed-by: Tudor Ambarus <tudor.ambarus@linaro.org>

