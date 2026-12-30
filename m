Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798627091;
	b=b1iP7y9NTUe/vRIQtZs7hokYVXq2nHfA2cdTcx+IgapNVM4S7HYJ3wZM1g6U+qAwOWRF
	 5DHyWIpR5Dpnl5cKlAeZZPIAGRDd2bqZwtIrTFONBV7ZAx92uQFjslo5HnzADTUnXS6rp
	 jo8vrEDri3kiYl+zYKh73SIX3mw2VyOzspSnB9FzBIP1KWOlnWGItXD7cIdr8E3pY0+uT
	 iyGRApct+2Xax32d4TzJehXOmDk2DrxZ5LnCrgN3WIvCUoxRAONC6CrFgYdzgLakMkDQo
	 1HdSjGb0aNAHb9ATBviFpC9l7aRa1Hhn7tc3CNo3cdYLvTfvEH8oGKwDunCUZXsnF6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uaMGGBMCeLMZ5wk1GK+j9bksbefPXbAjF4aDoy7YBWQ=;
	b=Sy5nOMP6u4S0MRT2xwHNDScfPTu/XFeeiPVsW1wd0gwGG/THVnbjfi32hSgfi1y5cfUG
	 OQr/n+8cLcxka0dcMANzPytbE3zMMUN/8EPpRsZD/EPxcR3zdEzGulEe4Jyc1tL4pKL2h
	 m8VZXpY7avx2rH1S6shniugpsa0XUxrwF3lMoU9c+5Kl+ahKaS2yfSoPiRvJzV+EUajB1
	 DFaLvvKm++b+kJOzAOsULgUCun7GpfSWj6iKoV3IOut6N9MY/1TxcyU3uCCB7hItIr4bL
	 8xaXIWsyYFMjoVdWsJfhXh1WgWrZZDoG7DmHwz3eRoLXEA8RpU4mVmUrH9NM3KSTQng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sC7yfP6Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3B4606A335
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 10:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA3B4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sC7yfP6Z
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5588e01920so1091222566b.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 02:38:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798627089; cv=none;
        d=google.com; s=arc-20260327;
        b=gzveWNPHpNJACdBjYdxHSgUtAo1Rhh35whIKiFX5u0zBcP9DtSnT2rPuu3w0H/Nt/Q
         uIi3y9AJ7VgRfMw17bMfRoVQl442vqyEseTTAmevkMoQ9raUyrPZCUO3DlK/p+Mc92u0
         x2ZC4iS8QgOvNw0tJD8FXy+oOMUwB0sIVvPQkcrzPfjC+R3uQf2PlBAhM99Eh+crUPoF
         845uc3naRXTeOtlI9ZMToo+T2sVSlnWLbeWC6F97dChCVJh9Z7UJOTHh8UdN4+58se3/
         16Q2SfDzkp3POX2dkG+w3AzVEEQRFcDQ+4rSh5Rmzyrq6MP0yI4DDkW4KLQn3xRH4/ds
         M+eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=uaMGGBMCeLMZ5wk1GK+j9bksbefPXbAjF4aDoy7YBWQ=;
        fh=HJW43ADqzFCQaX6NGsKQlYc9qQ5fEtTOB5YrFmDiQ1E=;
        b=QaW0p0T7xJe8We+e9LqTDSXTeINM8HjhoerUCnY+28oc5P2FpMGoYqwOmaSESZAVyc
         61/7wBY9uYTAVY4RtXyWv3PdeKnUxtYdoqg5hIG2GlnMu7aPagYXRO5xM8vHyKc4czh7
         KcuuupcSkxrswPa9uf6LWvtUl0PZo7iZiZfZS6Z48kfHr/SGILkPh9oBxgbKjGsfPatq
         H9/CD4fts1MCwuOs9zz2KokC/eaUeVM/5rAReamSTOC/OyL37FsRWerisUaTRFl9IFgn
         9DmerBbRJT20JtnXeVHn8mtnc/ihASt4gqU7jWl+KCabnerj3ycaWDfolHq9lVihVAmG
         9rkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627089; x=1799231889; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uaMGGBMCeLMZ5wk1GK+j9bksbefPXbAjF4aDoy7YBWQ=;
        b=sC7yfP6Z3iM/PE8JQFJ4wlhUqefUPualojOi75j6tt0fZrBCHnTxKKBU5kPXoObWO3
         bjI+Tybuy87cF8naiDgNQbScFsl7n5Rn9u1aeE1iGJ/9RiJbCrI08eGHKtauXiwSKFRM
         lveFp7KuOgwpRu7tghnDc7lBhzQEmY/LO7zr84Tp50zJ8/Itd2CBv041lOkDVMWi2WFB
         bh0KPtEZn60xmibgbop7mc1yG2OXMKOnCLirCB1Q+Pghh15wDYF/SY4D0+nh5PUtEejm
         8Mbr0EwGfmmzWeQlifuFHFFn21JGxusP5NvOsTAdci41xUFC6FmnF/7c3mV51csSZXM1
         pJiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627089; x=1799231889;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uaMGGBMCeLMZ5wk1GK+j9bksbefPXbAjF4aDoy7YBWQ=;
        b=M9vAsG/9+oi08qOgjzUu/zfLWxg8ZAWoTfDMkkr3r8BMMJR48k3DGUKUtEnTUJa9Ul
         tdTiTpxtwG4vHFAagalMu4cGEDvJl3Pl40Ea5kcRWXvULl7d7po/f3YlSVtI7FYmhABH
         ruRBqjx4jaimJWCXqvM0X7PHcdpvAxzq1m8zmWI6RscSaK1b8nShgGJiJLvQo8dHrvP/
         hkFk16ZChJ9U5b2b4o/ptHUjj35W55ymE6O3DvkJWPwFshCkPdyjepo368Qs4VFSoMaY
         ytQvDOPdJ8dTXpE8DANWAfC08Y1bgP7F3qyrsu/V10B3GaD18xETwZ944NV2XLTWlw/O
         3r3w==
X-Forwarded-Encrypted: i=1; AL+hErH00IOZeuw1Z97kmer+C4w7JWiN1uFlQUr7RbomoK0eFr3aKUAqI+p82y5YENMztKHXQZB5F26fCmtkrmc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwcL9RV18HsYUJijaIVnujr38rzJynkMSzuHuVKL3uOLXeA3eV
	pYrB7ZXgNno7U+rYe9tUvR/HzvQ2paG5Sd9EOJtD70Dv3RDePL1BYB66PNjT2EXu65bQz9qpLhD
	ZD5Hm/btLgbC0iUdERd+1zZj9gOGd3ig=
X-Gm-Gg: AZFdTZd0eb1hb+6Nkc6UwX3YgBei/3+j9wVWcNzKfA0uFlyO+5bOBREINu9qKE00MOn
	u4L+xXuHiKMtJX39e3ojS29/QyChGSXdwWvm4MQH/per1aeLdwqF7gxDop97YB3kHQ8ONveR7iI
	ay6+RrMU8o/2m2KGIFO4AQeUm7fdZcW+rwgwjM/pCQVMnLrMdrFB0P8MlZcl5BYHQLTkL5P7rAR
	TSb8QYYKmLexFim+rmbPMh8loQzpT8NHWZgIvF/8vibJTkapjrfnPAoVNGlsUA6l1A+0XRHFbXM
	5cNdpLxa1PhjYM19YlUTNj2uCbGjGhcOVV/dr9n4Hboey4lZi7mtldGf001hM8kTdgrvXUA5bOc
	QdB17hk2Dnfw9y5YxO4zWMNB515cWIJ9Qb3CJLKcQGp6Om5tjS8CLtIPOXvYvt2wanYayAW3bEZ
	T+1S96dYcATlWdoYtr
X-Received: by 2002:a17:907:d0b:b0:c50:8612:d441 with SMTP id
 a640c23a62f3a-c59ea8266bdmr1565050966b.21.1798627088875; Wed, 30 Dec 2026
 02:38:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <9d1c4cee-d768-44a5-8a5e-bdd666391f53@yahoo.com> <e03b873f-22d9-457a-95e5-c7e09f14b21d@yahoo.com>
In-Reply-To: <e03b873f-22d9-457a-95e5-c7e09f14b21d@yahoo.com>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Wed, 30 Dec 2026 07:37:56 -0300
X-Gm-Features: Aa3M54qA8B4ip1pX31zQFoK9JfNhEQgsBKyoq3xIig6yu52r6aB588L83jhJzDc
Message-ID: <CAJq09z5uP1NaP9GWmha06Xkpg0r_kOjt5oU9NCRtMq=yv45ebw@mail.gmail.com>
Subject: Re: [PATCH net-next v25 03/15] net: dsa: realtek: rtl8365mb: refactor
 forcemode handling
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: linusw@kernel.org, andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, 
	davem@davemloft.net, edumazet@google.com, pabeni@redhat.com, 
	linux@armlinux.org.uk, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"

> Move the external interface force-mode configuration behind struct
> rtl8365mb_family_info, so that family D can provide its own versions
> without is_d() checks in the shared code.

Versions? I think it should be singular here.

> +static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
> +                                           bool link, int speed, int duplex,
> +                                           bool tx_pause, bool rx_pause);
> +

I believe rtl8365mb_family_c will have multiple function pointers.
Instead of forward declaring all of them, forward declare only
rtl8365mb_family_c and put rtl8365mb_family_c down the code, after all
functions just like other structs that reference functions (for
example, *_ops).

>  static const struct rtl8365mb_family_info rtl8365mb_family_c = {
>         .family = RTL8365MB_FAMILY_C,
>         .jam_table = rtl8365mb_c_init_jam,
>         .jam_size = ARRAY_SIZE(rtl8365mb_c_init_jam),
> +       .ext_config_forcemode = rtl8365mb_c_ext_config_forcemode,
>  };
>
>  /**
> @@ -1649,9 +1654,9 @@ static const struct phylink_pcs_ops rtl8365mb_pcs_ops = {
>         .pcs_link_up = rtl8365mb_pcs_link_up,
>  };
>
> -static int rtl8365mb_ext_config_forcemode(struct realtek_priv *priv, int port,
> -                                         bool link, int speed, int duplex,
> -                                         bool tx_pause, bool rx_pause)

Keep this function as a wrapper (as you did in patches 8 and 13). Be
consistent in your designs.

> +static int rtl8365mb_c_ext_config_forcemode(struct realtek_priv *priv, int port,
> +                                           bool link, int speed, int duplex,
> +                                           bool tx_pause, bool rx_pause)
>  {

Best regards,

Luiz
