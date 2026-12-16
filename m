Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410885;
	b=Mrf863IXi7hNZl8fzwfl10fHY3MbBYi/RaglNG9eQdofdKzOAoyFgVHrtCiEUpIF7+US
	 PKO6Zcfhjzr17IMbKmUX5ub7MMXYVZiDxrFx30+uDh0m1t50lqDnpswuZqfl6u87kLiG5
	 dyynUO7gYhCpH0xEjz51ZTEeayN9GCuJvmf/eyRt8d+ATxqGle498gpd14urgIcG39cjW
	 T+UHMzC8XHsfNWJ5Rw3xelz/5jnEHzX2J78KmKTRIe2oIkvXgo9fgb6WNBKheIjm5GRU8
	 2dRxYpZjEog3WxEX4PuAK35pNuhAch81zuHI0jHq4q9C73W7NoKMEOYj61HgiCEEhYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410885;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gM+BFyEmzX8vBgZNV2J/KJzRdKa6LQ8skV74SpuQucs=;
	b=F7c/wGM/i9xP7EWsWvkJEHzk156XeWB5FfLKFTT2XNsfq3XkiV63oOEqR9NpUScM7vZm
	 iGQnKI9ZzY+SLbaEAz9P1UGgxTPeXqYuo8tP4YcvADluG6k9heEdr883mnO+4iOQJLqkO
	 VsQgaDyx8pLP4qAK281qAaZB4QwzAIUCsc5lI0qOgDGGv3ITSy8ENSmadPI5cfx2Qym0J
	 ryQboLRs+v4iDwjadvmPDeSkJQCbNrCJ/c3+X8vGfIop+1d7ANQnCbwAv0fUzmpko9Ufp
	 dhTQYqyIexM49zbtTVxz6+YgjXfvo6Ed5inaOWRTSYgVVgYoPAX4ZPT7gCOHlIMNOhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IY5/ZC7z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CF1606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IY5/ZC7z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 173021F0156C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:48:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410885;
	bh=gM+BFyEmzX8vBgZNV2J/KJzRdKa6LQ8skV74SpuQucs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=IY5/ZC7zB1yxmAcHOqqUW+yHS29+85m5xERUluTFx0OJRHGND5GrLkjboSvvM6TqO
	 uPu6u4xqAtuoZlUSwEVtoCPDdZamtreUXNr7Vmm1wT/BJt+jAxZpD0TOgGtUvakleg
	 pIiyD5O2cATlw4qF6FEUgZF6NWoVdCm/l/lTgrUigVPKKtqi7gd3Jzy0A91dXk9snT
	 D7vIHqx40bHKiP6vlRFF29J85KsIlgfsv05nycsjOes/y1cFvv42562VSG9kY8PbEJ
	 PCFS7yPcIUQJcvpWW6iCl2sat79sttyXvB3X0sfnIvawm7d/uWvHTwQB9X5x+/rdn8
	 SFIi83pRrKIMg==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so1004954e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:48:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE1Q1W8taEH6aauLIlDfmD9KXT+IA+xuRpUG1SDqbh45B2M9QD63SM04yGL2I5blUyG8IgiZD6MaqSW0bY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFR/Xbka7c5pv24bh5t85MKwN/wQB+rEKzAPvy0kz15LtSNYOqj
	2HwGFoGAUz+pc7Tu7dEpKxplcuIQ7kSVBAKnMn9Y6ssB/gjFiDXolKeRVtzD7V68qkY0RSrtvqG
	SWTSlFo0l6euTd9+E+7n8VSG8Ys5+Mkc=
X-Received: by 2002:a05:6512:1108:b0:5c3:97e6:b9e0 with SMTP id
 2adb3069b0e04-5c54bedf9b2mr589714e87.27.1797410883850; Wed, 16 Dec 2026
 00:48:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-3-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-3-gianfranco.mariotti94@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:47:51 +0100
X-Gmail-Original-Message-ID: <CAD++jLkyJ7m-B397vD85OgpHkUWHTMQDVu2hDxaTTETyJKaC2Q@mail.gmail.com>
X-Gm-Features: Aa3M54qY5HSLqtbjMTxCFJfn7-Xy1Ig3v5Q-ZajXyVZmLfhlZdfAXpavSxiqLQ0
Message-ID: <CAD++jLkyJ7m-B397vD85OgpHkUWHTMQDVu2hDxaTTETyJKaC2Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] dt-bindings: gpio: Split fcs,fxl6408 from
 trivial-gpio and add diodes,pi4ioe5v6408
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

On Mon, Dec 14, 2026 at 6:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:

> The Fairchild FXL6408 and its pin- and register-compatible second source
> Diodes Incorporated PI4IOE5V6408 provide an active-low hardware reset
> input, dual power rails (I2C bus and GPIO port bank), and an open-drain
> interrupt output.
>
> Move fcs,fxl6408 out of trivial-gpio.yaml back into a dedicated schema
> to document reset-gpios, power supplies, and interrupt controller
> properties, and add the diodes,pi4ioe5v6408 compatible with fallback to
> fcs,fxl6408.
>
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>

This makes me feel trivial-gpio is a bit harmful if it classifies complex
things as trivial without a blink.
Anyway:
Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
