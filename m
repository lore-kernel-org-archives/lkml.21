Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364438;
	b=CkDYEXgI9v9bNioYgu9fMraUYOSCn/fkQDEMMF/Mz8X6fM6S0MWKaUXtOVSYaXcew3Fb
	 IXJXiqtJEQixogSB+as/lj7d06D1aHYVir1e8s34x3M9WBa5+fMzmhO2fgmA2Qx6OGBMg
	 hzFL3ftms65klad1MT7xHCdo5B9xyODQxljvavPMOLMAQ3A6MTi8i3lcAASgkX6NpSXUT
	 WSLzS5HdxbmB8+Jp+1++oOQ64SCuouHyuaRuxbtSMXfIxJrkBMTZSemZmVC/pASuZcyMT
	 T8AJbaBDlBQUmIpITDYdr8qvyZaM3Ushf1IANwNuzNYIr7/CR87l+d9VMa2WkBPxJ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
	b=QJzK9hTMYFvSe+fHF6+Lr5oIN5+7TUN7v+yOqVpLkPnhkWUU8eSc6z3D5EGnmSnKf+4O
	 gXCNDjpDs/uFl+VwzgJVHsT9rJF/tHvFVl2At05QfyjSUl6cVf72y9q0Kap6z0H8PDorn
	 qIexXwEqDjggBghT4XJFQ+Oc97RG8tAoKAbbTu4LVNL1du1eXk4PKUGpzSY+r4CwwEAjm
	 LaCLcBBCpqxPnarNpZkMaby2XeZ8HKkwDz+JOWc3oAEoTpH8DRQxIOSW5+FFwXjvYynWQ
	 roWkl91UF6DwRIr71uv3qgQAjAkXTyx1eUnfU7C2Wc58ETvc/H5Zxt1VgoI+DTc3VfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dn8ZTCNp;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07440606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07440606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dn8ZTCNp
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so29404625e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798364436; x=1798969236; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
        b=dn8ZTCNpWNvZzIJ4Z/7TJbzdLKahx+lPlssrlakSMVru7GI5nf+Ms5wCSfsgF9lR6A
         VOMy4BENbxuS6eKmPvI2VxiKs8i1WbkZOixgw/ty9WH+dDKn6EN4WukEDsvvGy9Lf3Lu
         M9HUQE6/6f8qRYhYKmyhtQwm3ogTdmFkUmvFMr03bFYWN0hE507d6tDFURVC7rwzHjsd
         w9sNMot+qP6u6LjEwd/0K1Wp2pxwNJ6Sd1012WToaRWJJt+RytwKytkaPCvTt0iRvKCZ
         afHMjm18fjEKXs20QgFiOqFMM9pT3287Ts4Y1cGXHDuWVdO6Y606UdE7c0kdSJs7q30+
         vLkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364436; x=1798969236;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MbIpHNXVsxGC7kHxPTdHtR43TyOGTG0iKvUbg0Io674=;
        b=frolGnXCH57qbTmPQ9+u0bcaprn55YZsM85ehwrYoQD0mfqhfZzscoZ1O4rd1UfBP/
         LSriEiL6wg8H+rh6dUAwQgnsAad97cQMBob2kbkmW9RzQ2rA9lW3Kd35WgCnXuDv2bkg
         10rk5IcInMY+BxGRP1wU3qidzEpeupvvmYtDOesO/kqN/GpoSEcufY8PCkj5Jv/86zzm
         S6fVIQEb5d059Fm1ftd4dkkN6GRLYceQ9JVj6yXmChKuHsOCPsbolv56FiDNfM6fjIol
         63eALAbu2o+0gzrFzRiMjvx420ASZp7b3TJqG8s6lx3WfxSzWYRnfOvXqhTiOLrM7rht
         3YZA==
X-Forwarded-Encrypted: i=1; AL+hErGaIm8+ATGDo3YDe7xYLM4iQgtDHyDE4GKhhMzNiYRC+hQGqo5o4LCqiPDIeaXGHrWAynLOZsd8BVqBE3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqnz8wVCHKrCWNHo7ukEVdk+XKoQQHXo7ETwUtB0t+pr89j3b1
	zeWS47Et/+FvVHqNedezOsNjfy2F8jz5VCc4QJApc9Z7L4PDCbOEp7z6a4fGsVPIcEs=
X-Gm-Gg: AZFdTZfCGOdrdYWdSOCMh8eJOrgqxyKzN/1Jo61DLJekwXyizh7FwfmGaP0Y4CtCLoq
	PGHatu0Iz9rJRwfoAL9vXRGg8OiFZNI+wfa1H2rcECVA1d/h00Ry5JbVtboxZF2GGF+wC0uLyLC
	9fgGtit99CVEa3jgbKxEogWQqS2O98HIXiQCdRIC1eSdwR1SSi6wMTCSQnHWigtiDXfiVUehlGD
	jAW0DaBJX6iF6ROqjmpNob7OmkeWHQ8JEIZoF8EWrCrXwXNCyzg1cy4ZVwB21s0Mio/6pCa/A1P
	vdrXwT/hpSQrcOUYPQMMrfV1rPNtb7jjPhY+M9o6sWWL13RmV3+5yuEHiMLHOBUYz2G5fCLuRT+
	onOg2vv3gODilA/dvLw8qNN1ireXSYZ+Zc44nh3T9YT7cBuXpUJvC+MrVvgPjTNvza6fS+CrdMb
	b/EqICTwkVK4YkJdRMilweGaNydzTq30Jr8FpKUhmTWiFnXVdG9h0SsQnyaY67uR6uhEgH22EGu
	zLnUUozUWogYEGhnIQC/kAjYcYjOpd5SlTZ0eVKU1Oh9Is/p79VtGuVbROPjTpDUG3645YDQxu/
	tslDz7/bW24n3OnkBvnBlhxvOEt6KWS0+hPrQNkd6QzmjDP3EEKnrP8=
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr277221495e9.24.1798364436369;
        Sun, 27 Dec 2026 01:40:36 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm555321235e9.1.2026.12.27.01.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:40:35 -0800 (PST)
Message-ID: <24cc18722111c87bc7d96026d2992b2ddec23414.camel@linaro.org>
Subject: Re: [PATCH v5 4/4] regulator: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, broonie@kernel.org, krzk+dt@kernel.org, 
	lgirdwood@gmail.com, conor+dt@kernel.org, robh@kernel.org, lee@kernel.org
Cc: dsankouski@gmail.com, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Date: Sun, 27 Dec 2026 09:41:24 +0000
In-Reply-To: <20261226-regulator-s2mpb02-v5-4-85b0775f4213@gmail.com>
References: <20261226-regulator-s2mpb02-v5-0-85b0775f4213@gmail.com>
	 <20261226-regulator-s2mpb02-v5-4-85b0775f4213@gmail.com>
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
> Register both buck converters, the BB1 buck-boost converter and all
> eighteen LDOs using the Samsung MFD regmap. Look up constraints on the
> parent PMIC and tie the regulator lifetime to its platform child.
>=20
> The two-bit enable field also selects external control. Disabling a
> buck clears the whole field. The generic enable helper would then set
> both bits, bypassing PWREN on a rail such as the DDR supply on
> Zeroflte. Remember the boot mode for the next enable so the SoC can
> still control the rail during sleep. Use the always-on mode only if
> the rail was initially off and there is no mode to restore.
>=20
> Allow COMPILE_TEST builds like the sibling Samsung PMIC regulator
> drivers, since MFD_SEC_I2C depends on I2C=3Dy.
>=20
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> =C2=A0drivers/regulator/Kconfig=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0 11 ++
> =C2=A0drivers/regulator/Makefile=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0 |=C2=A0=C2=A0 1 +
> =C2=A0drivers/regulator/s2mpb02-regulator.c | 190 +++++++++++++++++++++++=
+++++++++++
> =C2=A03 files changed, 202 insertions(+)

Reviewed-by: Andr=C3=A9 Draszik <andre.draszik@linaro.org>
