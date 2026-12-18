Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586734;
	b=Z1irsJPPIdoVceDecZLQ7gbHY7/crKjOooND7LfQ9vedZvp2IAkGhuVBc3IJwbuNva2o
	 dADyQuMlKxchpmx0DWBVmGX0bBXYQdzTp47ivmxOU6/BKM89WpRvUip1wG17yYZUaBQIH
	 wrHI+dV6I4Ik3gnVgvraopOg5sr7fF6wb14+4LbU86cf46TubTs2Yk/CHRe0phf7daQWT
	 0XKSgELZXyjHuZYuSuZVY80q3AYDkalEuhQjqIAaKRBEjyUaMp4QY84x4Vv9BYdyoaMRl
	 tkdY/PAWCii6uJcGclA8gb53UwwbJHy0eJrjkaAthPTmgNe3icgJocF5cp8JBuzrncQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
	b=ynwG7+aDnqYNWYk6/3L6A6+D2TQeFTR5v2WNVV6py2wTh8cnCa6BrobEfKr81iCopnR7
	 Rcqsh7T2IwrQVyoIJ2m5hcDutyfZCwCaQ1Fgaa4BQmA6Ne+VhvNnhHD1QGaw9Ttn/Zysq
	 3TUoeTuJWZxxGLvUUxRD45zbDliyC6OVeh9OaM/JFZWHsaQQooBjPadu9oKDIVX9+s6KK
	 M+ngCuBbpl/uRNNzIkJIO2IAcZ+jhnomfhu7Tjjp9kM02FNaOCsb8vqEkL7QRS6aolJq2
	 N8iCy0CyUNAp+go7dNNXr32E5l4Ak6QJVfZAfSyPuQwihMUUvJsjXcRmi5SA9GVQIqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qqdd00rV;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B85E606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B85E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qqdd00rV
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so10220925e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 01:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797586733; x=1798191533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
        b=Qqdd00rVsaXnvySwEiWuk33jiEWXfYU2dJAng8TSUJbcc1pL4WPs1rPxVSZR13tQ+m
         IQ03Gjg82iLOZQdypzn2vz8/infPGMvOUCfT46g1q2pW38t9lQtunYIyUaLgJNQ1oG/f
         vp6Hgn8b1Foju9F9B2pFhicOCZkcaKycWSVOt7hkknasisWRDdCExSDyLcU0bbk1KaKD
         gjYlJE8nYKYGUM0qhHpao3HFhol6toVkBB7LIH04UFmU+i5auYr9HAnoXcHYEsm93CIw
         /Vjrr2tcDxoTthV43zHDo2ayZtQcujasx8yp5jkiTB78XXSWV407HEePh8B5CREW6C/x
         Mb8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797586733; x=1798191533;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5eBLxkJEqt6RQlx/cO2I4dk5Y7916rS0SdiMzGBndpA=;
        b=g5EpQj7OXCWiVBtNHr7HgCowiMLqWccAmJcHrYJ6SvW4dvuzybsgDeW3vwjt5a96kT
         h6WqUArci0mNm8DmzIwHrMfSBCewgYq0uZWXC6rpGd3GrO2ruMU7P1bwrpKYv3XUTmSg
         a6XJ7KSyY1ImHTQPI6G7CzTlUIjw+phGb4RZiHMK4HyXVdnBqv8gkdeXiyuuv/g/vo3o
         IdWjc+jaXX1XrC7rS2BvSv5EUep4H5kOJzMRqcOGMTZLKMHO8Uk7G56+16qQHZVl52JA
         K53oprl9D9aZBtjSzk16rWIVUEDAQYl0Efq2X3HQvJNFGqI4hJnX//fPVraRf8U8glU1
         xlaQ==
X-Forwarded-Encrypted: i=1; AL+hErHv71H8WNwZLRziECI1eRDHsl8gUps49Hk0tI/UOFOiMpUTvIfR4bSKJKe3c1TZu5u65SC5fxHlzlpkMlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtuC6iP+vPTvtD/ecUifoYJx0ERgJveFrtcxZZdIb4a2Mz0+Ar
	/c+PFV6/piq9K8gRmvzohs061b+tSHbIsMbtb9SW48imaa19CaBNSBoBreMbuZXfJFtVO6lb+54
	m/p6O0w4=
X-Gm-Gg: AZFdTZdBDrX++ImjhnyKoYwCi3eWxLIuoiDBKgdO09/0Y8neYCRf6BpxRni1sfM2ECq
	YqeW/L5rHb9onXN6Q1hCVozZ2PFhnHZKeNDecznSBwsPrsYurw3lBvlfKOz0ECOXDGjnAsZopqh
	AW+KtYzXAMUbpAl78xbu2+SVcxtPhV7auW9q5bVDIy8J04D4PrlP8q+E2N7cgnsjfNE3pYFn3LM
	/8bueLDY95ctJ/FdLFr+FBm88A9l6CXV4shbeKxU5Jl28KJg0u7Bu642E6yBIyGFFgR0lx0N0uL
	rsL3y0DnqKYqhV+Q6LmsSSflwFs+3IZF2Ga3RaIqJdwbpAc8mTsx0NAvdWDRTkBe/iNGJnGARp0
	908pkGOtqwVE2+W6DKw3XAPJAE+thwjX7lNodDftsmGwjtjkzY4nkm0MmWbDNF2Pzfn1P7IE314
	KqXp75HgFPRmJt3D7mqZD//lo+bPGY7ss3ybSL1lnFgFjQ/fSOrWPsdzAj9DFNwisw42n5zikqV
	LTUTNbqa0SRMGt/U9VNoH5t9DQJuzOIJN4jPRJ32xf0fH/RhYjY7MTX/Vcifaone7NLpu/wOP+H
	go8Ezl8i6+q08DvYsMm+YjHkMt1A1mjDUXpScujl4B7vCMbDLq7MhWfl+iIj
X-Received: by 2002:a05:600c:83c8:b0:4bd:83a7:2ff4 with SMTP id 5b1f17b1804b1-4bd9e0efe8emr75484255e9.11.1797586732792;
        Fri, 18 Dec 2026 01:38:52 -0800 (PST)
Received: from [10.11.12.111] ([79.115.63.240])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8c775a68sm282535875e9.9.2026.12.18.01.38.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:38:52 -0800 (PST)
Message-ID: <ac7bddf8-e57c-4e2a-a4e5-0d7db5906520@linaro.org>
Date: Fri, 18 Dec 2026 11:38:50 +0200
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
Subject: Re: [PATCH v4 7/7] thermal/drivers/samsung: acpm-tmu: honour low if
 unpolled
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
 <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
Content-Language: en-US
From: Tudor Ambarus <tudor.ambarus@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-7-46402d9fa4d8@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Arm FALL[0] only if low >= 0 and the zone is not polled
> (next.unpolled = !thermal_zone_is_polled(tz)). Store fall_low inside
> struct acpm_tmu_hw_state (-INT_MAX while parked) so the rollback path in
> acpm_tmu_update_thresholds() keeps it synchronized with the programmed
> hysteresis. Keep FALL[0] parked otherwise, which leaves behaviour under
> load unchanged.

With the rollback gone (see my reply to the previous patch), I'd
update sensor->hw from next even when an IPC fails. The core has
already recorded the new window by then, and the IRQ filter should
compare against it: otherwise a failed set_interrupt_enable() after
FALL[0] was armed leaves fall_low at -INT_MAX in the cache, and the
cooling that FALL[0] then reports gets dropped.

> - Earlier next-20261202 draft with counters added: 5 of 5 cool-downs
>   restored the window 1 K below FALL[0], and user-space thresholds gave
>   12-16 TMU interrupts/s while the zone stayed at 44-46 °C (1079 of
>   1090 were dropped FALL[0]), each costing one READ_TEMP.
Correctness beats silence :). It's probably acceptable. An alternative
is to have a driver "soft poll". While unpolled with low >= 0, a delayed
worker calls thermal_zone_device_update() every P ms instead of arming
FALL[0]. Do you think it is worth it?

Cheers,
ta
