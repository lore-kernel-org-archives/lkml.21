Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422091;
	b=c2LyIJPzAu/g/eBRc0pNuTuYVcsPemDe9GCiQhXovUlSf9D1rBvnIpUXNgSh/pZPOEw5
	 ha72TIreatYr5CadU3G4Vvc86vCUHuB/c5OSKW6cqMvD4/BYfmAKrptcsuZeHISO90nqM
	 M/GVVRGJWkCNpdwRe9kOHLSBZQTnmWXJ7x9IXRa0Cwg8zLqq1U9OSrcC2W/IaKHUFsjFI
	 kXWGBCvO/WL5FN3KhB4YN1TUej21655Vhu44pM5zAqQ7LCu8B8YBbpaGXp+PDy3xLdZas
	 CbU/rj7iVyJ8kxumE8wBQtla9DIFZ/NWTFLfNjrnwtaz+3kWn2VHqdWnjlGsDjhITRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422091;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NfHUkI6adGMUVQh3AF6W+Q1xrz8DuUdGLFN0k+ntM3g=;
	b=LrG+i0Iht3ZJ2PQcCVyrP1ch5DpoDchWkfH28uUHVO8TNV/7PRFchYPKRdmhCGsU4UPo
	 isdEQ01x7EbTxAawzZ12EHZ+jxPX/0asmeNXwKyvLhpXky1OWbZscHO2436BqwPCoKolf
	 u7TuOaLQuAyt58WFhABRWzLSXmGNwERCa0KR+o0HLaWc7p5lyhHs9+KzQA+cJNrhISPWG
	 vu7LnY9A/40YY2f5g8HCTOuCwLX7hZxAO1DMSDbqgHiMg7G6UFT+KFo3pdgjSzOkoKHvn
	 55hflMhx0UBEx1loGU+q/6mUuY+fGuw20VOheVP1oDRvQfIKo7mv3eRZowr7BjIEynw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh+UlgVm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B9CD606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:08:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yh+UlgVm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27B4A1F00A17
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 22:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796422091;
	bh=NfHUkI6adGMUVQh3AF6W+Q1xrz8DuUdGLFN0k+ntM3g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Yh+UlgVmc+0nobZJPLTpqJ1cuN5TBhbU12Cyrt2oExDg68ZjCzGei7wAJ5f3eVylU
	 /IgTrmx70EA2e1njK7MY8oTPlXBRH0T8o2mXjWU8YuQlpIyJ1aaMsgrplDMaZ/jKta
	 gUznm0XIQpMAeL3dYL/AKLgKU06Y/8TEvBgIjNVB3aoOYhAt2BZXjmo7dEGS0UXn4j
	 VF05GMjRMo3/gVQgoyBsFPtRu+bj9AkDkXh4uQbCk8FWFMGFtFoEHcBb2o7QpcQtCo
	 Ybx2VgjD+YgIBKBJSArOybR0YiQPDKACyFPBYCZRpTamnRb82G4txx/JM/lFEmEJgw
	 hdTMhAKkMZI5Q==
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so1718435e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 14:08:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHsFpar9JHhdlnI9V3MQDI+Y8+go7J3z8QbicRBBBEFFR+FecD4IWcHFJVps42bmEa5vdax/kjK6spKYF0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MSYo+fj1fqPQx3L2HjKgJrBJ7CZjftg41AQ3WdoMkiRc6ufvG
	qFI3DqzLlwoYjTXey3iBqwsmdf1p2s5dBFdGXv8t1hYTmMKTovWnodMgxO+1RmfwzxycDCKR29b
	wuvGbNHhd86PzCB2wty0dTwntPX3TweU=
X-Received: by 2002:a05:6512:1292:b0:5be:5199:1c11 with SMTP id
 2adb3069b0e04-5c3861a2623mr896956e87.60.1796422089884; Fri, 04 Dec 2026
 14:08:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202004636.1969718-1-cl634@andestech.com> <20261202004636.1969718-3-cl634@andestech.com>
In-Reply-To: <20261202004636.1969718-3-cl634@andestech.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 4 Dec 2026 23:07:51 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Q9PyGsyHJ+dWghBgEFaqjVWon-+h6j1MiqwNhUJHXKQ@mail.gmail.com>
X-Gm-Features: Aa3M54r_IRKkFg9y-xXuiGnFhRQ_9kstPRqMC6VPsmoKioHV69qzpGOxI6AUY5U
Message-ID: <CAD++jL=Q9PyGsyHJ+dWghBgEFaqjVWon-+h6j1MiqwNhUJHXKQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] gpio: atcgpio100: Add ATCGPIO100 GPIO driver
To: CL Wang <cl634@andestech.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, tim609@andestech.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi CL,

thanks for your patch!

On Wed, Dec 2, 2026 at 1:47=E2=80=AFAM CL Wang <cl634@andestech.com> wrote:


> Add driver for the Andes ATCGPIO100 GPIO controller.
>
> This controller supports:
>  - Up to 32 GPIOs
>  - Input/Output modes
>  - Debounce configuration
>  - Interrupt generation
>  - System suspend and resume
>
> Signed-off-by: CL Wang <cl634@andestech.com>

OK terse but to the point.

> +static u32 atcgpio_read(struct atcgpio_priv *priv, unsigned int reg)
> +{
> +       return readl(priv->base + reg);
> +}
> +
> +static void atcgpio_write(struct atcgpio_priv *priv, unsigned int reg, u=
32 val)
> +{
> +       writel(val, priv->base + reg);
> +}

Why this indirection?

Just inline readl() writel() everywhere, this indirection has no purpose.

> +static void atcgpio_update_bits(struct atcgpio_priv *priv, unsigned int =
reg,
> +                               u32 mask, u32 val)
> +{
> +       u32 tmp;
> +
> +       tmp =3D atcgpio_read(priv, reg);
> +       tmp =3D (tmp & ~mask) | (val & mask);
> +       atcgpio_write(priv, reg, tmp);
> +}

If you want this kind of helper use regmap-mmio and use
the standard helper regmap_update_bits(). Otherwise I'd just
inline this kind of stuff.

> +static u64 atcgpio_calc_cycles(u32 clk_rate, u32 debounce_us)
> +{
> +       if (!clk_rate)
> +               return 0;

Isn't this an error?

> +       return DIV_ROUND_UP_ULL((u64)debounce_us * clk_rate, 1000000);

In that case just inline this into set_debounce() after a bailout
for !clk_rate.

> +static int atcgpio_set_debounce(struct atcgpio_priv *priv,
> +                               unsigned int gpio,
> +                               unsigned int debounce_us)
> +{
> +       unsigned long flags;
> +       u64 ext_cycles, pclk_cycles, cycles;
> +       u32 ctrl_val;
> +       u32 active_users, current_ctrl;
> +
> +       if (!debounce_us) {
> +               gpio_generic_chip_lock_irqsave(&priv->chip, flags);
> +               atcgpio_update_bits(priv, REG_DEBOUNCE_EN, BIT(gpio), 0);
> +               gpio_generic_chip_unlock_irqrestore(&priv->chip, flags);
> +               return 0;

If you instead use regmap_update_bits() I think regmap can manage the
locking as well with its own lock or a custom lock or callback, look into i=
t.

Otherwise nice that you implemented .set_config()!

I don't know how well regmap-mmio will blend with GPIO_GENERIC
but I'd say give it a try. There is also GPIO_REGMAP for regmap-oriented
GPIO drivers, but these typically have one register p=C3=A5 GPIO line
though it can deal with individual bits as well.

Yours,
Linus Walleij
