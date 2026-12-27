Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364769;
	b=rz9+aMP+c5dm+alDhn8Uy1XssN/ho2oYqQUNmgevWM7KAMaOCuvjXaq69L7PO4auhpXL
	 hmRPKWn52x0dsFft/5RjIl9xF6F5fr5WhBgBYMvO3GQXZbIfYx1xa+/obpEGafF24OA+r
	 v+TKSVMPSGIcozDU4FCJEe3XxVLp5Eva5QojQax9Sk3v2dDFWPPD6Jlk/QRetcHSqYveA
	 0inoriUiJmYcX/jkKoejPZX4oVj2yiOKNvf9z6cfQEQbx1r+CEIJB985fsGlyYboC/R6c
	 otLvTek/7jfVAa4AFYZg+F1TXV/vhbd5w8Mic9btF53OO6bBEo4KyC8adtG1u/5SxNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
	b=IdQ1YgGOlHW302OrksiNidTYv75m7OyRIY+wIogWXecv9gIBXNhTH1UTv5B0WpNjZC5k
	 yJ5CL+H4Gj7ffuUN+OrElSyx5VFg/R25Rvi6KMbVH95TCq3A/geM9Snr8ze7qbjJhLprm
	 TvPoAEai7+fs6uD5e9NZ7003tIUv4sWbkimYV9V1AM2T9InlTtCJ8fjlD0UnmPnETDeUI
	 vDiu68JUgMAZlqMXF7693Zlc16MZuP0niQL35Xs26pnKZScwnoQB/0Od+IbCdgrc96TOB
	 +or9/NyTpvPmHyJjHpvw2eiFfDRUfYT12la/aQwj2yZSxFtsFCqVkXvgolEo6wrk9hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U5L2W3wd;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47486606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47486606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=U5L2W3wd
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so41744255e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798364767; x=1798969567; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
        b=U5L2W3wdH78Z/d27vyOkDZD+1PYl6BhNJgYj315baLRPMZkAsOfXBcVXJiMZB3CQfl
         gRaxxfWPNzh8Q+Dx7A5g6yK9c8hup4n/yoG3nAE745oYtlGR03mYiv6gYBUwn/2gcFoM
         Xbnwa2+6G6mFkTH2Q+Iz2hzmym04AE7zsKsJkknWG+hcU6Yqyy26CZYGsLDTMmYoR4RN
         nOBicJnyDTGodykSIcetpgo+xOMjCFM38ZLkUgDXbIBN67he8G+VfSOsXVpkhH3L5fmp
         9KWnggbigxHSb56ASs1QqBD8U9AWututTyajcwkTAgrsKpLwRaNWHd1S4NyUCQY5FBlY
         A9PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364767; x=1798969567;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzLIyveoS9U6i8yEBQha8UGLth1VtkNZtwlNNSGezyo=;
        b=ohpOULKToPu2OsX7c6QKslGv8ZGzWXmAcj7jUC4gJGVwsisTtLPCsfsyghjIIlD007
         /zWs4n3B1kwWplEYffyxKeGLSr0L4mFi0RWfiCDZ12BTs7rWSXLINgPwC4zAi/0S8asK
         Ky13q7Knrzw/AOJqOLVSCswueakXGdDEDNhrVp1WxtU3qvjGOILFFvCWl80+vCYGTWj7
         NCRfGf1Rf/4p+7XNAul7IjUExBi0IejkwGyQ6xkvL/drcuy36qBTTRRxTqqa8JcSA3sU
         W1TGjYrJfPfclrWMaskvChG5lOQeyamx27u564LUtQ20dl929sCEtsqKFpkmThazVST5
         cMSQ==
X-Forwarded-Encrypted: i=1; AL+hErGGeoXYTxjDxUNSZbe0WMjk4fr4J2KpZ7apXdmoDN9gOqn6QcGxGySbj7axHLsEjOj+eiW7Y3a3r7YZAQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa2gmOrFzrZoB8HUs4g1Z3eQCeCpAiZcJPE+wyrPRUIu8TEhm0
	ALpkmeoB58MQFUsZj8NUPUX1ZFg5tyvi1F74R3X52JQa3vgpaGab9uJutr8BgDxquDc=
X-Gm-Gg: AZFdTZc3ntCOU+oeUL/z/1sKNKRPHStVDe47x1NnWO6nKlesdL1H7qX1VDle5bFIjbp
	iUaiUgvwETS+nSyiS4+yS2m/l2WPvn6BIWTzi3CrG3j9Uz9QQxvYVO3F0Fdle0N70GeC+JtK+9b
	8AysR5ofDNv44B/g9uVQhU2jhODyeGcuAStbuvxhYxzLHxoNyBk1qOz05MoSOTWlqdtDf2s47l6
	bTGHE+Zd9VJf7pz5RwwMtNAWWKgg72RSFVAshFGyS9C8ZEMNdQ0lkZTBCIo5cvubnfUFK7ycY9j
	Bc2juBM1cVuiuA60SQp7vd06vgR7oVycHiQi3bdcw3/s7hr34s4E3etMSXu0Y0ovZsAjGVJ9U3G
	PAUul5jRu1r2JD1cKfSVFT8+CA6UDIUgqbNWqJB0/6Scwh+8RWEeh0mkZ4qbjY7rj2YeEEVZVbb
	QIYFqczgKyNC8zJ77lNaRET6fOFb8ohdv2p3ioRedbRrCJYcxLKucX3WVZ/GyVZw7Rkn1v/ZA5c
	GcSTDJcOSmiIcpoMu9YEvENSd1MuImSUsfpu+o6GAEgtju0duEMMKue2Sh/bdeXAWfgoaHW6HcH
	BQ5lbzy46l5w2j4jcqbolK4fbm/OrVqX6OAMe1l+CjrAndi4dAoRAXo=
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr273173135e9.21.1798364767630;
        Sun, 27 Dec 2026 01:46:07 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm704189235e9.3.2026.12.27.01.46.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:46:07 -0800 (PST)
Message-ID: <a87ffbd9e82d98dccd24bf26961645829ec15846.camel@linaro.org>
Subject: Re: [PATCH v5 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, broonie@kernel.org, krzk+dt@kernel.org, 
	lgirdwood@gmail.com, conor+dt@kernel.org, robh@kernel.org, lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Date: Sun, 27 Dec 2026 09:46:56 +0000
In-Reply-To: <20261226-regulator-s2mpb02-v5-3-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
	 <20261226-regulator-s2mpb02-v5-3-85b0775f4213@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 2026-12-26 at 11:49 +0000, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>=20
> The S2MPB02 companion PMIC shares its I2C address between the
> regulators and a flash controller. Match it in the Samsung I2C
> transport and limit accesses to the common register range through
> LDO_DSCH3. As on S2MPS11 the revision register is at offset zero.
>=20
> Add a regmap_irq_chip for S2MPB02 in sec-irq.c so that, when
> interrupts is present in DT, all eight bits of INT1M (0x02) are
> masked at probe while future child drivers can consume the domain.
> Cover the documented IRLED_END source (bit 5) and group the seven
> undocumented bits under an explicit 8-bit _UNUSED mask matching the
> S2MPG10/S2MPG11 convention. INT1 (0x01) is clear-on-read in
> Samsung's vendor driver, so omit ack_base, set .init_ack_masked =3D true
> to perform an initial status read during probe, mark INT1 precious,
> and keep INT1M non-volatile under REGCACHE_FLAT_S so incidental reads
> do not clear pending status or trigger zero-initialized cache warnings.
> When interrupts is absent in DT, sec_irq_init() still returns NULL.
>=20
> Define the register offsets, regulator bitfield masks and regulator
> IDs shared with the regulator driver in
> include/linux/mfd/samsung/s2mpb02.h.
>=20
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> =C2=A0drivers/mfd/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 2 +-
> =C2=A0drivers/mfd/sec-common.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 8 +++++
> =C2=A0drivers/mfd/sec-i2c.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 32 ++++++++++++++++++
> =C2=A0drivers/mfd/sec-irq.c=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 | 20 ++++++++++++
> =C2=A0include/linux/mfd/samsung/core.h=C2=A0=C2=A0=C2=A0 |=C2=A0 1 +
> =C2=A0include/linux/mfd/samsung/irq.h=C2=A0=C2=A0=C2=A0=C2=A0 | 12 ++++++=
+
> =C2=A0include/linux/mfd/samsung/s2mpb02.h | 65 ++++++++++++++++++++++++++=
+++++++++++
> =C2=A07 files changed, 139 insertions(+), 1 deletion(-)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
