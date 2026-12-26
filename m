Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291363;
	b=LuhLHHbw54BAFkYSikPiGTjIshAQwqHuQ6LYEsJNV49Aqjz3mXtktcF5fkmeYgD+EkGY
	 Oz3eYExqEBguQS1spM+b9+4kN/3D7lXmqq/O0cf5El/g1CLrkPf8amMzIvsSCBzRyHFhZ
	 ui517tRq2mO+PgP+h1lFF0oVCN9TjSR1DfH49erKCicKaLoOS3T70tHeTS9++gFOr7bmO
	 MZoUU9U4U3UR2t6nUQ8YMn2ls7ebZTslvfQAcP/PhO1LTOr7yBTjzoI8T3ukOfPPzIZCZ
	 q+inrt2X2fXeB10AYlvuVTyLN7d0ETaEayN4WQUrx3UzyZSXT7uxoM67Ecx+bC/78YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291363;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U6HTKqr4gBakz/bJuKVNzi+oCUhQKAtBEgzn45gifCY=;
	b=DiCapapfZUBeAWGOhH+Sb7xKyXc34G7V2KPLmrg9BRCzf+AciAbOvjTNaWjv5YLY2H/W
	 ETAig1cYeVdUr9RamBZwvEfNkl61MZXqqp5B9xBdcCq2lUOOW6UZVVDbBr9QCTiOf09RW
	 PxeWww8T5HpKlaZFypqoi91ly8qv9WalmDImgJpNzcsGErc04jSFjufHPJBcSj6yWgdhS
	 3zIZNZkI/Cc1hG4w7c5rVaADKbQbLZu8PmGgX7ntsq6gxCfEq8RN4FXJN01/p8CkUah9h
	 RiDyFsXmQvWNSPk/sLWDOJFnBNWCZSmFgj0cUw60YubA0Q6lwA7MuNHxfdtE+xAn7Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cK4QYrRe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 092E7606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:22:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cK4QYrRe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FBE71F000DE
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 13:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798291362;
	bh=U6HTKqr4gBakz/bJuKVNzi+oCUhQKAtBEgzn45gifCY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cK4QYrReKIMKgTGUITHOPJKBWYANeJYGBlrHvYoRSsJJn5hEqL2KbFzQHY5WaaCbd
	 GxPL3+8leldchBE/lSrbrsbwjrGuqlkh25+ES0H7Yc4AIszzTcpE8m6eH9yX0M10Zx
	 hX1937yJGQ6wPyMFtTvVK3kwhFGXFHA6zObOexKyK5DHphIwpe/DAaVX+WhIzYL6RT
	 jmqd5HWCv6RQhlopaP7yodG/5jqEWDmfgf2xB+l92tbedYonEovYg/IWhq8THKX2UA
	 iK5wslXSENg+vzmbugPgNvi3XRsAaEu3494xpO8vDraZeTGzV48seazxcSJSm74K27
	 lfM4E2LDKUr2w==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c5c9ca2d73so2314273e87.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:22:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRRc497AEN20zaUgZDysm5Ztogcrypn4EJxHqm+qauBzqDMChoz8k8RugZmbU5Ftglzt/O1t5pqqktEvQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEP68R7nhuz5LiKwDvRZ0imUFpGwrhL7a9IuXv/kSG+DfFUn95K
	OK03wb23Vk08Ze5bzttNFap68YxvXu0+meyArrwAsHcoEM38BuRyoMaufimGUB2+Dq4jIICboVz
	uA9tTj8MXoqs02cf8nFR4wgb5v0+MA9Q=
X-Received: by 2002:a05:6512:3d0a:b0:5c5:6811:a1f3 with SMTP id
 2adb3069b0e04-5c5a3cfd979mr3227707e87.13.1798291361174; Sat, 26 Dec 2026
 05:22:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226123506.111265-1-luciano@lucianonery.dev>
In-Reply-To: <20261226123506.111265-1-luciano@lucianonery.dev>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 26 Dec 2026 14:22:28 +0100
X-Gmail-Original-Message-ID: <CAD++jLkE_GshQUCHZke5jEh-r5XcqDVLOkOL+BQPWeQhjN8GMg@mail.gmail.com>
X-Gm-Features: Aa3M54oFcXBVxZ4MutuTAWwSsYqlr4M7b6WdOkatzOWSrUuMlEBDoHLpEWF6mzY
Message-ID: <CAD++jLkE_GshQUCHZke5jEh-r5XcqDVLOkOL+BQPWeQhjN8GMg@mail.gmail.com>
Subject: Re: [PATCH v3] Input: isa1200 - only look up the PWM when there is no clock
To: Luciano Nery <luciano@lucianonery.dev>
Cc: dmitry.torokhov@gmail.com, clamor95@gmail.com, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 1:35=E2=80=AFPM Luciano Nery <luciano@lucianonery.d=
ev> wrote:

> The binding describes a chip that runs from either a clock and
> "imagis,period-ns" or a PWM. ste-ux500-samsung-janice.dts and
> ste-ux500-samsung-gavini.dts use a clock. The driver handles this case
> by treating -ENODEV and -EINVAL from devm_pwm_get() as "no PWM", but on
> a device tree node without "pwms" the PWM core returns -ENOENT, so probe
> fails whenever CONFIG_PWM is enabled:
>
>   isa1200 0-0049: error -2: getting PWM
>
> With CONFIG_PWM disabled the stub returns -ENODEV and probe succeeds.
> u8500_defconfig leaves CONFIG_PWM off, but multi_v7_defconfig turns it
> on. Neither enables this driver.
>
> Look up the PWM only when there is no clock, and treat every error from
> the lookup as fatal then. A clock board no longer depends on which error
> the PWM core returns and no longer logs a message about the missing
> property, and a real lookup error is reported as it is.
>
> If a node has a clock, "imagis,period-ns" and also a PWM, which the
> binding does not allow, the chip now runs from the clock and the PWM is
> not touched. Before, it was put in PWM input mode.
>
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Sonnet 5.6 subagents.
>
> Tested in QEMU with i2c-stub, a fake PWM chip and five device tree
> nodes. The node with a clock fails to probe without this change, and
> binds and plays an effect with it. The node with a PWM works before and
> after. A node with both runs from the clock with this change, and from th=
e
> PWM without it. A node with neither, and a node whose PWM has no driver,
> do not bind before or after. Not tested on real hardware.
>
> Fixes: 8fc62e1d7429 ("Input: isa1200 - new driver for Imagis ISA1200")
> Suggested-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
