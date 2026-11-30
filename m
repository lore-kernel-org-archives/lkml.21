Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997851;
	b=dqPAkkRrfS2rBv3wajnAY/7+LFfC80CnJBxDl4XN9IyzQunEG6kJtFA8JEeFxAd/U6ks
	 VslXsRl6zbpcDMqhOJM6f/9z7uMrQUfc1Rl/uoEFIX9rgh+tDxdf17DQm1O86lzr850om
	 8JCWRTfxbanrcxqLQ1c9nb7I1hr6eueACzTdi49tpDRl2IfhmJCRnQrBFDlEtH1JoFpIj
	 KdKqiDP1VAEtF9Xmzszvvsh7feIPr+llZJIrB4U4bWV2qIhFDEh1gl58pONG8BYat5Tlp
	 xQFTqK3r6H/ZkukD6DWZdXmDB1cPmQWJJUbBVZ2v2AbQEdLr4e0Itf5yOdLj2liDPMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997851;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xqIQ7Zb7NYsjENRGhbQiRmDHA7kwAtX89JEz37v3wns=;
	b=KqorXE1lYw11/keCkCztn3m96L51ZwJbQkgrj7rJuaoWLpnEXfIdvPu49Eu9BSQroH8Y
	 obK3Uyv8nn7dVrxtQuWMdyczMoYbU1bBgQy344tA5c0dzTBjZze+ZAOhLk5D3s3XjKRir
	 2Xf+puPAcY+2fAcPtbm/d+XldZUF8uwDqdgDckhzt3MkMqpwvQE9qqNTP7XmFx+bcQKA2
	 ktabbhp1PtcEk1AXwKVzdkhh/Rqi9iyn6YMmWF7sMEh6rlRXoJ1RikOXohf71fvW8ZJTz
	 uHgkqnr5mHMXpeyq3DeIqGaWcDwlwS61qh+MUH0ALMmvs/uyQ8B1Laqq+27lXw+ZZaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl8tbzdF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA959606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jl8tbzdF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870201F0089B
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997851;
	bh=xqIQ7Zb7NYsjENRGhbQiRmDHA7kwAtX89JEz37v3wns=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Jl8tbzdFyyjoqVHxWbXP6hGlaJkBip61xSjvGVZnQNrugk/B3heVYVKHxo/sxom2K
	 cmwKIqSQDBi8MNKw1izlpYBrKBZOZGWqxhRP/0I74k1uIj3mUQiRUcyVIJrv3KCo8m
	 qPmtp6UJw/UnE/htJiqDNeReakKXTqogpunad9xU2fhRzvSC6h+0SgtfaTroFzrfZe
	 wUANfUX+pUuRt/dCKv8cr5Vh96j6AXCM5QIc9GDd6yIVdRR9utlGXmu+ldOfSQ0RL2
	 +knzKxACxcgDR5qrlssb+77Dz+/nTKCYqlBe4wPTMfd15xv/h+YTfaYkhXAGD+FZgW
	 aprTFrD8aIn9A==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ae81ae52ffso75221111fa.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:17:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEJgu5yfFuqDROtbkjzvXlMyONYWpOIIMO/PbXit+5RVGS7oPSday0EQGkreRGSPSfwLEuhKN3K14jz51c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Q6kJ3sE5+H8tqlEHKZcPzSCs3iODW7een3QK6xcdU6qMNTsA1
	6O5/wDVER1jqXlYpKP+UiDkNmUU+z3av3835sMFObJaDDxctqIiNPjVTKXR22ChQmeUv0pWxNMx
	DPbHrBxM4wQ2J1hyuR/KjxpufaUeGCIk=
X-Received: by 2002:a05:6512:3c9d:b0:5c3:4a64:9864 with SMTP id
 2adb3069b0e04-5c34a649b6cmr1221479e87.8.1795997850293; Sun, 29 Nov 2026
 16:17:30 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117091944.12082-1-hsyysy@163.com> <20261117231807.264348-1-hsyysy@163.com>
In-Reply-To: <20261117231807.264348-1-hsyysy@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 01:17:17 +0100
X-Gmail-Original-Message-ID: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
X-Gm-Features: Aa3M54qxcFNXIu09vtW8laKry6A9sxWDBvEBneedTVYeC43PWCD0afhUSELBQqw
Message-ID: <CAD++jL=Ph=OrHU15hWrmh1K4mrv-Tdo6Tt_ixk_8R3EHXpwu2g@mail.gmail.com>
Subject: Re: [PATCH v4] pinctrl: sunxi: request the per-bank supply optionally
To: Yang Siyuan <hsyysy@163.com>, Mark Brown <broonie@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yang,

thanks for your patch!

On Wed, Nov 18, 2026 at 12:18=E2=80=AFAM Yang Siyuan <hsyysy@163.com> wrote=
:

> +       if (!np)
> +               return 0;

This is good.

>         snprintf(supply, sizeof(supply), "vcc-p%c", 'a' + bank);
> -       reg =3D regulator_get(pctl->dev, supply);
> -       if (IS_ERR(reg))
> +       /*
> +        * Use the OF-only lookup: regulator_get_optional() also falls ba=
ck to
> +        * a global regulator-name lookup and could bind a same-named
> +        * regulator that is not the supply of this bank.
> +        */

Is that a real problem or a theoretical one?

> +       reg =3D of_regulator_get_optional(pctl->dev, np, supply);
> +       if (IS_ERR(reg)) {
> +               if (PTR_ERR(reg) =3D=3D -ENODEV)
> +                       return 0;
> +
>                 return dev_err_probe(pctl->dev, PTR_ERR(reg),
>                                      "Couldn't get bank P%c regulator\n",
>                                      'A' + bank);
> +       }

I think Mark Brown want to look at this.

Yours,
Linus Walleij
