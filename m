Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607307;
	b=IPOj3/ggZkh/uoGFuWaPycpOeJ/SXymlgdrOyaDEOu3nSUwTUhYwMvNQ67Ia6GSquBwh
	 GvkM50WY4UKghGr+VuUQXFdNZicaYysLxaDpP5wYmfBrBsukOwD+7S6WkOrplywsiincT
	 OFFidVC71+k5R8qC2em8ug97SAVdoSKKlnNfDrRs/tZSMdLO5xrrfZZOG4D8o3BEWjoYL
	 7CZcrT/Yn9NVtjIUgUOGHc76iWhJVurSbVmAC7MDQh+EqUSNeto1tk4wz1TbyvWDTbPhA
	 6NdCQqPKeflE79mM515Zj0dgoP6TsswmftrV39q0J4Z3SrjFWBHdAZuDBbV7HXfIb9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=;
	b=xkVfEnEgpeozsX6B2qW7f+v4KnRGn+yzlDXsZ3tyG5sHWLQiHMkL04W/NyG+7BcMa3FD
	 YRW6xmcVShimzXTy/fXnfYyP/tcuwU48O1fqyOsNADwBOntpK4cJp422sN1Gl9iYG/n6G
	 AEqypqrroIcd0wLBuYrBsHTV6ZKxq/y3f0V9EMF6SjabvKrMY0qRnch3AuoOlYv6r6FWS
	 T/bgxqouHnNy0phN6ZUPqo0KpgTG5GB4bGu3TL5ZP3CwlEQLJrvK7KrWIGXPTaIFMGO7U
	 bDYD2Xl6CfNG3vZXCT5thsLxqMp80ArhaKGhENUR1BBFEmiXcAF+jGOG9plgA/rDaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FfpVWyZx;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD902606A698
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD902606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FfpVWyZx
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so18037185e9.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797607305; x=1798212105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=;
        b=FfpVWyZx9GdvFYRHo0ra6t+1wzEFdqekUh+X9a6K9PMJBJzZjiv0zm6oZ4LbBCZwwf
         TkiLL1WpJDyJUIAqcevW2XG61jA8t24PNOS4rAklgvMtsixIHJgzbUNmRloY/WPNNzXB
         paohWp27VsBE1K9aF7/M4ymAUg9vghcHfBzM4Q9+fC+uh5Pe7tsYA4YDb3kicFwuCz8p
         RE7unmmFVuxKL8/qPvgdeyt02y8l/EJMS2hzi54gwu8dmb6reF7ufsO4x7bpHyo61eaZ
         jAvSToiU9n2kyUW1xXaP1zar4kIInGPM2Qde+eV0JCFkcVZh0y/+R9lAIekZ3dljVzpW
         46kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607305; x=1798212105;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pC66qeZrV4iAXVnLl6tZAI8Gka33YH1Q56onGp1UP7s=;
        b=VYFA6EmqDtTmEUbDcBAiumGR4dWesbuRJ1d5jOcUzIZQOHc7I2qxBMomv4lzZmfzU0
         6J+DDTG1R4Zq8WE4fhaMHsvwb/YfFUnTr+SNi5vGn3BvVR0dghIqN5H8TSLiyzQqamyn
         E0tSvesQr30kD2Po5T3XKeXI3zAb+N2lIbdphoIN8QdCrglj/2sQkpFpVYzIakSyAod/
         mJdiaN17IMqAYB0ljnoUtKqbm777wTU1Za1RrPOB+cAgxLkRGsbN5oo24Mstj+TIjfSm
         NqADsSpfGEhv9HjdMb1plzcq+l25ixF8BlIFGu6iwQF6AB4tM/OyhvlWoNAWLJ2HNQNi
         fcCQ==
X-Forwarded-Encrypted: i=1; AL+hErHilzZeIqWRLf8qlI2D7pHVCQOhWKl/kKTxEzFb8jW3m4BRQLsAMFkThv/mPHjBlVZAZdFi3jTWuHHaPE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVGkg6RYN+RWywWdgmWdvVBqtsSo3JPp5NvmRHYl05aqEU0aQk
	s360C2o1bX/v/TKT5/thF5E395OwmQiseQwYjLfHJIYBeYsi1+2a3ARZ64FRzQjC2dg=
X-Gm-Gg: AZFdTZeP/Ifk97exquKjwBO8CxeEgf00/C59U0mEb9VVB6AgOebjRHc3Fy3tdXIPyAa
	Mp2SZR9iw2ekn4tcP5/Y/la5JLoxkELBT3aBc8+OM9l4s95GOZtNClrLDHvyBqf7WwFw0yVM/F8
	/aEJyzIoA88goq8wrpz39g2wHuClTV9aBIQ/APxq+XKjoQ/Gyz0wYcc1vFP8nGphIrm9IzA91Fy
	+KWAD54pbEZSatVbrBXRHmZO0zaXH/3EdOg9G4dxsd9xcnngASHhix43MNT/QstKxMl52BmnSnJ
	DduBYnRFIvMZH5ZxNHi/5TjNuHX4JPSoH8f51GE/K5nzy/iH4yfXJMSOqsn+NCaEw9ZWXoq1miX
	5ifdgMsD0NcfAq/hARQYmohxhYJCYKFFvDZp63JUVWD7BZvLKT/p1czpmcUZpNL2+clB/uvPD1l
	94GN0AGfL/fRuxzWo5+XuhNyBA8mK+YE+Yd7/BH/jefRpQeMLLgqj/O8JI4GqPz3l98LTaggE7Z
	dpeDRV8Rq7WhVlUYEqvGA7EIeXj0K81tizsVlHmZDLiaFiGwQcpMCecaZxiUXsWR2R+qqwNDPxc
	Dg8NiPFqQNRabzd9LcuwWNvcXHe/gBv/uQT7X7ABOp6x4bUsjfwiTtNBxbhd
X-Received: by 2002:a05:600c:e551:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd9e0dabf2mr79732975e9.28.1797607305138;
        Fri, 18 Dec 2026 07:21:45 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm1731265e9.3.2026.12.18.07.21.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 07:21:44 -0800 (PST)
Message-ID: <6528ab06-81d4-4970-863c-726b53faaa63@linaro.org>
Date: Fri, 18 Dec 2026 17:21:42 +0200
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
Subject: Re: [PATCH v4 6/7] thermal/drivers/samsung: acpm-tmu: fix IRQ storm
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
 <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
 <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
 <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <0d7109ec56bbbdf465c28b032f89f11e22de96a3.camel@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On 12/18/26 3:57 PM, André Draszik wrote:
> I'd like to keep patch 7 simple with FALL[0] armed for v5.

sounds good.
