Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580046;
	b=xQglZ2Bgg5t8sFd9th3nAi18w7lcUKjEZiCZl1zld8vSInUy1t0nhyqvI6Q6UCmAvbBM
	 LGyktvwxaB6bKYRPrdJ6R1aJPOrwvmLYcRIXliQBqN3dm3MLo0Q3wGiB8GLtlr3yyaMhy
	 qvtIxoXE55M2Jt+GYsebQBMxHEHOF/jHkcGNJzk02ydaZdV6w+EITsYYZiptfO4m+WJWU
	 xuRj4zbx16+p9IBJqOhCf41XVzZdszzw2BbSMp3yiZASbSDZv45+emxuAZqilOMIAs14n
	 phbRgmGzgDakt/oLI3fhUTJlVs8WphA4aRs69mkU7vfgSq8aA/IkUEpl4UCdrxWi+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=;
	b=v/R7Any2yc94LqAzRWj+QuDKhA5tRSWmMBXetCZXiOrbRqXd3DrgBZ3eT/BfvPDhX2lc
	 iKBnnfzIbYpX4lT3NZ+PyVxz5bvVRYXLjR3A6W4zd+9TSAERj9Monfzjog9pMMkFFKK2F
	 wicxoLzHMrJK89V6UQEACWzNTwniS9KjfCCzEhklWs4PBVdykcUBFGMQNIzKf98Y05MTA
	 iPPmbZb4l1WVdJuIYentUDmLsP9rIHV8htAA5r5Xk90dif39yHj50woIwH+Sbp9fk5OoW
	 Ps3QFw0jzj+x8I7UU31SVvPq8nKdE93I4uLvUJWfKyiC8enl/Y5ViatPHPMMKp422NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I7kOeggY;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B95E606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B95E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=I7kOeggY
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1033416f8f.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:47:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797580044; x=1798184844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=;
        b=I7kOeggYonS2vaIJJol4jAuMbu/a1XXKdKpnRKpfkjerCg6gwEHKREW1QTbbRa+IzP
         rQt2rgPN4nGnqYuoNWtXnuXCfVmLztgC1k5Mdzmxg/rQFhtWErDkiV/vAr9hKIaqx6YV
         I5TJY+wfm5MqOQs146XPyEB4lCwxlzt3q1fv8g/bsO1l87voHqleWOuj9rdW4w4v8Rtd
         /5eAeM/gxLvn4uvMpGwAB5kJ7FaQj4aB7bafaPkK7ECwmMbZy4cm76GwkqqhvFw6yQF9
         OJV3UeDZmXkf+8VyMkwTyta6Zv38RLv2jgtgjno7ygmq4xWwbQQsQYL5Xc6V8iLl0rOz
         6+pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580044; x=1798184844;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BI5QetyV0G0rgMFne1EdSRfotPfA05LnhSF8v0ksRKo=;
        b=keghJp8fxtTII/kp/wug2Bv20BklfSVrOdHPokAUdn7VFQzqRxUCUiSXObxWeI3Lv1
         5xaOTIB9Kkgs5JO9vbBmubf8K6VtvSCu0YYe98TNIW8KCPWSnVnXNRTnodToEGQKQy/y
         W5zf6NCYcSnZS1j+4jZl78uKq/p6nSg1FHIvNRWMkstrq4YA+zrMWNbDnScA6QL9PhYY
         WUAoXhD1XNlb5H1JRsPz+0A9NUoE3ccqk0etU1FvTFIJo56C3lRncjWWD+hHUWoUBJc2
         WoVlrsHUvoAVJ345EnCm+7Vc6CwsOLB6WBoMxUR0q4Ot8emqUntr47+12t38q4Wa2EhA
         Wf7g==
X-Forwarded-Encrypted: i=1; AL+hErFjS2hCEDDGo86J/vwbyeOd9DJyd/Vs9GvX2ZE1rkG0zAMxmm2FsekZ6761LjrOsbE2mGSsEPMkWqA2Kws=@vger.kernel.org
X-Gm-Message-State: AB4q+uHztzC8DexySDe8JkQmqw+VzGEJBRIpN2lVLLF4F5qWWEntgUhJ
	nmjmHpz+9xnNG955hlMVM1pwPhUoQxDynvZGESO58lexc480On79Qy7bKcyAEw5IH3k=
X-Gm-Gg: AZFdTZdlb24mZlX8ZkvuADtv/lM70CEcDCCvw1nXUJkHgNzZflJ8Sr0S5OIySJ1l6xR
	Z6Ps/VULn7kxixc7stfAvFHbKDg7BDRWaDrJ181g9O58AWAXul29t+6a6bw40zlxFLEHQRp8BYt
	qEs9Wl6eOGg3s4S/FKT3taZ50ef8ROZAULvxQY+bW7qzQqkOEgT6du1MEKW0KoXXXi+q7yonult
	jlcJN8f1qSetx/63Vlt3qDvJF0m3unl7dtHMs5vWr/m1exRSVVkJhvVWhyOJgG/aI4VFvMCtRXO
	dOZT51UT3zT6T8Tzr13KhEbEWpzwLibuhX9XFKDOi+kvyOqoLyygialfWtdQn2PggsgXnqtXoMq
	nUITBELgLBdqa8yf+GWnGnQlW//+uCs89EKHN+JxE2ZlnSiYKh5fTUSJAqzlttIghmSEeksI9hO
	yO15eqQ/zIpBMECCb25s9eWJqxgR8lvgOqFAEGQybAXiqlKL+595+5au3efeFVvgaxSHeQvqV+g
	iGa3TvPlbbIF0/d58+LM/VQbInNHHJyF9MDF9+LwhbKnQYemgL398H7V9oukvDKTq1+ChD2hW6y
	AnbSax8KTi9CDrt8Eh6uI0XUxio6pHWWqP0yo78HFj4irj+yMKEhVPX9zouu
X-Received: by 2002:a05:6000:4210:b0:4a6:d298:832e with SMTP id ffacd0b85a97d-4ed71b4aafamr1449042f8f.45.1797580044441;
        Thu, 17 Dec 2026 23:47:24 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c6a1sm17971534f8f.23.2026.12.17.23.47.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 23:47:24 -0800 (PST)
Message-ID: <a5645267-475d-4a78-886b-8d4b26f6d6a1@linaro.org>
Date: Fri, 18 Dec 2026 09:47:22 +0200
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
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-6-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> probes colder than ~10 °C is untested). Give slot 7 the hot trip's
> hysteresis, and unused slots 0 K so their falling comparators do not
> wrap to the highest code. The thermal core has no callback for a
> changed hysteresis, so a new hysteresis of the hot trip takes effect
> the next time the thresholds are programmed.

The hysteresis of DT trips is read-only in sysfs (thermal_of only sets
THERMAL_TRIP_FLAG_RW_TEMP), so the last sentence doesn't apply here and
could go. Nit: FALL7 ends up at hot - hyst, the only falling comparator
inside the operating range. That's harmless today (INTEN bit 7 is clear,
and pending doesn't latch for disabled sources), but parking it like
slot 0 (hysteresis[7] = threshold[7]) would make every slot follow the
same rule, and would matter if bit 7 is ever set for THERM_TRIP.

cut

> RISE[0] enabled. If any threshold, hysteresis or interrupt-enable IPC
> fails, roll back via acpm_tmu_restore_hw_state() (clearing INTEN first

I wouldn't do the rollback:
1/ thermal_zone_set_trips returns void, the core does it at best effort.
There's no other driver doing a rollback.
2/ the core has already recorded the new window when .set_trips() fails,
so rolling back to the old one doesn't match the core either. If a
recovery is needed then it is better suited in the thermal core.
3/ firmware IPC failures are exceptional, I doubt retrying would fix
anything.
4/ it is unrelated to the storm, the threshold/inten path was already
partial on IPC failure before this series

I'd drop the rollback, has_hw_state, the INTEN-first ordering and the
threshold/hysteresis copies, and keep the v3 error handling

Cheers,
ta
