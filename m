Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408104;
	b=f0S19J3D4jDcsyJYUlwFf3HoCjWjBAXx8NvTXRmkEO+ZzqUEUZuRlMpu/Z3ORzpkVSi7
	 WwAA6CfsBGpEDBXu+N45zpQyL7JprHDphFBTzSqw7tEUNx0gB6JxxstSe3ajQkz/pvXpZ
	 59aQL/ChaYEGdGvKImG0hu6d+AttMfW/ak89+tsn3NqgoKhhavaSj2wPZCV+VzEOi1KrG
	 0lPb3S2BbeqgSlmuvK/gUBsoo+gkN2QabQ8O4RYgmmqqAxlThCf4dDjG6DNK5bFNmyqGL
	 /zFHg/rPnto9PyQYNb4LW8pY6X9AazvoLMcNpuboyvJTXk0azyNHftPtj/Z41nHv5lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408104;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=lXaiSQhZs0mPuZ0f9tV0bpqRa/4+MzxoEnwv59nPvlE=;
	b=rTmpZ+rGd2ZPUfbEfgHRjI1mekBRp76gg0cIeOCtrsrCaxWgpgSOKIUTGVgdMMyNBVlp
	 5qwH4Sm0sJvKOjxa1I9xCHjmz+yYKUTS9VEvuCnc8jPYzOn28YSIPdgQfbUxeGvSFdFOz
	 VYmhEx6A/UcvgO59hMst8QYAdHTmo2VtG8JazfYjh6SFBYp6nj3a9t38SkSRb6qj+9wbs
	 W9ii/rFdhhTx8AWbMAeYW7fe84jdZYxS/2pCiz+gqPGrlCH0VmoZi8OJXF93ZBYwFosEM
	 l1mc8b3hnaNnJCPAdQYrrPFhgikdfwcl6YcFxMZHoEJjrTrNypanwhrfv13luc2I03Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OznwYMiS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E4D606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OznwYMiS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 820471F00A14
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796408104;
	bh=lXaiSQhZs0mPuZ0f9tV0bpqRa/4+MzxoEnwv59nPvlE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OznwYMiSNpOLKN2VLWCwWrYOugJha3obsKMxtAYeSyiVB1ALT7C+2gEOq6g43TD6k
	 RxMQvRNfypC6U1vtX+geFquXnS2aqedBV5nN1PcME5z8zBZGwjPWDbfQ0I+wZ/H+HR
	 yw9LvfU1RpJ+BcFmvJrY1t7oJfMiCC0PIc8gBvwUisXSIFLwfkwTKFHoMOFlvg0Nf6
	 Hl+jDW+8gbssXOIzfsLfil34D8VwnXeGzDbKjppsCW4HdKzW4bznhz/DRYmwmw5HpH
	 eX4pY8XeHOXaZme5gOF0LvpymUnGCTyQPQk7tHL6M1I6Z3sXFdvYHMip+CaL08yr14
	 F5Ya4kpLwHPYw==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c31369ae36so805414e87.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:15:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHzvrwzQdT072DBAHwOdrcAoMl/IHnVzsYrTBsCu+hOuVKo7IRObVBa+j7L6QA3kBfus7aoF7iLgqvo7d8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KlYLoPAnU8hRZs/sbA2qqJ/Fi7NgueiPt/7+j6fA7wXoBOiJL
	LjXjYqNTfkZ3PpnxdlqNwz3/rLdzvbwI8w8YZAUmzljDAOK5XAlJg9LZS1SvPZg8XwQ2eI/9pYP
	745FklCWMnpCcFMjX9PyYtJbXTXInmwU=
X-Received: by 2002:a05:6512:3b88:b0:5bf:b144:fcbd with SMTP id
 2adb3069b0e04-5c38617aab3mr824398e87.42.1796408102966; Fri, 04 Dec 2026
 10:15:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-cp2112-docs-v1-0-92156113ac84@plexus.com>
In-Reply-To: <20261201-cp2112-docs-v1-0-92156113ac84@plexus.com>
From: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>
Date: Fri, 4 Dec 2026 19:14:50 +0100
X-Gmail-Original-Message-ID: <CAJZ5v0h2i8-A_mo7ortNsk7NTcmh1Yw=2Uc325GTo1Z7dyA20Q@mail.gmail.com>
X-Gm-Features: Aa3M54rY1W4hczsnC1WJAA7RBPW0QwkF6WyHl003V4nFKzO-k_Bbswyqwy0Tvyg
Message-ID: <CAJZ5v0h2i8-A_mo7ortNsk7NTcmh1Yw=2Uc325GTo1Z7dyA20Q@mail.gmail.com>
Subject: Re: [PATCH 0/2] Documentation: ACPI: Document CP2112 enumeration
To: Danny Kaehn <danny.kaehn@plexus.com>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Len Brown <lenb@kernel.org>, 
	Andy Shevchenko <andriy.shevchenko@intel.com>, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:36=E2=80=AFPM Danny Kaehn <danny.kaehn@plexus.com>=
 wrote:
>
> The hid-cp2112 driver supports describing the CP2112 and its I2C and GPIO
> functions via ACPI, but there is no documentation of how the device is
> expected to be described. Andy requested such documentation in [1].
>
> Following Andy's suggestion in [2], the first patch moves the existing AC=
PI
> I2C muxes document into a new i2c/ subdirectory of the ACPI firmware guid=
e,
> and the second patch adds the CP2112 document there, named after its
> DeviceTree compatible string.
>
> The example ASL in the CP2112 document compiles with iasl without errors
> or warnings, and the firmware-guide htmldocs build without new warnings.
>
> [1]: https://lore.kernel.org/linux-input/autpMnQT8t0Ecu-m@ashevche-desk.l=
ocal/
> [2]: https://lore.kernel.org/linux-input/avN2zfSvXs3OOFX4@ashevche-desk.l=
ocal/
>
> Signed-off-by: Danny Kaehn <danny.kaehn@plexus.com>
> ---
> Danny Kaehn (2):
>       Documentation: ACPI: Move i2c-muxes to i2c/ subdirectory
>       Documentation: ACPI: Add Silicon Labs CP2112 enumeration document
>
>  .../firmware-guide/acpi/{ =3D> i2c}/i2c-muxes.rst    |   0
>  .../firmware-guide/acpi/i2c/silabs,cp2112.rst      | 123 +++++++++++++++=
++++++
>  Documentation/firmware-guide/acpi/index.rst        |   3 +-
>  3 files changed, 125 insertions(+), 1 deletion(-)
> ---

Both patches in the series applied as 7.5 material, thanks!
