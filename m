Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280142;
	b=cndOlP2d5/zoUgbaEMPYQ40um+HtwDz79MLWzwT/1Ukv80C7EaMHQ9mmZ/81aqjQcpqQ
	 yItkc9nZeIFerOJwJCuaCu7I+vPhcBZh/HuSyJ00m5csoRYpNOGHoDkw4ioWoY+zNLQrl
	 rog5gGuhIaHfXj/ma0KGJwkofQ0PUyG8hf2uQJJVNeuEA4qUWySgCW+YxS09+uiPDLCnm
	 JWnxNk0W/WOHs4pvHh8gqWWXfeMReAgtlh4FtmTmH3NeK3sC08xqjZWSL2J0OKr3uHdJX
	 EfUTnyncUjQl3mqtxpnejAKTHAzrFpnUesQwPT3JT5USsr7VBSroSFq5BcFyfiyUmwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3jUy27KikgBOXQ4wGCZUVdFWevGM9ZuuZg/8VE2Ltdg=;
	b=qFrZq3+/sTAJ0+uqxfgvR97A16E3dwBY3+Tib9fp7Ppc43vTI1k3RiCxPC81QCddCOk0
	 dCvn22d661O2UpMOxg3iGutSLs94lku9JOtbSFFTodj90jstLVNa4xXs26QifNzkILaFh
	 o7mrKDYSU6mxQMpS/4N5PT5IyKf89zXnD12wN2oz3+DAlX21oUXmCAPLHbdtuq5m4iFK3
	 5DGkb95egiA2wUaJvkTs2bpRkqsfXrj2Nzph/N004u73K39K1s6URFEhyDszTbPZp6cla
	 KTCwltusR4ofC5R90Q0ykOb1SrqV1ckkFUhx+KSvza5NLjBso3V7mYGKXkm66s0SG2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=R8s7gn+3;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59002606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59002606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=R8s7gn+3
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso10682f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1797280136; x=1797884936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3jUy27KikgBOXQ4wGCZUVdFWevGM9ZuuZg/8VE2Ltdg=;
        b=R8s7gn+3p8yB+f3uYLl5aRDxsT6/Sl44TjFkLKq4s0BPJNQDBvYvFqd0qhu+qBk0sT
         zgpK+0gHZUHRBNX+3qFVj8nSK5nWn+fj1GXQuiTiPXPBtBezHUsUtw8fbqjhCEUtb5C+
         3PSRMTDRXYlLSuswNQYDjsNo2qc7zMz4CxjHVGvE+5XbjEWsFSIeLTcTnggt50iUIyiD
         ocJbi0UvdKAyoTasFvdW7tIYhkTJ26SqQbvVKOceHkvEgiYxTkkraawj7mkuFiEWobev
         fqoRFwAD6S6tqhLEP6NRfH8+y0rJHWnxTAkSyAjcm41si74zVGm8WqNQNOgsO5cXwQvO
         5zow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280136; x=1797884936;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3jUy27KikgBOXQ4wGCZUVdFWevGM9ZuuZg/8VE2Ltdg=;
        b=SQNL53UJUkQ8NIW0db48PiyawYHVvtQCWS1C/QT1SStDwXtBQmT+3JUC91i/L9da1U
         rR9tcgN7UUmf+t8f3aA5GeQJcLaqNW/aLelEtsobYKGaUbm+aWU3jaGx/h6guHAM1Ky6
         gMFY9gnd0Kcu9kui6IwSnqxg3Fccby46EC4L2XL8DMe7qIQ8e2vPiH75LY35qWHW6Yg7
         gov8l8uZeFkNTpQhETtuSZJxcC9vG9elGdl8vlJn6FEi2DzQkoDnObOOhV0+YoqwyCmL
         VP+H7hxUpucMq6PyQtIIqCvj32QEwjyDQXT6Amj0nCdWDLxp7z7QuCR+WNrAtukwU/sp
         kC4Q==
X-Forwarded-Encrypted: i=1; AL+hErHDgghF4B7ZkskKoplUGlxiAnPHoXKr4FVzT7A553Jpl6i1XcwHLti98OfyQp0dNw9seHz4/F2wXCvHDkM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI+b5YxRCgCuTOaEngqKiNg33pxfhBNZUBzVjwekLeRQKQuaM3
	VL2xvZ85WkMH1nHIh06lSvZyWL1KNOeTotfIUjaWLdknIHNh4RMoU83tmMcSx7MaCMk=
X-Gm-Gg: AZFdTZdo2pTjuxAnqQxf+1Q+/IpP5pFeBhrSQioZSU1+rV0sNbHKq+66kfFpZ+uPNdZ
	H3IjUxa2hVmlC118vvhm9Py81M405FD23vFGnXyKVD/JpYOXwL2MhnWnkBTkj0Sbob+A2pbLGUY
	J1nB2iUeqBw8cHXpqkcCNF3cDfdYcTNMHmFeYbTeujjchddubxicMwHlzUoHaEn3Bo7EfrJ7vLb
	JLRfFH6wDuGLkY0fGeoRu6B0ZDPN9GvLelpjcVCH/SQp6FTr1lg2AhjOgil0RBD76aVuIJbfwBl
	5iF//w2obYuWssKxRJ1DJqJNxM1SlY7XrhpJMx2aJ0d0pvLaNZT6a5vjaaYrbiNgY+kTIUOf83g
	FpvBe5u7t8rqyrIZMD3zP++h3wohOmNdqtdANaPw5pXjjUIwArZY4iX2OBC0foWUx2RwvP0bVBK
	Xkfs+zZyF2ukdBJdi/V776zFOTPeUMYKpK7nhieXnxveIedbuT5cPJb9+K3La+vRTrcJXD8HS8F
	NrHyJo73/xr9p/kN4N22HycT2A8yukgS4l08HR4sSmtNTAbGBkmoLwKO8P2oj0HzRpASy7SP9l+
	5w4nT6gTtfCvdYU9YhkzDwY75LqbBwnhC+r1SM4=
X-Received: by 2002:a05:6000:2f81:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4e558334788mr13095857f8f.15.1797280136553;
        Mon, 14 Dec 2026 12:28:56 -0800 (PST)
Received: from [192.168.50.4] ([82.78.167.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e904788581sm181566f8f.46.2026.12.14.12.28.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 12:28:55 -0800 (PST)
Message-ID: <66bc1709-57ce-4347-8e02-4e8d25add850@tuxon.dev>
Date: Mon, 14 Dec 2026 22:28:53 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 05/16] clk: at91: Allow enabling main_rc_osc through DT
To: Alexander Dahl <ada@thorsis.com>
Cc: Nicolas Ferre <nicolas.ferre@microchip.com>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Ryan Wanner <ryan.wanner@microchip.com>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Mihai Sain <mihai.sain@microchip.com>,
 Manikandan Muralidharan <manikandan.m@microchip.com>,
 Durai Manickam KR <durai.manickamkr@microchip.com>,
 "open list:COMMON CLK FRAMEWORK" <linux-clk@vger.kernel.org>,
 "moderated list:ARM/Microchip (AT91) SoC support"
 <linux-arm-kernel@lists.infradead.org>,
 open list <linux-kernel@vger.kernel.org>
References: <20261207091603.37152-1-ada@thorsis.com>
 <20261207091603.37152-6-ada@thorsis.com>
Content-Language: en-US
From: claudiu beznea <claudiu.beznea@tuxon.dev>
In-Reply-To: <20261207091603.37152-6-ada@thorsis.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/7/26 11:15, Alexander Dahl wrote:
> SAM9X60 Datasheet (DS60001579G) Section "23.4 Product Dependencies"
> states:
> 
>      "The OTPC is clocked through the Power Management Controller (PMC).
>      The user must power on the main RC oscillator and enable the
>      peripheral clock of the OTPC prior to reading or writing the OTP
>      memory."
> 
> The code for enabling/disabling the main rc oscillator clock is already
> present, however, after the at91 clock device tree binding rework in
> 2018 (kernel v4.19), it was no longer possible to hook it up via DT.
> 
> Export the main RC oscillator for all SoCs featuring an OTPC controller
> where the main RC oscillator is required for proper operation.
> 
> Signed-off-by: Alexander Dahl<ada@thorsis.com>

Reviewed-by: Claudiu Beznea <claudiu.beznea@kernel.org>
