Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798459704;
	b=swbzY/j36ojAGQ4kGP4Pp2Wj3NJmRnI6Mj2Wj1Q/7KdC9V47foDOQ4jqCKiCUrpzQNvI
	 dXevwEPzRcXDtwY8PVSMUK9YlIdriGt8LccW2QhA9XXrhzsHqqw/2gvNwchfta6ky3zHN
	 HJnPAHbK/rf3qXIQ0B777hZT4UoCGrAw/yOr+h9GofusVvCeKoKE5gs+Q/GTy02HkcIbn
	 eu15iHN+j4yvyE6MdBu6gBsZL5io0C8/TpPLabvoPo3i8dKWm22e/UyU1MpPtate4Gsf3
	 o6IirH6xhqXkXT8m/bwZbchr8BeErKSP0fJ2NQ84u0NapW0OHZez6uNSb4mfhAfaMpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
	b=HMn+zaXy9ru8GmVqSHt9gXIiwV1YWL/w6KE92XmIErydaCqz1J3NWdiuYScS9vWkiIGc
	 3sIbCI3hA3K/CUSZr1oTTOEq+aetXHdA6s53H+doTP2qKf7RIILrjB7AHKmY/v/8rQt/p
	 a3QXBJ3iZaIwpDYyuHMHetzKuTkx0nBDOKuUVkbJZma80/CEEBc3RsugkBVKPk7JpVQ1Y
	 36gaShatiw1Yb+2ZTKTTgeNQP9Mci4F+oZIfwwAtjWaW+nFSRt0DLVDNSUa5FRvtMWpDt
	 kCf14UFJdjy7FbO19WWwTGcVUIQ9iSqYUwtjmW86oZU4lYBmE0EqisD7gro2xGD+uPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.182
Received: from mail-yw1-f182.google.com (mail-yw1-f182.google.com [209.85.128.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5ECB606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 12:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5ECB606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLppBd3+
Received: by mail-yw1-f182.google.com with SMTP id 00721157ae682-8b95772f672so12193547b3.3
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 04:08:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798459703; cv=none;
        d=google.com; s=arc-20260327;
        b=KdzUFbyEFQf1uVSCCiVYF6WOTMfjX3sGSGF5WEm+p97XZGNJEUXACpdU2Sy5Xfvpsi
         MxCTy2MqYWvcZGQQlEm3C6m5moepbLBg2OW8hTegQ/RtanzsdZlzx/ksxzgcHIBbNaSZ
         qe0Q1VzUofE5ZPEh3/gLwWKzCZZ+N1jpTnc82KXJmpjHmc/9qQ7Yg4Gx6E4qphdRtm4w
         u/OTVCXcapzPIDg5uid0FH585owUMNj9CXy+ZU0CH9IN7iLnT4Fs7YZCrYQpbideevIm
         YiktiaKvUfzuB3jZ+m37hgHK1WpQM2hIYj+EDSgXWPuS7fWwDr2LC/5mUyzqkJhs6KoJ
         /PsQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        fh=fu3jSUnYDBNSJjNs2lxJFLUwPFrnX4Xdjy0JSx8wKnU=;
        b=qBac/qVtLu1Hc2ytZ9jyNit7pvXWhN3LrrpGVcKihWDKaw4sDacEkwhQN1jyOhSM7R
         7qjjXDeus8WHeBCPuvx+65nvyFMuU9PoX4nrM0oc8eagvf68bztpXST7Aw0iGFT6fbZH
         XJcc2r0WmMB8fzF2BHJLYCxyoQx9Ss8gfPrz6CZYppfKf4k6QBqcsOfICCHSCPmPKzAs
         9akPp5Ix8LbH7iSmDuobh2J9EmsK7DMDVR7aaTq7NsCrJuBcCHdl7hBC1jrSw7XsVE3b
         k5j3qi9gSjG+morKZqfb/YZ97BRm0HA/L67DuKX0WKA5T0MUKNTcKCdS4IDbtbUfkq7+
         eLGw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459703; x=1799064503; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=RLppBd3++Kk6S/uoWFMNw0WnSWqNVGdebhN12IyTQ2ElSCH12Zom+/DFJ0e7+SVfJb
         ZIZImFVWX3WpXqEEe3YZzark0rZGy+ykrVbsXs9ZQt0fjeP/kQz4SeSvyG9PXl7kxqAT
         agZKtUBfPcn4AeC8gdIff1Vv0ig9R9OmGYQF2wRI7MlLE978uHI+DA+iHLLOhlYTUqh8
         oJtZvipV/Na/lZkGiqiAPQCztbbuBdRJHkrEYLA4WbVD9qkXDvXFUQizOtLSfa/AY31W
         khUzJ29ZQz9Nxrtx+1UcNig07EvG2Ql3KV2qFuXkoKKV8UQX4/Xn17yhqbl/S84C/wfN
         RezA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459703; x=1799064503;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3/o1+KzMp0wDVqnkyrrix5lgqJHq2IqWbVW2d7vcxEo=;
        b=t7jm9/lc83bqSYkTq/JQUUq2lSLpPO4mzGCM/mbpyNZ63tSJuRy6UBcXduihOmB1PP
         77QhAD7pORxAfPCeFvk9ZwJl0qYD1SDLhScYq6GTInixzrLgJ2EcoDmicbpOpF5r6zWg
         Nvft9LUuc/2aKuMbmBvWQHwyBPuASH8wSZETS1tou1zv8NN3Rf56IWz3SUYbiBrr0jwu
         ueJ2JO7CSDc4Qk1xnJuvDu+II2bXwk9eFrhnR0tSGTDR4G5sxPMXmAkyqWNtOvpYMaMH
         mAo5b41BV3WdCFHa9zx4ZxXksngNhKlg0ABrXmyqwXvoNprboMcJNNLoKeuumKXHQOVp
         lizQ==
X-Forwarded-Encrypted: i=1; AL+hErHubsJMazt299sXCbuXcZwEnb/j/CGiRTanyhR9OkhNg2yGxF+MsqtOU14qj6idr74AGVElqqDpRsz+ORk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJgJz+VPVkwaaPMNGwbmVKnBjFMNiuijuf2Kt17FDwZW3/Uqvb
	eIsNcmBGpAUL59GK9TYljNekLkBghwjZuhRHEChGkcS380DnTbhIwVLSzqQOm03xTFJ1bmo+SYx
	0BqZK+GNAuFNaZd+yLoskM62xxQuaajU=
X-Gm-Gg: AZFdTZcDyHeLhoX8H3+t942Gf7/w/L79YY/GLUXLxUn5OulXQi6wsAzATiR+QgDdthS
	IV9vC5VxdqSL74In/wo19Nk4N0dsAaTB+jJuKNhbORNmZcKRNgZ6n2tJSV/yqXZjAKylPchVKgH
	iAsmg441NCn8WhcSqo7JQ9j/F4+N8hcwJeizduvr+UU+gBUhQNkUDnpI+mO/JWJKALSEtWxCJpU
	HIMbKonWZU6DFKq/hKqXAW5GxvzI06I6xlvKFb2jE8RWh7jBINMn2+ynbr3iX43pIDfJtKzR7l3
	o8U2bQIASWqpw3rMt7UI1kYL5zpsrSCl9SOAbzZy/RxrqcqC4rNnHz5oHqjXFiDVp8fSPgG1Ub6
	UcoJ3oP6oJ0aYI98IWyDIrR6Sanr5IZgirQgxi8Sp6rJVgMoOeAlESNTuMTmLxla3eVVOyyWCH4
	+SZoeFGOueZFoZRlkyV3bfztBpWZIx09tMHfo1wB0YQjILbamdjFsj9OsXY4ZmehBWsKUrsc0zK
	Y3jAAWKsCJTD2pZO/M2BQ3En4LerL25Kq2jcEqTMcb4rGxnpCJVl2oXWE4oDzO1TFYsZ3t3lB9x
	O7r8TxiWGhH8VpTyIL5o8/SSgiYomGFFzS0Ryyg=
X-Received: by 2002:a05:690e:4006:b0:681:f5f5:3ea3 with SMTP id
 956f58d0204a3-6820eb723bbmr6153248d50.37.1798459702649; Mon, 28 Dec 2026
 04:08:22 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-5-b3488aad9392@oss.qualcomm.com> <20261228113320.30109780@jic23-hlaptop>
In-Reply-To: <20261228113320.30109780@jic23-hlaptop>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Mon, 28 Dec 2026 14:07:46 +0200
X-Gm-Features: Aa3M54pkHcfDxmNy-8sOirGOKkkxZTpWqf2ldsrdy3S4no96dvfQP_tazPZ7-cg
Message-ID: <CAHp75Vdtm6hwy_DwNoeb0vxKgBEQRX61Ey2N_DTh9qqRsJtLgg@mail.gmail.com>
Subject: Re: [PATCH RFC 05/48] driver core: platform: Add platform_get_match_data()
To: Jonathan Cameron <jic23@kernel.org>
Cc: Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>, 
	dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>, 
	Saravana Kannan <saravanak@kernel.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Konrad Dybcio <konradybcio@kernel.org>, Srinivas Kandagatla <srini@kernel.org>, 
	Amit Kucheria <amitk@kernel.org>, Thara Gopinath <thara.gopinath@gmail.com>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, =?UTF-8?B?TnVubyBTw6E=?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Alexandre Belloni <alexandre.belloni@bootlin.com>, 
	Sebastian Reichel <sre@kernel.org>, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Nam Tran <trannamatk@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Jaroslav Kysela <perex@perex.cz>, 
	Takashi Iwai <tiwai@suse.com>, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org, 
	linux-rtc@vger.kernel.org, linux-input@vger.kernel.org, 
	linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org, 
	linux-sound@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 1:33=E2=80=AFPM Jonathan Cameron <jic23@kernel.org>=
 wrote:
>
> On Sun, 27 Dec 2026 05:55:09 +0200
> Dmitry Baryshkov via B4 Relay <devnull+dmitry.baryshkov.oss.qualcomm.com@=
kernel.org> wrote:
>
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> >
> > A platform device can be matched either by the firmware node or by the
> > platform device ID table. device_get_match_data() handles only the form=
er
> > case, so the drivers which support both have to look at the ID table en=
try
> > on their own.
> >
> > Add a helper which checks both, similar to i2c_get_match_data() and
> > spi_get_device_match_data().
> >
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> Good.  I've asked a few folk to do this as part of various driver submiss=
ions
> over the years, but it never quite happened and I never got to it myself.
>
> There are some sashiko comments on possible use after free, but I think
> they apply to paths that don't matter for the ways this will typically
> be used.  Maybe it could be hardened though so take a look and
> make your own choice.
>
> For me this is good enough!

The very similar code was already submitted as a part of some other
series (and I believe Jonathan in the Cc list there as well). Since
that one is not an RFC, I believe it has more chances to land first.

--=20
With Best Regards,
Andy Shevchenko
