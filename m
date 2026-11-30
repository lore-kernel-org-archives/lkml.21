Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063887;
	b=OCZY9DfueFpzKTxGhetI0CXsAOC7VeoSMvne2p5MZ064kdxZw8SvYMfIufD9awUHxC/V
	 /1u8c2HUYGVYKL39g8gbizVPeXVyr+WtPIsbGKgZ4yEitRbMQT2tjwfn1EJmLdSi/Fsl8
	 tB9QfdAXpJjDVa+p7pKmUhfFPQrgJFFAFODR+j1UQq/aiqvFIJMIRR8YnmXOB5sLX3m5K
	 q0ss/bBWJW7vxUOzH/6Y25UZoiBx8xY2vtReFRO4hXMx8zi5mQOGLHSAhxgCr+4f2BKAX
	 UqnN+khqZwvrojjdRlXjeOXpP3Ur85wIPciWwLZ0daZdaQZtFqyGGPnR9R+4cX2fK9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=;
	b=QUtKJuGfjFATxu6jxwCH6tqdaYIp4zEEBnZyKzi2AQJZl+T6htwRinYESoLXguX2jyGV
	 NgZm+5Vx+AUlT9Eh9wWaJCmHB++TmdnGxsl52iM/wcBaFnnclgeyvUX8hEpZxDN+MLxG8
	 NqpBrobiqLYQ1cHkZo/0hS1FdksaF+KndhcQTWSYVeODAQ8hnar+gdmzPijdgutrpmoFR
	 sbwOykxx9gviQhElnGnVBNKs0654adROTZKZBfZ5i4giabQByIBu75OLBWY0IWKQCtjuv
	 baGIUxdlumVfUUMhBXY3FbbGfBpfVnNs9zR69+juHREilrd/M8fJht2mHt7QUaTTk+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ll9i7dpN;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E032606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:38:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E032606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ll9i7dpN
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491846221ffso9564060f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063885; x=1796668685; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=;
        b=Ll9i7dpNwuvaanebBqzqL0W7z80pESDq/rxMZW3Cv4Whp59jsD5yeRNGKm71IcOY++
         eakE2H3zpjLaPIrzIgehUu/Lln9rFs7Hd6TLOeRAVlZExWTFdNcEfXqnydAleNeLZb7s
         VSYVcxPLCXdmK+3fQ3p+vwVlHrz+kCvS7pTbcTen0ds4qWuVPoUnB/AbiDe3b2Asd9jS
         wABtKeqNgjBN9soriO4jt7dSBJAllhz9n2kiE2OcuZ7qZk2WL0pZLM1/D5TwayFTY0bY
         NI+Rjc+Lmy0uxFjJMENVtkLjZfAzOJLKm9xR9+HWBWlTKFbpc/WF0yoj6iy0lqG3ujLl
         5PGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063885; x=1796668685;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MZxsCy7m2i2kvAuDr9/8qA8Vk0A4+hOgYhMUjA9tS9A=;
        b=qLL/dHGhPtiDdaXW+Uqan9PRhWpOZg3K8Od/o7mKM1vbQhPT6hw+pvaIf5Qs1Oqxcx
         pwhgSJKoOkxFnkojgUryV842vwrsS8vgk9nUEsAS8Pgbqcj8DQi2oCStpACF/bB6WOla
         PY1esMA79bm7BIvg5leXHA4TW+UX0wXoOZFw3ywZaMM/i2g21Tcq0gdfQA8S5kaIghbc
         eaujk4MiUpsdVl6zP/zUmxVBvEV7qx1cOmVpMntaXWTO8iWjyg6TEXxM8imA+Vd33pu/
         UYpRqOR1D5/MCrOreNOwK2rS7ju042zY+Akkx0yqGcgXHvEwCxPTa8XwFBJNjuduZ8zw
         w1zQ==
X-Forwarded-Encrypted: i=1; AL+hErFbvEAbVR+Q4ycr447rke5elXbevvo6EirVt/+odCza9jP/sacmTcD3jupTpGFdQApFckmPJveQ1ImKDjg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/FK/K4i+JdezfgSryQZ5cWuU2uMcu1/iZE37zfhCsIUws2r4tT
	+TvmnuEty9+yZYGgGxNiEse5Nfyj+JZlD+2KjySHRBFhMsvLkwx8llnz
X-Gm-Gg: AZFdTZcb9CXRafwXOMn2DX1hRUpuD/QOH1slyeChMuqjOmvc5zSHN06FChTEK3em7AJ
	zP63P/Dh7cU2LY0tvZFsosP2jXJbeHMtc8buSTh8HfVbHMaibGTKgnpst0yISsKsavSH7QOXwUF
	JS7uISrQSHMXMAJXckMVbYMaBiz4T9jaW4DXX+7+wW8dAxQZKMBp3w/MgUsAyHvb6+htWkbo4CM
	rRTMNNDh9zbCJuzMPqK1xvXwVj/OWOB5i0CNGWsCuxs8YdqKD1ZEs4mbECVjBOe25OargQdqfUl
	m33cy8vnjttSAK63IBX5ZfRqvenYWIEvEeG8zaf6X+2wCdIpNt3s8vkbc74kGWZKjTRX4T8nYks
	32AmU14VTOZf+f63nDmNjMBOBuJckwm0X6Lg4kWOlBItqros32uPSsx85+UGw/Nz4rLOon9TsaQ
	MmTDEtJ6R50LD80OsoVGyJAWw82H1antuggancAlQiFcnNSAPdwt7RTJFMQEyWKmy++hFCuRlX5
	SyAXiUUoz7ugHvqLzstEP5k6LpFtAyWJtIoYiFYuPI5fi7ILxrPl2bkptz6dn0vnJid36gwV2LN
	l72nmxb5Nz04yhyUCgCsUei0Ml3MpfnXFWniyk/95YEaMNR6v6GIj4U2EBgvb37JOM+9FpcWyEe
	GmWyfnP4woWO/5fybNo8gCHCHUhrq5Ao0eCP2FLy284UCXovkxhtUkCDiV8B7yV+1a8iOphytWv
	8DI2tEK+TMFffUCijz+W79hPfWlZCIx72Rxk9JGSNMHyzd22tP6BQfSRkyNQ/otehyIkiZT9jCO
	+5cM/RJyvAo9DG2r9aQ1ENrOV/OZRQ0FXOPh6bGzxGxvnAsTtnMORWrBpSs49A=
X-Received: by 2002:a5d:584f:0:b0:4b9:8ac3:f5fa with SMTP id ffacd0b85a97d-4b98ac3f6d5mr36193133f8f.48.1796063885441;
        Mon, 30 Nov 2026 10:38:05 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-7-250.dynamic.telemach.net. [77.38.7.250])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bc8ce06sm63260587f8f.47.2026.11.30.10.38.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:38:05 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 linux-sunxi@lists.linux.dev
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Maxime Ripard <mripard@kernel.org>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Zunyi Hu <roberhu001@163.com>, Zunyi Hu <roberhu001@163.com>
Subject: Re: [PATCH 1/2] dt-bindings: arm: sunxi: Add AiLian MR-DHV3 board
Date: Mon, 30 Nov 2026 19:38:04 +0100
Message-ID: <quIurHd-R0WRtNR-ot2NWA@gmail.com>
In-Reply-To: <20261129172027.2410-2-roberhu001@163.com>
References: <20261129172027.2410-2-roberhu001@163.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne nedelja, 29. november 2026 ob 18:20:26 Srednjeevropski standardni =C4=
=8Das je Zunyi Hu napisal(a):
> Add the ailian vendor prefix and document the MR-DHV3 V1.0 board
> compatible string.

Before going into review, where can I find any info regarding this
board? Google doesn't find anything.

Best regards,
Jernej

>=20
> Signed-off-by: Zunyi Hu <roberhu001@163.com>
> ---
>  Documentation/devicetree/bindings/arm/sunxi.yaml       | 5 +++++
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  2 files changed, 7 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documenta=
tion/devicetree/bindings/arm/sunxi.yaml
> index 28437c47ac01..f91c7f6159f0 100644
> --- a/Documentation/devicetree/bindings/arm/sunxi.yaml
> +++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
> @@ -579,6 +579,11 @@ properties:
>            - const: allwinner,mk808c
>            - const: allwinner,sun7i-a20
> =20
> +      - description: MR-DHV3 V1.0
> +        items:
> +          - const: ailian,mr-dhv3
> +          - const: allwinner,sun8i-v3s
> +
>        - description: MSI Primo81 Tablet
>          items:
>            - const: msi,primo81
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f93f1..80315fd860b9 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -76,6 +76,8 @@ patternProperties:
>      description: Aeroflex Gaisler AB
>    "^aesop,.*":
>      description: AESOP Embedded Forum
> +  "^ailian,.*":
> +    description: AiLian
>    "^airoha,.*":
>      description: Airoha
>    "^al,.*":
>=20




