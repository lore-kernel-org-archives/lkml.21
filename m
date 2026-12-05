Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508728;
	b=WtGUcYPqOo9lyU8vEgu+cgwOWq7bePeya+LHqCtMCADBfkd6P1lqHD1b8VzF/p+jPAjY
	 i3AhwRMJx3koV0WdlF6oAoFU/Ju507I0qrdkw7SkGq+/n8eD5qByLVHJ4FsxTCFfA0Y5n
	 /rl7NMzSqypiSLo5pkjywAf3Q7NXKBlDPFRVVF7lbA0QzzdsFNiHolymQ/EXYcQaT3s52
	 gQop9LNWXParydqNrktAiXa9BlwCxqnYVM3Kmd10ZoPhtZUGBpYOf2Ja4U92nt0Khy/xb
	 qBZMa+jQ+tMm2AeoArAfOVuUh80mEjWnKPQN2TTEdUQce/b1Fy46PhNd6EgtuOBu/GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508728;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IstnoRHserOWcVsZnb68+U+r4TdEOxFiW9H1rXeVYqs=;
	b=mxoAyVgGFFDZTNkaxIZZ5jxCMSdy26dzR2V6lMaOHVXRBcumM+tb0EhpNPHgHl0xVZJN
	 stl05wen/KvQW2NR/tskeNpPKoKSXXhnRq6ikA0+eoHPYtDhOm6NHubqhKGOzqq4zZ0UF
	 gJ28KIs8enTxX3xF3+rGy+WizQKb3paoi/Eq3cE8+QX3VM1SV0FBOZ2fqtTfHHjDaZarM
	 TOiVP+5A72//NHal65864wARJ6D3QqQGm6EvqmB7q9rEmWbL/UzBr4pEIqzafciwtnQFh
	 gtk1Fz2GRJ+VJiRwFAcuzO09t2W1HJR8Jw23s2960b9gxhMSbfLhXRHk7BFSwf7qB4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Od3s36bm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E82F606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Od3s36bm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F0491F00A13
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:12:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508728;
	bh=IstnoRHserOWcVsZnb68+U+r4TdEOxFiW9H1rXeVYqs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Od3s36bmdAOeC/t8CslfsUu4WiVNoAXEQGXA25rg6GFROpfhdWI/aCLdAXJG8BOj2
	 2akhcOUhxaOY9/WqITYNjcpQMh510o/2sdFW7hugZCS/lY0/6DWFt5jwlgZ3qKqIb8
	 YmM96q6A74a6FHyvxU6GiyMGpEx4b1kul0HiW/60a4mdrzT/LYhzqNT4Wv4cBMwyH+
	 ZSmCIYYnzSXUwLCU4mOoy+qO+KvXGV6B9plQ7exep1Iyj8CVCs2XAemO7xgZJ0p3DP
	 WwWnS6mdc6vm06z2xMPfBbV6PqkXtGwyWL6xWfZ9IVlRSSRibCr1r718Q9r18zpATs
	 pmHSmd+WW3Kcg==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c365b3a5f2so1308226e87.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:12:08 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFoEKoj7Ahk/imJ2Lyx/IkIBrcFxldTC9peZlgKCbukzh6sZTefump9rr0CF+vaOX2pHNDkx7B+33sjboU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIXO+bZf80M7ccvqwvuDWaK6J4ls1wxS9o7ED0Ef2WU5hLaOVK
	2Shc03TyVfxH7SqK7jI37Itl+z2zVG/b80DPlqDqbicMm9i81liQdqSkVVdXIq6jtmi0N7pMHm3
	DwGvFnntkYMKbuwXEbusHlsBsxJO5Ftk=
X-Received: by 2002:a05:6512:3994:b0:5c1:ac34:5c26 with SMTP id
 2adb3069b0e04-5c3861ca3b8mr1298096e87.59.1796508726921; Sat, 05 Dec 2026
 14:12:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-0-81d35c9ba246@gmail.com>
 <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-5-81d35c9ba246@gmail.com>
In-Reply-To: <20261126-upboard-pinctrl-add-intc1057-intc105e-support-v3-5-81d35c9ba246@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:11:52 +0100
X-Gmail-Original-Message-ID: <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com>
X-Gm-Features: Aa3M54pLOnj0vIRwxdkYnsuI-VZFCs5I-sWsRb2jFXif8WXzE4v-8VIerKKryiM
Message-ID: <CAD++jL=C7qZhWJRsdDiPWGKJms=x4jr-D2P4boNUdyuu75J7Ng@mail.gmail.com>
Subject: Re: [PATCH v3 5/5] pinctrl: upboard: add device id INTC1055 &
 INTC1057 & INTC105E based UP boards support
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Thomas Richard <thomas.richard@bootlin.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 4:10=E2=80=AFPM Gary Wang <is0124@gmail.com> wrote:

> Add support "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> "UP Squared i12","UP 7000" and I2C/PWM/UART/SPI pins mapping data.
>
> Signed-off-by: Gary Wang <is0124@gmail.com>

This is in series with Intel patches so I hope Andy can pick this one
too.

Yours,
Linus Walleij
