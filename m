Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797209681;
	b=XQKuqcV58HEFP7D1IesaFo2vtzI6G3jWQzRGoSausBBBKVC6o8Djqzv63reGYZix+OrH
	 URazrDMFWK/rkCKbeE1hvmFD4yPw3q4xEaWZv/AVHhpihIpTBW3K1CcuH9S4WbEI0thvY
	 DtyVo80eqFkEeUmm15+HHz80YLKNNfMOI3UncGHWeI0GK4QPfslA9VbgykGJyi/YaPa0v
	 DM+2SbDjrdhndCIm45H8M5siB9beRYl0uGzDzA8puBYokMoVKSsLkXSN7Sn8P1UgYOkLw
	 DGVpzozN2qxvAMtBEmHJOSAf32riJiRBhPZarVnCGtRpje3x/U2n4nSheFPohCf6FmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797209681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=lCWjogQ8mEd9nLnyHXrEO7blejCo79cFmCrRlVILGhI=;
	b=BvyAz9M6AkJcKsiPx+hNSCUlTdbZ0Fq8u/rGR+DPKbmfxsCr7R08EBohYhrdLq57nDxD
	 FMgbtIxc1/BYhXeTD/OxPJKcJmxAHnK0M3xTA4BO4o9H+P0/zvTWkQ1XMLzbjhGqvH5lP
	 ywkn5zca5uZ7s52HGbwzvg0KbUrHNoanJwqR4Dv+NU+aZSHvUYAeyH5WUuRIlqxf4Puv/
	 VtT1z9yaaX+y+0jwX2YqTitI67kle8OqG2FgEpkxqf1GAt+bOkHOIAEZQJ9cmklw8Xsu6
	 04TBrbeG62xdYqF6WubI2N7RBkmbhF4xKDxQxwLfWDyA3x6SBbZqhfnXmLwk1rftB/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFvoV+F6;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7571606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7571606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RFvoV+F6
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38747f42472so4357410eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797209680; x=1797814480; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lCWjogQ8mEd9nLnyHXrEO7blejCo79cFmCrRlVILGhI=;
        b=RFvoV+F630lhcfINkLUCDvU1pX+UD4vpCHEVbtWJu/D1/jAlDne0uWvOzJ6IYrGomK
         ksPQ/u/iQmZXhmiwehS+s8QItVVJK2+R67lwRyLkhGHwRSxb/PVpa3O4qw6n5Ny5cIHU
         hvpAXeoieWhCnx2+NiBwdEa5NMiXeaBY1RrQmyVbcQ7P8XPDWvvH4NtV39fF1O7Wsxdv
         ooaWIrMGbdVk3lbQlZoI5FhqMIghM8LLnRtHECmTfCQuMfV6xxzNlKhQYtWU+6xh6+Hy
         bMH+fXw1434zKuH8MogzGmswVDiPgFUQzd9eR37uMyVVtEAkYfGEqy+M8pVhQn4+yTjb
         dPtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797209680; x=1797814480;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lCWjogQ8mEd9nLnyHXrEO7blejCo79cFmCrRlVILGhI=;
        b=hlAZiqu9k0v3qKRQmeu76fa41f+AGFbWnHpc2UqnHul3+YqRIKVwFW5kynJ12tVHZf
         8TNeDyZVB3r2JiWSGJWHsovNnjwnoCTox+yjlMoZSd34JYAGc0ska4SLtVJu/YnabBMN
         X6/FvMl4pPpKgqphCuLNajEZF7JPHrbt1y9pYQnanvHvbT4/Frx4nIFtjSBSxICl78SO
         J6HhFE7fkkmpppw6SAi2ijv5RLEDGzZROtmXeDzv8wa6+ib8Sd2ImXNSetsroSuuYp3p
         c1j1J4CvAoX0CVDM43MOKsCgDnHT5McopsfGImUIfJlA42AA7N3k+nQTmZXji5onTIQ4
         nETw==
X-Forwarded-Encrypted: i=1; AL+hErEb35O8Haw3MAAih28lod6Y8pXbnppnPQ8QCSboFnxow0QCpLHSETViz5+B3n2QBJ0cFo+FKFc+jVc2H2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLfKDV8poNLHVAntMsH1FHN0Tvz5GCdJEX4Nh9FNiqEmrzvqzo
	Q5Cz72soFQVF2EkGz7t57v8u50XXEHVugPcrMqKS/oQ45JN+bnKK6Y5e
X-Gm-Gg: AZFdTZd6P6Hsky2LkFI80SFxuVXnBnGVYO2FBCj20C15zhe8rEpYLE0ycP9LOhXEOzH
	oafDAn6/qGKpP1xQouY724P2zKQxKEYztCThKoK2W1/7Ci8iWfaDrdSL6fKILFBrRdiNe/MqJEb
	VGemT2PcIC1AHuTLzZrGoD+QA543iwAknP8u7PMXvrEp3GFELrkj+4CpJPH/hckJs2dPhh46vJc
	+UFveNUox0BshClcugmGXI2ha/RY/AY+WCiKVKZTUe4KsNPFqihSNeIO9LKjQxpFvtCAnK8wN2W
	liI3BdtSzSAVixeLK5tR15g0WXrHkeDhoQVITGB9rMkmZdkB2+zk961LLqjMWijUXLGieVwFjg6
	9vLHCZ1F2jGbvhe3G+5sTzVPXQgdqAb0SAm8fCEbWwfj1GvF3SAAXZmZRTDsVns0beytmUdMuKx
	MPXMqLElUpGGC7ChprJZKLrYs8jZY+Av3TsCKfDMc5QcxGv06lG6rU6D7rlWpDGg/caNG1RBOpB
	v55LJVz+X5wBUCpxkMiOWiNQ4yVJPlkoHXKbcv9ot7LMfB+XZ1dvqZxBhR9GPpTgXegO4AHJxw8
	lqlCZls+shlqruO7pnYMzereIksAc9B2xJXgUsbspBypn36ydU+/5fXonCmccSiPSEoGBoC43ce
	rklYEJSxFO/rn6Q==
X-Received: by 2002:a05:7301:380b:b0:386:b0ea:327d with SMTP id 5a478bee46e88-389fc8044bbmr4904295eec.5.1797209679713;
        Sun, 13 Dec 2026 16:54:39 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:e33:288b:2849:11bf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7702c4asm21621104eec.22.2026.12.13.16.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 16:54:38 -0800 (PST)
Date: Sun, 13 Dec 2026 16:54:37 -0800
Message-ID: <64c9a25dcb18fd32d0172ac1172abf47@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Pufan Jin <cyan2254650260@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Linus Walleij <linusw@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/6] gpiolib / reset: resolve GPIO references via gpiolib
In-Reply-To: <20261213185656.204894-1-cyan2254650260@gmail.com>
References: <20261213185656.204894-1-cyan2254650260@gmail.com>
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

Hi Pufan,

On Mon, Dec 14, 2026 at 02:56:50AM +0800, Pufan Jin wrote:
> This series moves fwnode GPIO reference parsing and translation for
> reset-gpios into gpiolib:
>
> - Patch 1 adds gpio_device_find_by_reference() for OF and software
>   nodes, parsing the first GPIO reference in a named property on the
>   consumer fwnode and translating its arguments and flags in gpiolib.
> - Patch 2 makes swnode_find_gpio() prefer a consumer's parent
>   gpio_device when its fwnode matches, so multi-bank controllers sharing
>   one fwnode resolve the bank selected by of_xlate().

Moving the reference parsing and translation into gpiolib makes sense,
but I am not keen on Patch 2. Using consumer->parent in
swnode_find_gpio() to pick the bank only works for reset-gpio because
the auxiliary device happens to be parented directly to the gpio_device.
Any regular consumer on its own bus referencing a multi-bank controller
via a software node still hits bank 0, and the same
PROPERTY_ENTRY_GPIO() resolves to different lines depending on the
consumer's parent.

Instead, I think we should teach gpiolib-swnode to parse 3-cell
references (bank, offset, flags) alongside the current 2-cell form, and
denote separate banks with an explicit bank ID on gpio_chip/gpio_device.
Since software_node_ref_args already stores ref->nargs, letting
drivers/base/swnode.c return the stored argument count allows
gpiolib-swnode to tell 2-cell and 3-cell references apart without
relying on DT "#gpio-cells", which can be 3 on single-bank controllers
or 2 on multi-bank ones.

Unlike the one-way of_node_instance_match() callback, a stored bank ID
works in both directions. swnode_find_gpio() can match the bank directly
for any consumer and still defer if that bank has not registered yet.
Callers that already hold a gpio_device, such as drivers/reset/core.c or
soc_button_array.c, can emit the right 2-cell or 3-cell reference
without relying on consumer->parent. It would also let gpiolib-shared.c
distinguish identical chip-relative offsets across banks sharing one
fwnode, and simplify of_gpio_threecell_xlate() and
gpiochip_irq_select().

What do you and Bartosz think?

Thanks.

-- 
Dmitry
