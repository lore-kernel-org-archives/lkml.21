Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074471;
	b=vF8588KDC83DjjHtQQC2GhW5KTOPtE2/NPUeYH7b7cYKd+vWa+B6q/CMA5agU20Jd5i+
	 zln5f62M++NeEbCvLVDw4k7Qqq8xEZ5vU+fETvWSWTo4RZdn0mjCFFFI19ld0oQztXSK3
	 X0Cd3XAT5d8zzdvZszyuQxryC5HiEBoGqc/Fxq7Gth2eWcu02YYWtVfCPbH0NJzhWMCUE
	 FTP1csAkUCVV9K4dIdDXYigM/joLfays8bBITJ24/N2Sav4SsVEPH8ECaJ2lAjAACvFkL
	 jUOMiiOl2pxEwO11Wu/mkHEklz/DNf1nghXRjcIjDhskuYABMQN+wMyS9Aarem4ImwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074471;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rl2cslRrfvvQ6DGVSAEqYCtwDI7ogo70Q1VPLlmLr4o=;
	b=TbAq4H62io3q2oKyie5E08Womr7sCLtPRY3aPlHlxuJdSH4eY49ADIxhh8RqjwQylrvx
	 z8YI+94yziooo6v0+kBBJgKnA+JVhp1pvL0lVUmQegrCKS2rcHne0ZsJCJnI/pGZVIuqZ
	 3Y8bRk3ltvWp4NXJIhvHTsbAaOn5R4VATY2c9LzcvN/xnKYHfRAQ2uj0twUvz7faV1soM
	 utAVSOMlsYYzVeUcBgA8FYsJEzEGnJKxF8p162yfxUzGVWpVWdiLxUSIR3sxrglECkNgl
	 1SZL4cUwsxYKoKcD4lY3xqhMeU88LML9htu46j2xSP+6z/lvKgLGx5pxvhFinrXXKzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GX/325nO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157A7606A685
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GX/325nO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72AD01F00A18
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796074470;
	bh=rl2cslRrfvvQ6DGVSAEqYCtwDI7ogo70Q1VPLlmLr4o=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GX/325nONiHDxHhEjLYRuKKinZ/XtbHT7iuGlEaeyyv/DgMzSF/7pZiMrS1Hnc6bV
	 yBWXXnZrsciqr02jndp9AYKLyzqfLHuAvdv7Y2KXT2/GLt/3cn0EAuFeqsrloHvA21
	 3caqe78f86CWLZLtcbGAMThYDInnnKtJbgw39LPZ70+V5s/uuTglMW/FYk1rcTn4IK
	 zb/bgr3QjK9Ur4RTg3I680FdtuXyv9kkj8AhT8AQiuCbGpVEjNOWWlv/tEbhoKGc+f
	 whKUq4AwglrzRNYzACfGy4lfcxAFrWzXqvfhvcfM5FGxFNSZZgadsxAUdXrxd2E8/T
	 z9hQypk7Cxq0w==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c14f7768acso8960047e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:34:30 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErESBdGWuHrZo5xo4/t4rmhvW2RH491rk1XRPg95HfupyzLiX8IrnaW4p8epkASvciYAG2AAUBWMIIHjIQw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8HkE0owwt3HkdKgRegOn8HKRiUfFMHJX9LPCSPwotNqrqj2bgl
	XF5nP5x0dK3xOpNQTMLyPcZORWVy/2qbvCtAK9ih2BxBxjR/lYqJ2n3iiVEs1J7Y8nwRg5yePq/
	9hO/5AnMzp+vMs5Zjy6kJ39i6e3ZOkHA=
X-Received: by 2002:a05:6512:b96:b0:5c3:1984:3a33 with SMTP id
 2adb3069b0e04-5c341a355d5mr3762807e87.12.1796074469234; Mon, 30 Nov 2026
 13:34:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-fwnode-for-each-prop-v3-0-808e304dc73e@oss.qualcomm.com>
In-Reply-To: <20261120-fwnode-for-each-prop-v3-0-808e304dc73e@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:34:16 +0100
X-Gmail-Original-Message-ID: <CAD++jL=__D-DUhmNOq0kotJYfG=hCdTnNCq3KsQrAAXaW6AZeg@mail.gmail.com>
X-Gm-Features: Aa3M54qu56E-ukpX87NuGYlKfuzpN3YoIQ2i9F92qgdthqJNfyeVa2E8BZchmpU
Message-ID: <CAD++jL=__D-DUhmNOq0kotJYfG=hCdTnNCq3KsQrAAXaW6AZeg@mail.gmail.com>
Subject: Re: [PATCH v3 00/10] gpio: make gpiolib-shared more fwnode-centric
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniel Scally <djrscally@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Kees Cook <kees@kernel.org>, 
	Andy Shevchenko <andy@kernel.org>, Len Brown <lenb@kernel.org>, Rob Herring <robh@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-acpi@vger.kernel.org, 
	driver-core@lists.linux.dev, linux-kernel@vger.kernel.org, 
	linux-hardening@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-gpio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 20, 2026 at 1:46=E2=80=AFPM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:

> Currently the code in gpiolib-shared.c only supports OF nodes and uses a
> lot of OF-specific APIs. This series attempts to make the code more
> generic, ahead of extending support for sharing GPIOs to other types of
> firmware nodes, by defining two new fwnode operations, implementing them
> for OF nodes and using them in GPIOLIB in order to limit the OF-specific
> API usage to only a few places guarded by ifdefs.
>
> The new fwnode APIs are:
> a) property_get_names() - this closes the gap between OF nodes and
>    fwnodes: OF nodes allow users to iterate over all properties while
>    fwnodes don't advertise all properties in any way at the moment
> b) count_references() - there's currently no way of counting references
>    in an fwnode reliably: using fwnode_property_get_reference_args()
>    does not work for empty references (e.g.: phandle =3D <0>, <&foo 1 2>;=
)
>
> The first patch adds a CLASS() for string arrays. The following 6 define
> and implement new fwnode operations. The final patch generalizes the code
> in gpiolib-shared.c.
>
> Merging strategy: patches 1-8 should go through the driver core tree and
> be provided on an immutable branch to me so that I can pull it and queue
> the final 2 patches via the GPIO tree.
>
> This series depends on the series from Alejandro Colomar adding
> strprefix() as indicated in the b4 tracking.

Overall I like it but don't have time to do an in-depth review because
of the AI patch storm weather, but from a quick view all this
looks good, so FWIW:
Acked-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
