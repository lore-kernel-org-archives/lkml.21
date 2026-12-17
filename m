Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533693;
	b=YYreFNwqRud+GCtM/eSIpBYwv4yFOqzY4eUlz+SyNZGVsRashgpJbSL6opAABngHInZ+
	 ssIJLoMtuIJuVT60FFSLPlswAqrt9/kEEVwdgDZ3lq+zfyMp6ZlKDus5aZM/tHxG+caIW
	 c9GnXxbaf2xtpVro5XhRTFkLEYr3nZjvwjz/yia+vfMCAyhLPANnWmjq7EJOxYl5L6PSN
	 ilZHWhvfs1f/sqmBTtOs7yQ2EYEFqY0KCyT4qhr9lDDI/bAYoU+Ud7z4zJcgBTZtdLpC7
	 n25c1o+WaSKO6qEH3YUx8ufMoC7+wwSSeAED5fshN6DvB5EeM18Tcq5uzLU4pbpmO/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
	b=w0+WbYfVEjaSw4fHERiVzts+oydLBnLpw1YB5k8WlwsYwKMiTAluRNwtMM2lGlgnWSy2
	 YBWYglVw71u10I+9Lho5vxZx15/3zAuA8WUc99tds8RSChMqZwKcc3ZFfiD0R4mnwJlzx
	 Zjl+ohWOnUJFEE5PJ9TqjwRIzwtzs9gKRecg8H07nfRV5Dfvh8cZ5fNPgfUaB5Jf96YMP
	 50p/XPy2tACjImFjUoGWvwQ88CAjuuQfREAQ9gegGF8Cn9IUqyPT/UBDAeLDbbTunwvef
	 pUApZmY0RlZ+OJNZf6Fqv3SrFeDSXXu49uRiXkowQ/C7vi663YIqHCzhZhRia1gULiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaJ8KmFe;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3309606A692
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3309606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaJ8KmFe
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so9105845e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:54:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797533691; x=1798138491; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
        b=eaJ8KmFeUD0/Adso9KCyzRo5NNYLJvKTWyG87tK1/BHQ7J86BX9kOXfnrKDDz3qrs2
         At5rng9XIKfO5BL+ppHlAyJUdvsC3Y0FeE/+VahDv7l39QXquPcoG24Mc+XcWckpjD2/
         xfk0WdC/MJBGdeocscKc11j1ImdcYh1nOzPZO7GAEnFL/8cNvBe4Vnxk4jPEMwjgtmqF
         eXq7NMxog4PxV6nfmEvY8/c6MF2KJc6cZaEQ2oaLnpqzGexYT8syGJ0LLszOA7IKL7mT
         62GpRhDvOtWugBTfSFgnEIrhK4mXCvPII8MbX7ERDvNzhM1x9IkFKN0AZluyIaI17zaf
         7zuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533691; x=1798138491;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8IisWScpWJrZ7ZbEzaoSqqLh83nWcuagMwv3N6n0sZI=;
        b=qcZOBXZKpwzOMJIzZSX90fsrcyGQ+j5KxHXeKxejLbR/k2EL81/0Z1OpwRdbWwGNOq
         as3txDFmFHmUpFJTVvkG+/rhnyXNlnUAKFVeA7qyjopVQEe87AwsPql61y1Kg71VDwAg
         K0/3/7CgYDUdsAlLmf/4lS8X1pJJCK+J20tIEwBBF5m91Yhu7k8KbhYmNXQHTA3MJdD2
         tZIRqT2tT/6ySw89knX1eNQq/2fr7a6HYw5l7QLO++ZwOHfSkluiP3A4Oy3NV/7P50HV
         iyl6tVwQGJ+efK3NZJpv5UaiiZY7Vd/svsJCSGMmUkwc4RDye3E4Ue8Enbhq1VkWdvCP
         8Dsw==
X-Forwarded-Encrypted: i=1; AL+hErG19yaXLpvZo8XiDBqhUjl89WAPk4h4+mV8RZ43+OkbHPh+ZJ5YDSKkB4jfSoXwfWvPdK4/M0e8aQX/Na8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcUvH2ULvUuS/YeraM7hBdUMhBD+YC0vJUF4NDdEi2RacOgdWa
	oqlqwW8BQvDQXfQ6TYgCKpluOhBylf81Y9tcEwJYrjfYnyXUYNrh1K+x68hKPGkEaQc=
X-Gm-Gg: AZFdTZf8VLLYj0Ff/g1Ole/va2r9clwTuib/imk/SNYecFupLlNORXHv17DnaA07VU+
	lVrwI+wXabeuJ2lLTRN9tu5fFH79sQUBZDH/xbBxjXAE0dhvtkJF1WfqFjUzu+/FGTQRdy+uq3q
	bWxiZZAHQym0kK9CirqE95bNVNbpfiT64580wnJ1lRpTP3fHnTG+XEtVauFCUkDWBSIfMxkwHak
	dcI82gEv9PgL3HzrVb9uU4TkIguOc9C1uDJyQr570Qa59Di/V610yyBcJZG+7WmKVa4WPfvTIbD
	QBBmubWP9C6KGPu4Ywh5v3WQwblad0nuUmGN41ejNrp2jkk75P6p/LpNxOtwi+IRDFjb7qSeiP9
	l/YUUp8IYwi1mCCvOVhgwDaGuYQ+Byz0RYnW6e0Ah3Lc3qQqAUKyMQege6cPHJ+xKsVfm/mg2xx
	NHf1MzBSH6uPRzMHnJ6TEQPU+49HZSHmzU5CQ+yj48lEuIvjrCR81mPt0ggVNa6XeYG181gMOaF
	0056iU87djEoGGvoviXHJ7bVgzIbdySrW8c1C3REOvu3Dy55vjMvNhwh9H4PKc/fxlXdUKWLsBt
	8PkXn0MJCvIqQzOmqBxK9iaFa/U5XGJpEZA7SyVimDoY33cfQHqeTnFoZgfMgl/AEjSQrVI=
X-Received: by 2002:a05:600c:628c:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd9e0badd5mr58796155e9.15.1797533691362;
        Thu, 17 Dec 2026 10:54:51 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm6367189f8f.5.2026.12.17.10.54.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:54:50 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Andrew Lunn <andrew@lunn.ch>, Alastair D'Silva <alastair@d-silva.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S . Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Samuel Holland <samuel@sholland.org>, Maxime Chevallier
 <maxime.chevallier@bootlin.com>, Maxime Ripard <mripard@kernel.org>
Subject: Re: [PATCH 5/5] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro:
 Enable GMAC0 Ethernet
In-Reply-To: <9d53ad67-33c5-4626-b98e-98c86393ecba@lunn.ch>
References: <20261125130613.4191841-1-alastair@d-silva.org>
 <20261125130613.4191841-6-alastair@d-silva.org>
 <292b18e4-dbad-42ba-9f1f-cfbe2af52148@lunn.ch>
 <20261125211335.719843-1-alastair@d-silva.org>
 <9d53ad67-33c5-4626-b98e-98c86393ecba@lunn.ch>
Date: Thu, 17 Dec 2026 19:54:50 +0100
Message-ID: <1jpkuz3fgl.fsf@starbuckisacylon.baylibre.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On mer. 25 nov. 2026 at 22:26, Andrew Lunn <andrew@lunn.ch> wrote:

>> For v2, I will switch the board DTS to phy-mode = "rgmii-id".
>
> Good.
>
>> and drop
>> tx-internal-delay-ps so the YT8531 PHY provides the standard ~2 ns
>> delays,
>
> Good.
>> while keeping ERXIE = 0 and setting rx-internal-delay-ps = <2160>
>> to compensate for the RX clock phase (matching existing dwmac-sun55i
>> boards).
>
> Not good. Please fix the clock inversion. Since this is a new
> compatible, there is no need to preserve old broken behaviour.
>
> The majority of boards should not need rx|tx-internal-delay-ps. The
> RGMII standard says there needs to be 2ns. phy-mode rgmii-id means the
> MAC/PHY pair will add 2ns. That is typically all that is needed. 
>
> rx|tx-internal-delay-ps are only really needed for badly designed
> boards where the lines have not been kept equal length.

Hey Andrew,

First, thanks for pointing this out. It allowed to unearth something odd
about this SoC, though not really in the direction you would hope.

Here [1], I was telling you that the PHY strap should have put 2ns on
the Rx path but, still I needed a 1.8ns delay from MAC to make it work.
This was not aligned with what we were expecting.

I tried setting ERXIE = 1, changing the clock polority, which is
basically worth 4ns one way or the other. Why this, on the cubie A7A,
no rx value between 0 to 2ns work. I pushed to absurd values and it
started working again from 4.68ns to 5.58 (maximum possible)

I think it shows that the PHY on my device does add the 2ns delay as
the documentation says. This SoC, somehow, needs a total of ~4ns.

I don't think unconditionnaly setting ERXIE = 1 would be wise. When
a PHY adds the 2ns, like here, it would put us in a tricky position.

We could add a 2ns offset in the driver, so the value in DT make sense
but we would have to make them signed. It seems simpler to just accept
show what the HW needs (1.8ns on my device, ~4ns on the one used by
Alastair)

Please, let me know what you prefer, I've change the driver accordingly.

[1] https://lore.kernel.org/all/1jecec3xnd.fsf@starbuckisacylon.baylibre.com/

>
> 	    Andrew

-- 
Jerome
