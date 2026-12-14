Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269354;
	b=RNuSaD5X44G9cQInjAomknTuVPLVurZZNRswsZvq6bZlmcEUJ6A0k2RllMuBCQseabJ/
	 2mGwJfo8sqIJn1JRHhKXvi17g2RJk2ybGw5t3wTSfeUvaIL3Qszky55D41mDUb/2LULug
	 vt6QAmESa8wozjuVm47POM9bmO2mV7SovRZBIfYvH4BH7wSbaQ5DyySDzuacCldQSyIbo
	 zStZgtCTtkVK7j2isaVwIDKAAk+uK5vkNkcJF20HuHQH29C/S83ukaYAsTVYNH4irgfBx
	 9bl7eGnGBZa8ZkOVC5vlQwtFq7qNHcWo/lh2f1OREN6LpyGuX0MMqyO2Y9OICJtYKXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
	b=wEldVvHzvcDplKPhWDqh6HRLOzLl1DwX4UNsNcuDMIcJanaNjAepF3hfqCk27i/Qosdg
	 7h/lZuQYF4BxnE6ht9EKRS17S2vg+Xm79nnUN3NgtmuSMQ9s2mMIDPG+PLixpz6QHs8V2
	 sP0kf2vXUKPTbe6T8I7i1gtjzOT0dwQ1vuNCY+5N1xZ9f4/Go4otZ4PgG1ADWLK4r9woZ
	 fyna23qTEGZUn+Rss7sOIy/u0mQ/6KpHqz8nVzu6N+dDZ702WV9mYrP1NgkAX8m350Vr8
	 HtBUD6kWl2FACEnGO7NUofH/JBc8r/6FPMg4xuaiy9oH6x0a9OtvrWLxywR55z8p7rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLOfOaC1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5044F606A32C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5044F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FLOfOaC1
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-6806c12999fso1626638d50.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:29:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797269353; cv=none;
        d=google.com; s=arc-20260327;
        b=pWjcNbkTyibyFKWDbpTME34uim7enIdCw0rtEhARIWymye3g3XUF6wLYMHg2mn+6RI
         DYbIwHubzTUOt4Pli3tU8FJwmhn1IS+CekJ8S8LaQD3ZVZVyNWQPtDdvhsOn+ZP/OIst
         cj3+vAgNavvBZiB3HLOMZwSfRUVB+I0uOXg24Ig8BmH7RjRmsRlH9ke4NcoQkkRpxA9J
         e4incJCZicY2L0YVS97B1o3oB80VaXSu32HSEbjcBQwhZwJZvg4QsQNoPo/w0VRAypTa
         G0bKehvPvlGkYEFaS21D4UnoImg1asE11BIYlt+p5yJBqLC4U5gkH/J3QMUXsc8K0CXe
         2dIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
        fh=9xWN2Ih+l3G2upjn3fi9gZv6G5MdT3shYWc0jsn/nHA=;
        b=ajmCjNWEwJ21IJdfjOx26dMSwK0ypnWL3pyHAhJgtxzfygYg0WLFowjusi5eVDRLXA
         9sbd6jFo93YQ9CIw4oakeexKeFCv62Q3QSr3DJ9wKEZtJueZGWk9StAfTNvHXGN7ohhy
         4Yv0wpBXGBNVpLhmbr643+ZsfFDkILo6zMyMfS0Rl3HOt+zAgbmPvNSGnp2+Dtq8hFDE
         tiL1OIfPtZsTBXB6LcQJTOKkycoR/i3nbmYIhIOMoUACqWaK6OCHhXuqUxqWIS+diQf1
         MCy2gR17q2fh2PRXKbAECjss3LBQZx5vSC7c4F00WqNOVjsGKTNafqxCto7cx+a1UGLC
         IDFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269353; x=1797874153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
        b=FLOfOaC1HxorwTUKDT8KPbu222y2WeTDfN925IA5fjpO/OeaxCDdk1qxrCKg+BfuFk
         waE5DAvpgX+muq2tfFp4N0qnfLapXVkV8v9/oR/oYmLdBQKOWARqLRou2YrBTv6am2Rm
         wbmgB2pMb0WwpTj/1kK2f2wAZa4M7JFWTCC+kk0P66lma1ePVoq2Qh4KXykIGZwDYwFN
         7uRHVd/jz2lxmXiH2lPNhePW82qA7D+ix/yGdoKxnHjdwDLQyGGJNMTk5vgUMjigG/nJ
         NzjKB/Sv5w9l1ONudbATCR6/s2z3PAqR47BCCVD+WneeZly+VzHptSAD4TDS8k7x1A1X
         EXEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269353; x=1797874153;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OAglrR6ffQxyIIM+Nwmksw/xcBC4Tk3q2U2c/GJhAVs=;
        b=rPctpniBo5AiQH1AzZllvmYKf3oXJ8Kyx1sLzzYrOgrZXdJ8+P1HavJyj8zbFBQtbw
         Nu1Q7/3639A+yK8XeQ5L7aucoxDDpyTnj/P4D2yq6Uz2kHh8nCFwjp+GbnF1766YiLZT
         eLkZVUyb/4YjxKHji078p8YMLNzavNZ9BZ9dePcgZgLp2c7DGtdsvdMdOFIGYO/aFfSE
         8zmcXTnyI73/7PuOyDw8IHyK+3RpyhYxH9bdN2yO3mShyrkGlJSYyTmi+jInsmfE79ZQ
         h9irg6G09shfpNCTVxvE5eBNEOzc7N+lVjzx+aOv2xQFBZ27lhj2NyH3cPrOZLGZJF7C
         r+2g==
X-Forwarded-Encrypted: i=1; AL+hErEG3e7QooXyjg4bck0sUpd2DlTYI0VvIC1LkEwpTvpXMTj37pOeEahmWbFj7BBzLHW3XSF5yR7rmBZuRu8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7YZCNsdaESUkFw+rynUx7bTnwiVy+qtRa+ib4Z2wlpL1OfWsi
	psX5HlwsvE//G9eubmnZjIyAij+vKoqs+yJ938ya4ND7mhDDiZR9BF6NuWRH7ZfsDSE7JIG79EW
	nR/SxkVq9eV6Frz9QsBitWPuAoC/y/4I=
X-Gm-Gg: AZFdTZdOzCda7YkM4Wuk5fIu0gPWpWDXa6YrHXWSHYxzCL5DvgrgPT6VeiovI0XOUs8
	0Tu5KLjk0719e9oZrUpJHEej4pQIqpdhw/mMgkg4zHtFty9c743GqNQpv2Gtm5aTPLxpN9ukJlQ
	D3hBiVivWv+FcrrZSBi6Hy2kucHQkBKUMOT9hYNpl5OxlkSBUHv5RVek2zu2pU4dDkcGsQDa8OJ
	WLxIybjfV7jbKExQhxQJk1VJ95Yu7HiaTYnMj2xr6cFXmzEWg/8yblgPjWQz4Lop79MORp5oLkt
	cAWHuFvswQ4PUmxQp3pHbZQswR5N5N2qneAPI+MPsdYwHc1myas0+a2wrWAVv396COasS/KAbvn
	Pk5AKPsZb1uK7wlDsraFob/lO2QSa0DfC5QkbXG+SlJYkjuXCrqf9kxDPiYEWyb08G+pa6De1CN
	rsVoaBYUIjmtoGGEw2G1VXcUTIgSMCfQk7BXhTTn7BcSEHjUtKlgYjkzdx41iqSeMPMhs1TkCX9
	FPCmTh5kOIHFAQ/eb+EFMvl0XupxmwThCpazlAaR3rPpPAUxaVaDrqfmOmBRA/ygtYdM76MStQA
	IOQGyBM=
X-Received: by 2002:a05:690e:169a:b0:67d:b729:eee4 with SMTP id
 956f58d0204a3-68064380f0bmr3587515d50.1.1797269353411; Mon, 14 Dec 2026
 09:29:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214170603.121255-1-gianfranco.mariotti94@gmail.com> <20261214170603.121255-4-gianfranco.mariotti94@gmail.com>
In-Reply-To: <20261214170603.121255-4-gianfranco.mariotti94@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 14 Dec 2026 19:28:37 +0200
X-Gm-Features: Aa3M54rnQZNIZHBX-jCLPoQzkxoCY_c3he71Pz_xn6E9RRxc0EyuQTEE5YMpnL8
Message-ID: <CAHp75Vf3YiLVMyym+afyNOin6qYWgzk95=-ryboTZZT8orY+Bg@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] gpio: fxl6408: Support optional power supplies and
 reset GPIO
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Michael Walle <mwalle@kernel.org>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, Francesco Dolcini <francesco@dolcini.it>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 7:06=E2=80=AFPM Gianfranco Mariotti
<gianfranco.mariotti94@gmail.com> wrote:
>
> Enable the optional vcc and vddio power supplies and pulse the optional
> reset GPIO (minimum pulse width and recovery time of 150 ns according to
> the FXL6408 / PI4IOE5V6408 datasheets) prior to initializing the I2C
> regmap and reading the device ID.

Since there was no support for it, just use reset APIs and reset-gpio
driver instead.

--=20
With Best Regards,
Andy Shevchenko
