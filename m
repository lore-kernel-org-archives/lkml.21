Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851256;
	b=msnlAlLCb2DxX12DOSgGXKF0rND7/C7YhRF0+fUMrPGJmbxYteujGpcmFkqRLu6qsT9L
	 iz53kjSzX6LxozPoRrjux6QzyQ0bpZTKUuKkhVWUgvFyUDhPYUZJRKf4Efzv9p1j+YbFN
	 1I3XXwyIYeQEUmW0YRONOPr2d8RMjIqQUNOwiInvdofwI6Rk88p4IjpvpR7aRWNOhh3xw
	 Ug6bDEWy7NM0lxARbvbwgythcg5uk0QM2FkCFzsBuxKkKJBB8JPy6/xVUH76M0SRqvlGZ
	 X/akSmsaUo6mVUIFEv4LgNC+c3/EFm9tBYqzTH1ZEssD4rIifGFfXcgGjmZr5xyKIig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=e+KinlLS8cm8RayWQ1PXudhfsKFiY6ZFm17SDaUtQzQ=;
	b=uL3ZvaKILIchAQLQxRzZ920k/XM+5WHpy68ycBW8g6sPwoqqxVlXGYxqT3ACs3NHpGlJ
	 bJKmkYNxtOtE4cB+4z/XDP/o9wL8NzCbreBZwsKLRGR1QQGiibEu7JxQ2Kfq0GpbCvTN0
	 ZZaBaOTbRlLj01onNEecYdytbbRIBBDMfDKweO7B8dJfavBkMliTh5zvobPWkkJ1cHNuw
	 oXTgZVgK6xi3KbKMdJ7/btiI0DxNlWJQlAAZ3DXieKTYadGf8wkmk2gIKb0/bG6bwhB0w
	 1EuGpOf9UteFVrdOcP372x8u47+LGDXyVzAFk4tk0eeohhe7ipezsmhyBfdlEQHFwgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g5jwWkcP;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29FD606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29FD606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=g5jwWkcP
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so8329795e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797851254; x=1798456054; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e+KinlLS8cm8RayWQ1PXudhfsKFiY6ZFm17SDaUtQzQ=;
        b=g5jwWkcPII+csfERJ8XrItdsZZDK+4if8pNA+enMDbk4Cv29PXMekPrSSyMF9p5ARJ
         7lV7ELs7aG88fwro0klg11nt0SbVzpXSXea6JUYtozjUAXTEYBGHgH/wggprFTS0PAFs
         UHdY2xCnfsUxQK1sLCFOciC2i1nLrk19ctVAeBIaBZRlM+5Sa4H3O59Z25aOKgCqJzZs
         iB7PMCGIDl8RIuyVUnTBVRUV4hNJ7s7A8yqOVHJKo8WfEwMePyZgo3wqeVb8FzA+A/Nz
         EoP0VC/9zy1JT4affhutsM0fpZWuvD5PBhtvz0rN65hYwh4g9++j33+SgT+Xto9e2qvQ
         mFtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851254; x=1798456054;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e+KinlLS8cm8RayWQ1PXudhfsKFiY6ZFm17SDaUtQzQ=;
        b=kUyjWH2GkQ8SW6UiRUZfJHj72PuVMwT81LB9vGfnG1do0By1DzR2u8jEuXHahGf6u0
         ehcxkGcoKk1JPQR0B2nIIb8Ls5d4INCEP3zDqF/OaathiIBVw/lWOPCVcU+C7GRAMXnf
         cnwTr6M07HSiyoHxRHnGgStV0Ud4kHom5Lma03ErhKC8LkqEA0i6K9TVamoKjiOiw+ZE
         Ttg1kSzHWvSPMBiKVyBnRsv1CYn/4XXTz+iaTab3inssftbVUNZJpwPM+xBE/FtNq/kR
         X5m24l3LIqY5K/TWEKnUZSU1bhlD+rdQEbMdwi6CkRHK1RulzeMnDYdO8OJFcjtdBBXl
         qRWw==
X-Forwarded-Encrypted: i=1; AL+hErG/Xm0eTaiFPEMJunRaU+CCrdH9/L8LLWTjaa8PwrxDh8TkmIKMJ1oKVR+/+gqzcsmGPkd5WGoOqI1uQqk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8xbTDN9HgHf6yLh35roJrSKRDAqKvefqxxgR0fFUJxy/D8KrG
	tiXGjmW2XMyWVzqJH797nzFL8De5M2UQ6lSlhATKTe5Gi7ovZDb8NC6vDLGNuMchjjgipf5ODhA
	xVazxZb4=
X-Gm-Gg: AZFdTZeL1K5YNWk25tDpeX0lxNsx5qqh1lHcN3C+bvBm7rb2pBL8XPs51RcFuP69JlQ
	VUcCxE4naiJ9yJUhxaKwF7KfAigwLaKMiknWG8kCMmMP9P0zZJv2P3BoRbNgpwxLhel2Nd6CCRZ
	TvtQTm+mFYgg9m+Z6kGide0wxdNRZitrJsG3ySyrkqOVz7FfrsFgAQMkCxRLjrzm/uwmPYplTCo
	ya/kpGbt1hboOsPOvZtyLzRO2wYfj8IikQHkBgjGhXvKN+YJlOwUdG9sk923yjSPZbN070SlOQM
	pn9mvCXSx/Rl//r7SxbBZATyhtuFxag9vRQSSNQSRrCGB6aKvF6JYail6zmolLBU4n9j7XqxnLy
	3d/eR8dPkFamprtcWf164nkoZaTHNDKgqc5XqHgMHGsh9cbRQzaVjydA9useN8nul4JcMm0Bl5Z
	VHFEMEDn9KKtDAjiNvlVN+jVuRUkg2vDufbrHap4+uvS61Lmc15+uzgv48Y0lRk7X7KcyxATGvm
	DeIyYpHJLE5Te6Vv0utBoxqGDPGIOlZtSg7poAIh8ULYeMnOxJykwENo31cTGRWyqDoQqE7WJrV
	rrbyeVmjoIXDSmaLKQ+beb+khLDHUvwlNn0ClhOppjehUmwd5kKzRP0=
X-Received: by 2002:a05:600c:8b56:b0:4bd:46dd:e66e with SMTP id 5b1f17b1804b1-4bdb24f090dmr118093955e9.1.1797851254128;
        Mon, 21 Dec 2026 03:07:34 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm206951895e9.11.2026.12.21.03.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:07:33 -0800 (PST)
Message-ID: <154a721e48550437abf7d62ecb7706c161aebfc3.camel@linaro.org>
Subject: Re: [PATCH 5/5] power: supply: max17042_battery: Read the
 temperature from an io-channel
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: emcp@enser.io, Sebastian Reichel <sre@kernel.org>
Cc: Hans de Goede <hansg@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>,
  Marek Szyprowski <m.szyprowski@samsung.com>, Sebastian Krzyszkowiak
 <sebastian.krzyszkowiak@puri.sm>, Purism Kernel Team <kernel@puri.sm>, Rob
 Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Mon, 21 Dec 2026 11:08:20 +0000
In-Reply-To: <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
References: <20261221-b4-max17042-v1-0-90ae61a26cc5@enser.io>
	 <20261221-b4-max17042-v1-5-90ae61a26cc5@enser.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Erik,

On Mon, 2026-12-21 at 07:48 +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
>=20
> When the gauge's CONFIG.TEX bit is set, the gauge does not measure
> temperature, and its Temp register holds whatever the host last wrote.

This is important. With TEX=3D=3D1, it actually relies on the host writing
the temperature regularly. As-is, this leaves a mismatch between the
MAX17042_TEMP and TEMP_ALERT_MIN/MAX registers as this patch only
overrides reads of POWER_SUPPLY_PROP_TEMP and
max17042_get_battery_health().

* The hardware compares MAX17042_TALRT_Th against its internal
  temperature register (MAX17042_TEMP)
  POWER_SUPPLY_PROP_TEMP_ALERT_MIN / MAX are exposed and writable and
  they program MAX17042_TALRT_Th.

* ModelGauge's own internal temperature compensation (TempCo, FullCap,
  RepCap, RepSOC) also relies on the host writing MAX17042_TEMP when
  CONFIG.TEX is set.


Still supporting POWER_SUPPLY_PROP_TEMP_ALERT_MIN/MAX gives a false
sense of safety with the patch as-is.

At least, the commit message should state the limitation. Maybe
a follow-up patch should write the temperature regularly when TEX=3D=3D1.
Something like:

* at probe (and after any POR init, which resets Temp)
* on resume
* on max17042_get_temperature() calls
* on external_power_changed / SoC IRQ
* periodically and more often than AvgTA

Cheers,
Andre'
