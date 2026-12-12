Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087985;
	b=kTIU0cQKjvd2QcxdDNClas8PKHIkd6+4sKM96jkwI6hUTwQKfE6s6ru3U0VA6im33qw3
	 QOsThaVH/U3QV9uWIlahdFKMQ3Qqo4vJlYRJYFpBLLJnrAF5D97F8FRf/7poeZgeyzLFQ
	 cQiFUo8TJTCbvMTegUqeqUa0Ep0GPKAeMF7fEdEiHQs2cjkd46QqR5VJInwLEMcMFZ7x7
	 CGLN/wm1gXoIGpsQ6rgOT98hHSkHb8jQ4/g0AF2J9HETq3irYL1h42hImCyuQYaZfzVzO
	 kRYzZRTRNah+ojF6IiSD5cYhA+tX2HAaxILgnmLN0UyiHAAWaizzFGVAtQmtE5lUQew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087985;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
	b=R6wecmtq49/Xe0R/+T9i4jcHFoh4rJXjU/+GQCtBcWsq/jwRcbnHkY0KtjzdeGrqvFvE
	 X/BL0BMdrpdhiQq6N5ASfmF7Bmn427okryHOv3WFL4zDgl444wgtlvvfFr58xCqHEBwKi
	 Vb/HBTJ6AzdSVZkXG2mttaDJ2+Llpm35YtfKAPuKITUiX+esMWBikjdypZ5mvy7r7X5Ko
	 o41RQ9mAYfzdLR7tWncQLh2CBqtrh4EWVb//SsFlgGuEN3LkiDf5yWHKdZX6QKJ8ivKvH
	 TWaTeC7Siq5B5HRitPttx85KOh77XWGzBHZknI+Ydy05tFzWb4D8KIhIUwvrTREEs3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds7mRzF1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D30CA606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D30CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ds7mRzF1
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67db89857abso2107540d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:06:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087984; cv=none;
        d=google.com; s=arc-20260327;
        b=CbkoNcJiAkfuml95zP60loF9oQqVfyj5G5xPL/8h5cSF4QWShamLl+Ygxsd9luzV94
         dj0aB1U+u0RrhpvOQGJ3TwpNu1LNzQ8cohNO2SOxDZ/q+vqFGnjXwAEYJjgDMFgLagMR
         G7RGgT72CrMM5yjYjMtwK+aXUEEJIU8WpjFMSdGYH4HLdBRurm1DkxVxNaJ0B5IzuIMV
         tudP85SatKa3ppHwlgMST9P2J9LLX1nEizKS3HG3Ff/d4DlhRsCOe1akEvKRLoILDjpb
         YiTnPUA5KhgmJSksaRcn79f5lIEICRXUXi70A8+uFVE0NDEL87v0XbABcWWvqtJEbx9D
         YGDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        fh=txrdn7nc+yK92+IOjQxNq4/W4/1d2jj6c/8Y1GllZTA=;
        b=sOjjnpN0J65xWBHKCQmszqgdyuVtj+Y9yxci615VCnu5KrB688Niu5gyA4i7Z0Abkq
         nZl3vMvqpJH1mdOuYt+M1Bs9gCdtXF5jO1S+n+H9H2GvPJjgmCC0vLD0bH9Bdi+w7ibp
         qbc5wvjIRqYLyazhQco0ouT5p6qJm/rZmHIxsMUE/G8QaFHPj8szh8Pt/T+wQasy5FO6
         1IrtQ8lyRLOitAduuL3gCuUylzl/Lvu0Fi46EkOEJHgGY62QyT36ej7ASz5xauv2ibmq
         CdRWz2jlFfJrVftcFS8cHGFt9l8GuHDKmYPfWlqFJbGwrdswo6MwRu9SfT4XnD0sgDCs
         e/WQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087984; x=1797692784; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        b=Ds7mRzF1rvBQXiJt9IkV0s8BHvZVIKoGgbqSFoFTHJ+347wuK0wqt1xp+bDXjeBLfN
         D64qP7cjXWCKLJqBJi6dIJ4c5OW6GkKrX5rTZBd8XetCsyUwOTiBIZBkbzCp6t49W+CJ
         eOhLOYESxmFOW7XMqpPI0y3DPawJdkFgFoSJ6UtPT+QU8XeWAtiw5J6TrK3Loew7POLn
         ctbRpaeTdskwQN6tMVC52gtjaqSHZhqZlWDAXw8GYGW1VsE57HsYCQU+W3pMC312J3Hy
         oGU7Ac/GoMtbKf6Ipwd1H896vEl1lUM/dkfaoHM5DFbH9Pfcx6krgHXo77o7HG7jThKU
         FgBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087984; x=1797692784;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lu3N/1IVx/CZSk+/CHbTnGdeQJQcT53EVHFJAZrUZQ0=;
        b=khH5oaFq79XQPB6yn7U0FvXxv09OGS2PzXGaUXhramhfHHkeY6Exnix//k+WqaHdcT
         XFNToEk/wzS1xn3JNqHvwPpEJg8o7/szzMAkm5/AWKkav8lHyO46tvWkm4hKge2quRRx
         LqwBfquUPvXfkWiayGxDjtlyYeQ0ifXW1EkHZU6xNz03IoAw0JKQeLVkLhBGBVTZSMwo
         uaYnDm3qwlUFgOn13tzE+H1szYjoijSUqfZ6SmeWmEaQuGSF1xPBY3GWLr9gMzT9XIzc
         scmOS5QxkVvWC+J+8hty/6sJHlv+mvnRJ6HqMZJODYFhX6GyRw65P0tsEdce40hUeBa7
         ccsw==
X-Forwarded-Encrypted: i=1; AL+hErH490VyPxfhRpSKaLDOhVT/VraeeQXWzCoZHJjwaq1O/7Asr9XTlmot6TVVgY1k1f5AnOehf0cm7HoqjPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4T1shZ9OU5diRFiC8P2WpW8VKsf6tBhS19Qbd4/jC+sdkmfuL
	9CuwQ81Aco0vqayAPNw52L64PInO685Kzb6ujiokdqMCJkfux1sCXLJ8DQLVxPKgRyzPjZlosZQ
	tza44qIjez2IAsASMHxXjMQyaMSqc2ZU=
X-Gm-Gg: AZFdTZeMNIKguoqdotXTPR/d5I4O4YWRGal5vvCD6eA0W79revPWy+/hNDQswsNxDWE
	5PUnKejtmnjVwurXS1YMaffwXOlv7DMwqVwYEIrMi72rR2C6o87K8eX0QDAMqMfynrZNzc6GW6+
	CCznLmeDEqJy63Q9UCqMFuZamTHrWtIeRgdLgni2k19FKwxU8fyhKDf0OOwvSuofEGxoDoMd4n1
	tbiy10RoGrqVHQjf9kHEdGD4FBlbJqoRpnE+p2LYpqLlTBaQi9b2z3X6wKmSrr6fyvKI3j3fcUZ
	CpbdbTw9DURbf4O+H2GM49uafqJ1yj2Y9muf/R3JoEcYNqzn6WKjF2IK/IuTg/Aw258NZwF8NPL
	/yiBa5+Hqe4sPLwyYZIc2CeweAgyAsiI+5Kv/CN04vUCq1VtzhAWk/ovzgBIjoIDk700T
X-Received: by 2002:a05:690e:140e:b0:67e:ce69:ad7b with SMTP id
 956f58d0204a3-680644a553cmr461193d50.77.1797087983629; Sat, 12 Dec 2026
 07:06:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-2-83c7d4e04dba@gmail.com> <179685379814.65207.2456386783788588697.b4-review@b4>
In-Reply-To: <179685379814.65207.2456386783788588697.b4-review@b4>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:06:10 +0100
X-Gm-Features: Aa3M54qH8NoJNrXEtRaE9wuovBZKc3avK5-3Dqf6rGw3vIj-bFabgGLqsEcF9iE
Message-ID: <CALcvxfGgeYzXB0hpvrnk83ByoaUBm2cgsS3B_BM9wrLStrdb-w@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] regulator: Add Maxim MAX17135 driver
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 9, 2026 at 11:03 PM Mark Brown <broonie@kernel.org> wrote:
> Please keep the entire comment block C++ so it looks consistent.

Will do, in both drivers.

> > + if (!ddata->vcom_programmed && !ddata->vcom_calibrated) {
> > + dev_err(ddata->dev, "VCOM is not calibrated\n");
> > + return -EINVAL;
>
> Should be -ENODATA (see set_machine_constraints()).

I suggest dropping the calibration check altogether in v3. I reviewed
how tps65185, fp9931 and sy7636a handle VCOM enable: none of them
checks, they enable VCOM with the value the chip holds. The MAX17135
datasheet also describes the factory value as an ordinary preset. The
driver would only warn at probe when DVR holds a default value.

VCOM can then be enabled at a value that the core moved into a
devicetree range, which sashiko flagged on v1. That is the same
behaviour as the other three drivers.

Is that acceptable?

If you prefer to keep the check, I will return -ENODATA.

> This suggests that there should be a dependency on GPIOLIB (with an ||
> COMPILE_TEST for coverage).

Will add.

> The regulator API rule is to leave the hardware untouched unless given
> explicit permission to change it by machine constraints, why are we
> deviating here?

I missed that the core already disables unused regulators. I'll fix
that: v3 drops the write and requests the EN and CEN GPIOs with
GPIOD_ASIS.

> I see that we do not have a register cache or otherwise restore most of
> the state (eg, enable).  This will go badly if the device lost power
> over suspend, we'll have software state out of sync with hardware state.

My proposal for v3:

- Add a register cache.
- Suspend sets the SHUTDOWN bit, as now. Resume reads it back. The chip
  resets the bit to 0 at power-up, so a 0 means the chip lost power.
- After a power loss, resume syncs the cache and enables the rails and
  VCOM again through the normal enable path, with the fault check and
  the wait for POK.
- Without a power loss, resume only clears the SHUTDOWN bit.

Does that cover what you have in mind?

Warm regards,

Michiel
