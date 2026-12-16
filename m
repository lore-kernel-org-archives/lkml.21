Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439071;
	b=V/a1m+pr9t4oL8Ka4tLlHSnJDkdhUPYK2pXrNOatKMUrfum7824Wkby9i8CQ9KkYmW2A
	 UZmOI0v43GyKqh9N8emZkdEdpdmaYMEwb6SZpWuIKfX+cKsQF7GfA3/8XOBnX7m2plG56
	 qjavEegtl/e+uGlnEcgjjaAxp3t4/8p+EjlS1q/5E6waJ5iWSldrytBGc6wk/XeBQdlLA
	 /+Ys7q/NozNZOw2JVNoMyAP9rwUVfPbarE3EVviHOqNcB6Z/LCq7l+0Y9SFZN59yUpm7b
	 q1eqbemB/zhnpZGUXbiGcR7lYHXtu/GZNUlGlJM2JT/PU6GNa0kLniaNhRnos1ND1RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
	b=sz6LWgVU3p+WzkRNkdx7oKqqM9Np2poJjlGKaaSRpQKFEzJ9tnlPu5hZJzFkGYu0qk9C
	 F8L+i9wCsYiPt7P3rEzOm4/GwJuo9/CHasbXrX/ZLWc7YNozKco24efKuNyskKq74TGbg
	 s2MQjHvBjK5IzdpnSNNKyYdnCcpkGsw9PRcYF6hpctHQCqD4Sl50e/a17gKL9/5oaVHcQ
	 3gBUHlQoZnC5q7Q87bEtigVDP6ibBVpkuSTv85FLReUay92F8bVQbldftcDVAu6a5SgJt
	 Be3MjHzwPN4KPXgHu9M4d1TLDKmJwEYinJwIif2YSep2nB1qTCaJWipbtMCUHrENvvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeXhzd58;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38509606A333
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38509606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JeXhzd58
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5604006459aso7190461cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:37:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797439070; cv=none;
        d=google.com; s=arc-20260327;
        b=WiJm0tA3wqJADU9gfWt2kgW7GE0KOBNZkHLVefAG/0nK0R+O2Jzk0M+Sz81lTX5xMt
         QjfyfQBXq2rsYPDF4QrGrh0asSiloo4Joj5eMnfkpOcmOKXuee4mWGJ71qhZfLzQAMei
         HXAi2eC7mVnctgoS/JjK3zCp/KBcSrayqlkfshVTN3Dc6wEa+u6AQRgUQhnqIBdUgYyc
         MwQDJQxq6wobvsVSEAFI1dSmMcqPnnYfhMookWxw/rqzPbOlCJeo5zEHPJwMY99KM2Yr
         Jwua03Ck2a12Vq2d76JVkzPLDY9GxNN1iB2CqRctsv9X8Dned/t79t1fpwCmDeZ6Jdgd
         QwBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        fh=ECikr4nfjQ6ZiDpPWgU6ZX53Y4fl3B569CvfNHvPjvc=;
        b=D145eFnYmbYXRjd79yGjXu/pFuEw3G8gotUDzqJd5gwIWBd1WZjSz9BzCV1t1G2jkl
         zeMWOtvd5Of98OMewWnSoNoCJppBzOTgrMru+OHA9Q90Cg4QzqwNb/7d/wW0meccWCCT
         43nbBJvMQvR9O2AK0YJY906qmck4iu00nnKb7PxBQBiCmwEdCs7fwLyvxd5OWsP371cE
         NfXJcieH4LeWVlhldp87EF7kNpAAlKbnqHckj1wyqukntvJf6Pb1ltwW39znLE+lL9QA
         sgrZdsi4RyvXewk/Ou+Tx/KFi0y4x8f7O5jDe7T1RPlhZvo9Ym9kwJ4m8NsqfhynNXOW
         QIeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439070; x=1798043870; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=JeXhzd58dMidR4VMZtdPgz3OoHx9+Pd/m2UZLrjxZd/u5PtpHBQLc+Bcji8tlMu7gn
         7OEHZJYPkQ4rlmEDZYdZoruoKjJasM/SQJCsj/HaSZA49Lxo3dGujhvfYjJBwew6HEJk
         1p5hrLrXEmLrOT2uddkaOzpAiDhVy+zSugQVtrYzH+E0iir3j74TWIGHMa8V8mOxMBoS
         6qRQnavJollfB1jNKiX2AE8/dw2BGGeH0r9ivWuM7ubWakiQ513+la/j1Gv95vOCjt6A
         ERMOTGT258e/r1USR9m+WqbOmbEoUpAIiBGPH8qFAxp0rO4DeTvuyEESWoQ8heJDICH/
         Ebnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439070; x=1798043870;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4d/EWILnKjX1PRN3sC3nfTYfu7yTaTLhbqBZqJEvgXU=;
        b=fwpqnIj4nER6mB5mEbjjB8kCUhkedNGhmUZjd7vvFGw6W0pSFij3WbKv5URoZL+Gtr
         ZksrMx8hTO5puZVwI/ja/dCqJWFX7a0GDA7QyPbPNy0ygmb1EHpG9WJNwGqm07Y2BcAw
         bnIWQxVsBGCXoiQOjurexZ4A0v8CVYtO8XNRAOSjEiWhw66hZsp9vC4p2sBCzToGyEGt
         ZN7DOzc5jVC3y4waJXlE2q95Is1lZpM+EO6DCcjg3VNHKIL1TMfw+dDNcRM1qlA2j+Mw
         9q5E9hefypwrRqXNCFV5sYhltLgQuXas7BSokn7jC0Tc9SHKrYlbMiG+pskWQ0iz0t3O
         uoWQ==
X-Forwarded-Encrypted: i=1; AL+hErE8ZmW93hAn3fzV3DGB/3Dq2ai8CKNeYOMJilyhTUZDEYG6K0+r6QvNAKJjUngr/9Q8LYhJc4CD14ezgAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCnbfdm33fAzGnhghJzV6kDHp3yyDualGf21Plq72HbAHAKO45
	lgQzDQ+sXbAvo6XjVw1EExhs1c54ckwWahfdLEkKnA3/a8AAN2CP1MnX0Pyz2QzbZOlRmv4RGvN
	H2sp0NoTvvCy5a516NzllS90aSEn/UnQ=
X-Gm-Gg: AZFdTZdKJJyrqv56jyHse7hl+1qRa9w6A6b5GM9HBlTOPiYXYRdX1LsnGEqI2SbNxiL
	IGpxAlXU3Uh7ov64XRAU1bDTmbb2J1Q4Jsp1Epl1e0jdakubry/136jNz8qj3nUeuWBh02gHf3r
	plqNx0kV8eLJz5jZdy+rdkXe1PP5WxREkQUrFB7+xh95xJJLNMOFKxJNKI6crv5VSlT3aF8sNfC
	wc9jC/s1lgABVbmGj43WSrVDtnnIDpDjYKkT+yn3cuYajEBLeeRAW5xlRO8jgprrQTPYP32fG46
	bNtFYB+1pd/NA6FR1FMTvMD62S0/9yIBJeRBsNVJRhkJPoTm5lUjjxyv9jl3d5PFYFowtj40YeC
	3zb6Nu4fD8MgMEesi1xULvCAMC6tomtbaLjT1ff0fzQQMZ0yMoSRuWzN5B/ZVJ+0R1zrw0EdlTU
	U=
X-Received: by 2002:a05:622a:1790:b0:536:24e4:d8ab with SMTP id
 d75a77b69052e-5603ff78c2cmr43660981cf.55.1797439070058; Wed, 16 Dec 2026
 08:37:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-aries-audio-v2-0-1bfa21fab238@yahoo.com> <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
In-Reply-To: <20261216-aries-audio-v2-14-1bfa21fab238@yahoo.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Thu, 17 Dec 2026 01:37:39 +0900
X-Gm-Features: Aa3M54oqCCX9ZDMnN48oGLN68iGc_UrtfykpGodCSevoWBvmFaQgs_0XPxIBUPI
Message-ID: <CAKr_iV5+A9Fc5xWCJpmk+BOLvw5+-MxHDH_68xvZD-CTp2F9+w@mail.gmail.com>
Subject: Re: [PATCH v2 14/14] ASoC: mediatek: Add MT6983 sound card
To: venkat.yadlapati@yahoo.com
Cc: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-sound@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	phone-devel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
	Stephan Gerhold <stephan@gerhold.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Venkat,

On Thu, Dec 17, 2026 at 1:04=E2=80=AFAM Venkat Yadlapati via B4 Relay
<devnull+venkat.yadlapati.yahoo.com@kernel.org> wrote:
>
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
>
> Add a machine driver for MT6983 (Dimensity 9000) boards with speaker
> amplifiers on the enhanced TDM output, which expect four 32 bit slots at
> 48 kHz, and analog microphones on an MT6338 codec.
>
> The capture links are only added when the board describes the ADDA_IN_BE
> link.
>
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  sound/soc/mediatek/Kconfig               |  11 ++
>  sound/soc/mediatek/mt8192/Makefile       |   1 +
>  sound/soc/mediatek/mt8192/mt6983-sound.c | 227 +++++++++++++++++++++++++=
++++++
>  3 files changed, 239 insertions(+)
>
> diff --git a/sound/soc/mediatek/Kconfig b/sound/soc/mediatek/Kconfig
> index b294f8548737..fb581aff669c 100644
> --- a/sound/soc/mediatek/Kconfig
> +++ b/sound/soc/mediatek/Kconfig

> +config SND_SOC_MT6983_SOUND
> +       tristate "ASoC Audio driver for MT6983 boards with TDM speaker am=
plifiers"
> +       depends on SND_SOC_MT8192 && I2C
> +       select SND_SOC_MT6338
> +       select SND_SOC_TFA9865
> +       help
> +         This adds the ASoC machine driver for MediaTek MT6983 boards
> +         with speaker amplifiers on the enhanced TDM output.
> +         Select Y if you have such device.
> +         If unsure select "N".
> +

Does the MT6983 sound hardware itself really depend on the MT6338 and TFA98=
xx?
These are external, board-specific components, and I don't think the
MT6983 audio hardware block or driver inherently depends on either of them.
I think the patches for each driver should be sent as separate series,
and the MT6983 driver should not select SND_SOC_MT6338 and SND_SOC_TFA9865.

Best regard,
Akari
