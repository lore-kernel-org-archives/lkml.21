Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411468;
	b=bmwtbjBKeXC3+TH/Y6MBMMrWX+4Emq8QfKmpDsGIgfSSgZIgsRSjM1zRsdjh8mSLIMFb
	 +0Z0TFMNMPzE+ypKxvjyQ0JFvMVhY93PhDy43KIPcLVeXw7+n80dwXZ4MwGF11PWvFvPz
	 9t1FuylfpS47GwcJezKeZwLVo7XiGkY5XBVjkUHzus4nr2oMyxuOWso35dtvDR8Pw/I36
	 mdEsFgy1vEeQyIPMvfTk6X7+JArMqgRS53jq0/pxvTDuW0PV9RiTi0cRE/wSacSR9fC2X
	 P+a9w4b6EpX8W6vxla1lE7OI3YDOUPeqkELZ8AsKmRA9H1JVaal9Hze5hnoKgQ05gPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411468;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xgM3+MxZIvV9K/v9PmhGZyQkSjEFT/E7l0G+zZHPd/s=;
	b=X6DE02OirWM2x3DPIXqcI3CFrPphiK7aysW+WazOgstpzKhwASArBM0DRZvGM5g1JSRF
	 ujyej3SpUAxvXsPT76f6PpRZlxHYjtjuW/ed4LV9qL1Syecp8+Z8O0xILR1hhCiRovfBm
	 oBV6UKlTnGlzRbjKG43x8ZSYlY15QpHPYWi2lWpk9ZF4cJ1hCdjBSU1fkItJoYNhdQQM7
	 Wt5bmlsJegU1Y6ZAGcirBy26R6+/E1vzrsNqKp8SbBEwnJtKUPHx0OHSQzXWxyc4Yf9WA
	 8w3ZYfjYE96692xtLnt/wH3lr8HNWxDTtIb/8KIwplBL3wIRe+9lqLgLuulqKvPUWYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="LF/nIIZ1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C5F9606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LF/nIIZ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75E691F0156D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411468;
	bh=xgM3+MxZIvV9K/v9PmhGZyQkSjEFT/E7l0G+zZHPd/s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LF/nIIZ1++5b6zL4bsJyhycpUTNb4g2lmkmbH6svpagEVLkthwdO/3A8Bi0hN0WUr
	 Zphy+l21FAu9gv1qqnu5oznJzKS43gH+VROj7CZoMhcJBifHwva8ENeAq+gQzXq586
	 Xmg0sq33qFOKV3jZ217IG4E5GAOgKgOMLGfAu1vESIw2I7IMqIBlNfz9OjIwyfil95
	 9nI5EENylbWLKAEO+SHjxEauDHmuPNJlw8ObdXc7oaOyGpALPFf91BXsO/eUHBTq6y
	 jYSKjk5mfJT3V/iVa5NgXVn9LCME0ogUmjJ2J9P/Ml9UohegHfrGVRvOhW2wVxb3u4
	 mw9meXyJWCoYQ==
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c39bb7c053so1108108e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:57:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHxZ8dlmt9pjxII1Z6Gpltw3ymbp80vYafQoeDeXaspEQoYOnkRN//aQgbdciFMGUpUHlis7lnpNvwe6Nc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdmiX7jC5hdjUkze6VnmEde/DAOCrDVmQ40SS22JzFmfEo7rT9
	o4M3L4pd70qefUlK767+cVIS9APq7YYFUQ9M2YV2mfKNcr1JMOHyUCB1Q/PB3fuTmiwgDGfB5f6
	pZuRKQpPsJKCGjrZl2+uuHAA5gj66mNY=
X-Received: by 2002:a05:6512:3b1e:b0:5bf:e540:85e6 with SMTP id
 2adb3069b0e04-5c54bfd9e76mr627525e87.24.1797411467223; Wed, 16 Dec 2026
 00:57:47 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-5-gianfranco.mariotti94@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:57:33 +0100
X-Gmail-Original-Message-ID: <CAD++jLkugvNnPN-8QRN5h6nTSrKJjKruXeTG54kafLAVYaGERA@mail.gmail.com>
X-Gm-Features: Aa3M54rtI4XZSXFhZmycQuFRFuVFXbeoidX0-s0Mh27_5ytvrYb9ac0Cv9sL8Bw
Message-ID: <CAD++jLkugvNnPN-8QRN5h6nTSrKJjKruXeTG54kafLAVYaGERA@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] gpio: fxl6408: Add pull-up and pull-down bias configuration
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gianfranco,

thanks for your patch!

On Mon, Dec 14, 2026 at 6:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:

> The FXL6408 and PI4IOE5V6408 GPIO expanders provide per-pin programmable
> pull-up / pull-down resistor selection (register 0x0d) and enable
> control (register 0x0b).
>
> Expose both registers in the regmap access tables and wire up the
> gpio-regmap .set_config callback to support PIN_CONFIG_BIAS_DISABLE,
> PIN_CONFIG_BIAS_PULL_UP, and PIN_CONFIG_BIAS_PULL_DOWN.
>
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
(...)

> @@ -51,6 +59,8 @@ static const struct regmap_range rd_range[] =3D {
>         { FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
>         { FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
>         { FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
> +       { FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
> +       { FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
>         { FXL6408_REG_INPUT_STATUS, FXL6408_REG_INPUT_STATUS },
>  };
>
> @@ -59,6 +69,8 @@ static const struct regmap_range wr_range[] =3D {
>         { FXL6408_REG_IO_DIR, FXL6408_REG_IO_DIR },
>         { FXL6408_REG_OUTPUT, FXL6408_REG_OUTPUT },
>         { FXL6408_REG_OUTPUT_HIGH_Z, FXL6408_REG_OUTPUT_HIGH_Z },
> +       { FXL6408_REG_PULL_ENABLE, FXL6408_REG_PULL_ENABLE },
> +       { FXL6408_REG_PULL_UP, FXL6408_REG_PULL_UP },
>  };

But you clearly also have HIGH_Z also known as
PIN_CONFIG_BIAS_HIGH_IMPEDANCE.

> +static int fxl6408_gpio_set_config(struct gpio_regmap *gpio,
> +                                  struct gpio_chip *chip,
> +                                  unsigned int offset, unsigned long con=
fig)
> +{
> +       struct regmap *regmap =3D gpio_regmap_get_drvdata(gpio);
> +       unsigned int mask =3D BIT(offset);
> +       unsigned int enable =3D 0, pullup =3D 0;
> +       int ret;
> +
> +       switch (pinconf_to_config_param(config)) {
> +       case PIN_CONFIG_BIAS_DISABLE:
> +               break;
> +       case PIN_CONFIG_BIAS_PULL_UP:
> +               enable =3D mask;
> +               pullup =3D mask;
> +               break;
> +       case PIN_CONFIG_BIAS_PULL_DOWN:
> +               enable =3D mask;
> +               break;

So what about
case PIN_CONFIG_BIAS_HIGH_IMPEDANCE:

and
case PIN_CONFIG_BIAS_DISABLE:
for disabling the same.

while you're at it?

Rename the patch subject to something about implementing
line config.

Yours,
Linus Walleij
