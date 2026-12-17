Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797512169;
	b=DNP26ThIN4+3Kc5acpo8MUVeFObmsuYVqJ7XiR3Ca1r3wPoACN+X12WUP9nPwlRjc8pu
	 lrEZSepZiqw5yneMhGZ42DnKw70Sa26mWCavszQTAH+U+q85kl6UU66SjSqXQkp3SdP0p
	 RsmUwBPK1lBbwyVW3apw67QiLXx+/FUx5PsOUevdeIIKznvRLRmayLLDWjI6tO+t7bmY/
	 9XuqZl2tAxfdOheSZ5GAZq/Z83zLKxcNkijLcHUVjPQdhlZI7RXEgjGSt0OCvKQ4BH7Qb
	 fwiqjG9z6TJxf0DJq8XHqRCN0fCNInWF6OILVXjOl6uVNvUskO3y+cHAkW9UKO2V40w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
	b=t1w+D2zlAHHB/22Y7xKxnV9xGxxbginDoNgTgriUADDqs9e0IhiHGyEt97ySIwSJKA8D
	 esG4WNwUz5HlIxKndyXyLw1V6O5wvwGaGuW+NvTQYN8Geq8x+U5Y/aGSXnl9ivN7HQkPY
	 j8wy05q70BVFB4yB/RNVXZfTv/cvNOgQl3e+kvXCIt3H++lHedhmXLLlu7m9/pl/sEYMh
	 DGfFiW8viXPJq+tma05bz5f9aWIHKWkmeHjcH7e32P+LfhF37nOZBq0zLSbXcICVoDOZ3
	 zRvBqenpaX0TeW2QqDTVg59RLLrpFOwogQMB55xFTwdVsDnUlrcpUFgffeJi5NGXxQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSOQQWv+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 858B5606A32C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 12:56:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 858B5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PSOQQWv+
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b00573377eso5561511fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:56:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797512168; cv=none;
        d=google.com; s=arc-20260327;
        b=RDo9EYLbqJ/U8F4Nlv9j0YXlpu8QGcz30uaP5e9ApA/rcA+XNZRrRpWLuLn/2dg3UB
         jwmSUEgGhSSrganAs3G1lqv6E/N10VcZvtuqYt5jneKUFpqeI67BoKrKwuaEft63VW9w
         Mv0aGpm2ufBooDV9rN8GJdnmja1CwCAL1Z2i1OH9pB+Z/tBUnVi4dyfMCTZ57tkACGEP
         HdrbbxDeirs40ecB9DvcWWk6c0OUiNfDcumWZMdeuIXMjbWKVn7F6MZcyh3h0Eb9SJR+
         gDVVkCRXF0SAaIBVpPutiVc9sd5fcK0WZjFOnNa0WikrdlFa/yF2b7RP5sRx+kgS0vOz
         ByRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        fh=ELmeaJKXRgfx9MeaDSb17YjFMTa1ZlbRTGqLbOiwJqA=;
        b=F0cZm2F/Q1RZZ+HgMnJKJ1osj9YI696o+ZdsrcyUbcMggf6+zgTkRstsABH6E7nAJD
         WRrKZK2KDCc5Q3QYXJjFVrwGgGFgHd54FrL1w3nTw6WhT+vYWi7zf3obgXcUyr6rHwmi
         QTZpgsaC3okqi6TRidsQcODEA50vgpwxPOxgZbdnVaENW6aY/7913fD1f3fNFw3coO5D
         2hOQt7u08JzCScCio13mo/TB0QJRAH8qu6sl+8TwRwqNcNcNtwAciu8qfSFWRbAVaN5V
         9uQshGgQ6DDp/fWyBwqdB+D7lrpP8fjBNLcRSO17WEsIlQF6AsWZUsHQXQ6go773l9Np
         EETA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512168; x=1798116968; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        b=PSOQQWv+l11+dQ8kEjt+GxczVi80Sw7SbNOKMT/4DE3BitkE0vpLhfmXi4RRQmeH5Z
         g/eroRyPq+GS6Rc0uWCAFV4EbtrjOcuQfu1Rl83jYMnatS0vacDg2Cc9p1iWZESzNBed
         V0k5j4BjRVZ5B/4/Dyv1Smzb4AMzGnkIPfKqb86evqG8nlkpglz3qkkdqA/2C4AO/sbz
         3hDop4U1iMg2LSyYUwf+IorjnVeHt3sMFkf4eRlK5y6DCuyY0u1b6i+3E8pmMo37t+va
         n9tPhYba2aPwGl2bRnOh6dntIzAMey06eLQXhshrwUeMIOUvPJxDxGuCPfNYlBxX03WH
         GTjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512168; x=1798116968;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAC7QZYROPXyukpIESYfwbKZxRQsXrBN048sWUkmc6k=;
        b=PwY4Cp6ScZnFYaMqDXkUW8F4N+K9N6TbYqbHQlZ+W9FXerFDHVmow32YZu1JiORP+C
         UGhrg9VSOnlGbjn+oQC24ZopMhlQNI0g2gsBrRzowgvez4AkEsm3iG1daQ/2w4Fni5DS
         /vZJSqc5wQurMt/Ep049ZnqCjEQJFGg7tt2nopGqoI2uRYuSKAMrwlaQ8/Egstn63fVn
         XjWssWIBHDod650TKJYmG7axVyKSP9n9B1eEs2vQaEsBd9WpJ804lB3KiubhUmhxn42i
         vV2YLZS+ZrXIyZCO1wDQR2R1gGymavzsf4RQMoMKLs3oghoMe9dBxmvHrBiXMAtAD3Tf
         u6Dw==
X-Forwarded-Encrypted: i=1; AL+hErHsucsD+OOO7s02ebhHHcxozN+aHwF/ekgsdx9w4eNLTydJx/RvRUb3Dv0rYGP4S1EbRVHxCMOjApI9lDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+X0k0x7MBVUnjSCQnZtuMVbM1YejRTmhzvYRooAshnrZeZOOR
	FRDxK/uXaF5qGEuSdMoi5ApUgT2LcEBz+GwMwWUqUhVQQEgGkh3vqqw3c6mSs35NbpACrMqXjUp
	ghoQVNCSo7SaobCpDSNLq6nPYKp7N8uc=
X-Gm-Gg: AZFdTZeq/zd+ha2TUH6KzeA4NMFZPtF5KfCjml5P250Qxc0xErsQjmy3O8JKIjVURWu
	nYfHyYJ8pxDQgzZ6gubx+7GqxuyU55eGesCbb8TSvRSbweHVCfCInW+Dzoc/W2DnjqZpxZzjW9s
	k7333Cu4Wzsj5gDOgQTq4QmXGlMZpgmmKKInaD3FQGI4L26utivTdyqEHBqxGdNPiGprN8TbIMu
	AJb3mofmeIgbxoBn33+i9BT7f70GItitufJJVr3qI+Gbb5gmYmQjgwL1ZrLMXrh0mIYY8SYH29m
	ukoaRpC1gkfW6N5G5SllWWJrMui2g8268XRKu/20mzEG7xSc+omlQkM6/jeQibwiSMAXjvPnMOL
	g0kQe2WW9qvue5o+8tIlAlGoh5c9zUvb+hWCgiyhpB7YyWcqZeN6m/trmkbMA81kTQYejxeS70J
	YwgBRA4zV0MrXKn0TJcliOzCFGyA4zSMqA4TIgnL2YYgTuDTQ=
X-Received: by 2002:a05:651c:2546:20b0:3ae:6f2b:6caa with SMTP id
 38308e7fff4ca-3bba5b02ce1mr3542291fa.11.1797512167582; Thu, 17 Dec 2026
 04:56:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1797508448.git.stefano.r@variscite.com> <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
In-Reply-To: <d4259da750721574b9b0996a0fcafd5be8bc80fb.1797508448.git.stefano.r@variscite.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Thu, 17 Dec 2026 09:55:56 -0300
X-Gm-Features: Aa3M54q1j3MA0yApAKKU03xTAeU0IuwqXqRelVgACOYIc7MXp4quI89XAMq9ESs
Message-ID: <CAOMZO5ACcjg67RScwkk4DCvG6mG79zhaEn8V4TCObcU5oCTMoA@mail.gmail.com>
Subject: Re: [PATCH v7 16/19] ARM: dts: imx6ul: Update Ethernet PHY reset
 timing on Concerto
To: Stefano Radaelli <stefano.radaelli21@gmail.com>
Cc: Frank Li <Frank.Li@nxp.com>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, pierluigi.p@variscite.com, 
	Stefano Radaelli <stefano.r@variscite.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Daniel Baluta <daniel.baluta@nxp.com>, Joseph Guo <qijian.guo@nxp.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, 
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, Benjamin Hahn <B.Hahn@phytec.de>, 
	Mehmet Fide <mehmet.fide@screeningeagle.com>, 
	Markus Niebel <Markus.Niebel@ew.tq-group.com>, Leonardo Costa <leonardo.costa@toradex.com>, 
	Antoine Gouby <antoine.gouby@toradex.com>, Hugo Villeneuve <hvilleneuve@dimonoff.com>, 
	Marek Vasut <marex@nabladev.com>, Qiu Guochang <guochang.qiu@cn.bosch.com>, 
	Shawn Guo <shawnguo@kernel.org>, Antonin Godard <antonin.godard@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Stefano,

On Thu, Dec 17, 2026 at 9:51=E2=80=AFAM Stefano Radaelli
<stefano.radaelli21@gmail.com> wrote:
>
> From: Stefano Radaelli <stefano.r@variscite.com>
>
> The Concerto boards hold both PHYs in reset for 100 ms and access
> them as soon as reset is released. Use the timing validated by
> Variscite for both PHYs: assert reset for 10 ms and wait 100 ms

Instead of saying " Use the timing validated by Variscite", a stronger
justification would be to add the reset timing requirements stated in
the Ethernet PHY datasheet.
