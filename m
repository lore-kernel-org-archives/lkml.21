Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466795;
	b=1czuhBrZVGdE6oIZBPUW9vhaRA4LbmIKLoQtExOeVwSWqrKuV17r67bfqmIkSw1o6H+l
	 Imjs0JSNTo7XdwUmvsr8G/dzPejE/KrH3uAOXQN2t+dRR5bzTsH+WSOhvMCM+J0JBHqZA
	 6+CYVQK0ulA+k2miHTfvthgv/IsbTx3ns+s0MGLIZi+hrnq3KKp9sIhE78qGkUPIFnj9u
	 pG1vjKJFiQP9qV2Y2VuV+GUV4TZ83aRF3z89iFCkqdesswM4LQbBW1C9wGyiKZf+32LZg
	 Noaqr9GzsfVkcwMwio9KN1PutMpKJCsr9aPe0kCVGxEZPEFHmXGoDQyYNTJru0QwRww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
	b=MGd30v+aOnDhJDYRdZp7PWIO3CPiD5mCMfoS7t2NXQIduOL99NFMT8WQiT477NBQaEUU
	 agYok9sP7i1hpyWpzUVfqj6OLRpJ8GGzlIvheGv3RQA/RsBq8w/UicLK0JRq9z8wtTu3f
	 afJ+4pbmltZ7kR2YfDJFbHqQXVbMGnITC8FkOipHKwVMDMl1xbu4MmxEjW+2wMBtxgzgm
	 w4Z574sA5Ydwb/dkSL4wcuAqscwYs1NGs3qpt9ic+Il0z5j+sV5sg9CVoxabck/Gbthcs
	 8/3qax/bSZqaX3EfOgcT6+LXyFhlWAS2EfCnB12IcEFPM6lS/LS9bVfdr/8Nerlx1CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5w1mabA;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41DC606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A41DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5w1mabA
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso97486f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466793; x=1798071593; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=F5w1mabAzd2rFcBMHwDCvsTqIOZKgtip6hqqh3njmFrhluDShk9IydcoOgtmLBsfzp
         dIUilpbqC0f3EMuWy2WPu0mdo1VKQ46vliPZyenFrGov1dfGqTGAjCP4ic1bB8dHP7yV
         UV5+MEMvbwDxrezNoI3V+4njFCiIrKmtFDNOUrft1kSwUiP6liPtdDYcULScrAd4MhGC
         ithYMMxUBR0r/NuI9lXCZ45eSolxnt0MCAVxoz6nYC2K1MrMrFxdr/KzVrP6KQGk+jJ1
         7GWIosvMx8dKbQJHdoQJkVAIa2LiJYsS73TnO/eL9MKGfzqOFxq5dPpefET0HLFAespg
         O0IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466793; x=1798071593;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=hPMN86b/LHkvpVUhXlqcj6oNs9jS+RxPAS8RLWGr80rOFBl+EfijGjXZwb1XKyqtDu
         799ec7/zmaUQOGQwyUGds0M2NiHkuWFlL4IZc1wnKYjNUe8QeX5nZKLtu4yvrLJPfTcp
         YgSEiCvZQejSBDQ+XcBzn3hbZdOrJA3avvu1/iV0UMeHXOA2XAwP40g2xqameEi6eFGb
         kFtVWiVK5Pkh/LXQleNnnekkBKAxlt+kAeGc7LaiE2Q10NUwa4UFc8YlhJfM4jeLBobC
         CbwjSPYpSmRYGkn7vQnodUYtS/elKXgm7JYFy6zgOSC+VXYBkmlFePnLT1/asT9OezOW
         GslA==
X-Forwarded-Encrypted: i=1; AL+hErHaJw89MXHqsKJ0LFCYFg/TtHbIYaQalJeZrGIow3xaFnhLQbvnm1gkz+aPhzlRodizn2QL4OqTKDJs1xQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhfAp/1paAgVHr3GfrGiJI5JaKa04F0tQXrCtaBlI+gxAE/vGY
	GSOqujVoro+VzIOpLv60mZ17BEGsxPuAileG5lvOlfmJUUqsaA3EXIlRppyzqhMwDDA=
X-Gm-Gg: AZFdTZeeDApqkiFLAYHv/ptohETi0Vm2WrhA/t4kbvU981mH5pUtncDR8zz+jUZKCqw
	CB+eqZyZSsM4s6VQCBIR8AoWya7R0S87NAyPCqPXc+EFHPtslUobjnW23tQn9+ZDCWZ/s1w9tef
	Ew8Ufk/agdYyjpOdivcfJBsiViLSm8fAhpxPlDohC+MZuk+P+qy0LXEq7xEJYbYY4v4Lyo40IgC
	3Tj8cUhTXgZ40Yqf5v/22VrcncPgiMjI2LD6YeNJqfyEyC62/bFNWq0k4lTqHZ4Deswkw8/Npgb
	iZh710ZV5tllBbFe5Wilz5kQPU6QwFr/CjCOwuqvdh0fA0Myf9z8SZikSOU7j06Tg7uEA+ouh63
	AEnELf3/GAEGhhHkMU1iCcphl4RWGIg6s8l+KYRJVThKTrjxCVhI+cK22B1qiMgCvBpNSpATNfp
	OeJVQFcR88IQpU4RPepKkzS+WCFQCF9RM1bYg18S0sQBuddjz+FjyvPkhTUrpGtH7JRY1Aw8l5w
	kqqAOpTil6S0ddgQ63VjFiUZB8p+4K0cDDS36EFO+T/Ka9PaBkt/7ir7DNqzjfHCeIc3dWz5jyZ
	R8LI6CkdI5MLbWtEEdcGLNjtZp412pToyHu1nK2N51zx+RWcx9HLWs/xpNCDxNaSo1zkas7qYH0
	xmmasY7ZIS5NjF8Hak8hBIY/0453PeHxCmqhPYVQnwQVE3S4rqw==
X-Received: by 2002:a05:6000:22ca:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4ec1ebe0914mr191359f8f.25.1797466793042;
        Wed, 16 Dec 2026 16:19:53 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm10116178f8f.14.2026.12.16.16.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:19:52 -0800 (PST)
Message-ID: <0dd77aad62380f13239d4fd8b0b09d0d588c2187.camel@gmail.com>
Subject: Re: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add
 Exynos7885 support
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Umer Uddin
	 <umer.uddin@mentallysanemainliners.org>, linux-usb@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	phone-devel@vger.kernel.org
Date: Thu, 17 Dec 2026 01:19:51 +0100
In-Reply-To: <20261217000926.2255516-1-virag.david003@gmail.com>
References: <20261217000926.2255516-1-virag.david003@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 01:09 +0100, David Virag wrote:
> Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse
> the
> existing Exynos glue layer. It is also compatible with the Exynos850
> variant. Document Exynos7885 compatible.
>=20
> Signed-off-by: David Virag <virag.david003@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> ---
> This patch is split from a set consisting of DWC3, PHY, and DT
> patches
> to support USB on the Exynos7885 SoC [1].
>=20
> [1]
> https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.=
david003@gmail.com/T/
>=20
> Changes in v2:
> =C2=A0- Use samsung,exynos850-dwusb3 fallback compatible
>=20
> Changes in v3:
> =C2=A0- Use an enum with the exynos990 entry to keep the exynos850-
> compatible
> =C2=A0=C2=A0 entries together and keep code clean.
>=20
> Changes in v4:
> =C2=A0- Split DWC3 patch out of the set
> =C2=A0- Add Reviewed-by tag
>=20
> =C2=A0Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3
> +++
> =C2=A01 file changed, 3 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml
> index 8af0143c3e47..f62e3ed82257 100644
> --- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> @@ -24,6 +24,9 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos8890-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos7-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos7885-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos850-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos990-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos850-dwusb3

I seem to have accidentally sent an older version of the patch with the
new commit message/changelog. Apologies for the noise, I am sending v5
to fix it!
