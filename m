Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279972;
	b=mui/ISMNfcD6ept3K2djp3e+Yts4Uwa3egke6WY6QFBUReYK3BlgWN7tnc0owrrlhyCc
	 uQoqK5hQNFMj+LEVxlC4Sbrrdkq+mVp2mjlhNjpB0txutDN/GmKVsQB7hD+qN3REB/Tg5
	 R97l7MV05LS09W0cUVYUb+T16hj0L7Rfk+U72AZnQEOImi+OQpzk8BUgZC3aifa0+whrI
	 ym9TzWJrVTMUhzBe8HNk14b4sFo4XN56A04JS6Hg0tlOgcBlopPeh2CkDouhr6XqSa9X4
	 3WSQHVH85cwrJZuWZjE7Wl8i6K1Lp/XQaQUnhfg+w//Y97iT3u/+Nn3kjQv4Tt5e7rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279972;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=;
	b=FTt+Wj6B/sOksiv/0p3bwW8bcM8oSwSFbTfpGhrHbTVueygdX/f+8qF/LIvkXXdfvp8j
	 AKekVHrJ7HfRwCGGMW2NxJ3+OgPEdsgM41bhp66WkD8IKYgFNxUg64ay3eNFF7j5CfW9x
	 iaevea9TQlLqUD1UdTTQGAznXZlh3YY4oIYxw9TwnpFhzcALZ2nhdLwEstDq5uUXG/Q0V
	 h7kfiPokC0aDS0wBHoIfOqy8RSOjyyZMNu6a9PFV+2aEY/F8Qe8+4FSg+Suq0O8crneAl
	 Wf8efWl1VFkoOzlzov+v4hAR/ACEr14XBQyw32WqU7fuvHOXgTY/rxe5QKuLb41WKtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKdotlku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B81606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKdotlku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9ABA1F0156B
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797279971;
	bh=C/Fk4aofYd1O4y9O0QbkMfo6RxoU08DSi6bDwsfhWRM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=nKdotlku1naEuSfRo7VTt7UDAmNgUZQdsOlsBimoUHuMrUZa7XWAZA045CpRu0Kts
	 w4mE9nxztfgrRnNFFHPhhJaqPC4xZDW+INWFMngkerYxtfO5cFdUkcTv11KCHqslbE
	 Iqu9JIwSYIHJ2rKYH8GKvwn/pEPDFKv8OLxvyuMwf4hrsqu96U4bYh5ONR5bvextpU
	 jXRtukbnuAM7g0SmX3bCKrv0W8shBP4rodA1x+1wCvaO/yJdAH4fIGwVOy9MlkplAP
	 R+RmXKyGcG9StcMwQNzcgnaZmiBokw0LEYrAfxg3z8AQpzfHvNtQ/JY/cWgVE20x3b
	 h8W63QujIRs3A==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c50f64df7fso2413630e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:26:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGJ6z9fP3mACcgJoCu/XiaDQublUeIcOTQd8xIXCulQsiz2nituu487Y/McdihyDQaqzmWTljJmzUkJzz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIhQfx3wxsK8d8XSPfYqDbm332Cxdp9vGU/acRneWM6/NYMqNZ
	blHbJPEM2PBdwWCy36EYT/IAyAkplb0ZRVcofc3aUP/5YCXrRd5pHU8WHWUSzlxhW4KXHYV7tr3
	iiFKs1Xs+4LxHsMGhNCe7c40ReAf2e2s=
X-Received: by 2002:a05:6512:124a:b0:5c3:94a3:883c with SMTP id
 2adb3069b0e04-5c51836048bmr2052237e87.4.1797279970722; Mon, 14 Dec 2026
 12:26:10 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210182619.377618-1-pmazzini@gmail.com> <CAD++jL=C5ygECzaQ=VK8OTpnDt+dtjvw=FnzpOP0YuzDn6jvTw@mail.gmail.com>
 <20261213173918.1574091-1-sashal@kernel.org>
In-Reply-To: <20261213173918.1574091-1-sashal@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 14 Dec 2026 21:25:58 +0100
X-Gmail-Original-Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
X-Gm-Features: Aa3M54pL6mtZd5kbhpq1xxwhhSwt5JqGtflS5RvFM_qj55bRC36T-EsFWG5Y_rc
Message-ID: <CAD++jLmFT6A6RybmaD-ogR4=3GfKQETrNRiYj3=ivYch45M+2w@mail.gmail.com>
Subject: Re: [PATCH RESEND v5 0/3] pinctrl: sunxi: number the IRQ banks from
 the first one that has IRQs
To: Sasha Levin <sashal@kernel.org>
Cc: Pablo Mazzini <pmazzini@gmail.com>, Han Gao <gaohan@iscas.ac.cn>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Andre Przywara <andre.przywara@arm.com>, 
	"Alastair D'Silva" <alastair@d-silva.org>, Norman Herms <dockseed@proton.me>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mark Brown <broonie@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-sunxi@lists.linux.dev, 
	linux-next@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 6:39=E2=80=AFPM Sasha Levin <sashal@kernel.org> wro=
te:

> 88af039582e5 ("Merge branch 'devel' into for-next") resolves the
> conflict between this and 42d8300b7057 ("pinctrl: sunxi: allow a
> per-controller IRQ register base") in sunxi_irq_base_reg() like this:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                 IRQ_REGS_OFFSET + hw_bank * IRQ_MEM_SIZE;
>
> That adds IRQ_REGS_OFFSET twice, so on everything but the A733 layout
> the IRQ registers end up 0x200 too high. It should be:
>
>         return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
>                hw_bank * IRQ_MEM_SIZE;

Ooops, fixed it up.

Yours,
Linus Walleij
