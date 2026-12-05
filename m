Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796509491;
	b=hTIKzlQwQ+iTE/Wo6W4tiTKOdkZY9TBkE0+BzOvoz/545iBjgDMzouQghXl/QURbnWsw
	 8dOdit1yFfIOWv5AEWSD3rDcoq1Kxq1bbF/hL6K4XbmwngDAcAEyveffr3swOO7R/GA/Q
	 UiqgFvJmtKz/nxR4oV3alg31YVGGkPuBDYbQ3/9Mquq4+nHWs1x2N8O7SHAS5zMaoUjdU
	 wzKmAPd00Cy0TxpCGDz2J8zP9URVFDE90pCEeagjqolEy9HqxchCq8jvaGCUKlIak9m3l
	 9ig39RXmv9BjDQ/hb/4jSKvkzbKtFbnDm5Su+nRg8/LHeLTrRqpWl5PIKz6noC5YZRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796509491;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=04sXqCRbGR7cX9++Jhjrw39uGstyPYTZCMm+kGARgT8=;
	b=FrwpP4A+kPCqtGIIXkrLS3fd/uPA7L6jb36fb9ab6lHpbseAhizlolC4FKav6+xDuQWP
	 D2tdU9JeEf3PyBaOZvDGQcdzryyB0d3Bm5UD49/P2dFThcbVa+UiPvyf80HJ5DIWvyrB7
	 OJCmXCBAYPbOTSu9rUk52XrDj/aJCvj4PtWyr3XhF9++fd7H+G4dfpS4KMq99z1SnIFoi
	 /39QY9N4LVw7WtzMdSilZHC2S9l+zTt9GWz4PLsCnaVyfssUWPbBy7ZtDjCXd4iG4fvQh
	 z7m3tebDI1wyHXXx+RC9AkxZviYKbLCs6LiIOABxb7c9UFwlmooJRuffb9PveDR8nNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDvPvCSG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5DBA606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HDvPvCSG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5508D1F00936
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796509491;
	bh=04sXqCRbGR7cX9++Jhjrw39uGstyPYTZCMm+kGARgT8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=HDvPvCSGvpgAYjPG0McHq6BRT3+waDTQM8kktlgWHGoosfIxlsFkClLQiXCMisVVz
	 rc6hjuLq9BQIAmtyNWGHFO/iSZt9eWfLbJavgNJ4q+hetOPr3U2RbCcK8EF0wWSEp+
	 KEU+dX40dONrnFQlzcNN2CRsksZMuGmU/tX9JwqvDcjXU+rSaEGMRWJZ8L7wio6o3q
	 x0zR+4C+Eluvywnvlr5N9KxdC5HMi0kPIqPDYIrWihtDg7lYuOMvRgZoM+YNvvazgP
	 HBemHr1BvxKG/xheObulpj0xIg6Wfagp+z7j/uEO60ThkANw7oA7WSUJO0aMAE6RAg
	 +3Jrh03HIh6Qw==
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c17ef1e18cso1478688e87.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:24:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGGABgK5Z7MHcvXSM0NVG249yJMLtv4SAKBUYBeKqAHLyUaxpTrcgNKpLq4LKWAp20tt5OtK2XSeRD7npk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ0+Y8mDSHJ4RJaiVUkM7z5g+RpYuNVRlg6jOwfF80BiBHBGbB
	Ms/efgUmU6w2h5FR+utud445ugwhUowmMvt10R2c0qbAll6Rv7yLSGXMkHGkm6GQojzsnA0w/ao
	fscLmb+R3O8v+U6LBi7iyS28BRrfyNGs=
X-Received: by 2002:a05:6512:3d8a:b0:5c0:a57:1d3b with SMTP id
 2adb3069b0e04-5c386189d05mr1368383e87.43.1796509490115; Sat, 05 Dec 2026
 14:24:50 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130063013.830741-1-rongh7426@gmail.com>
In-Reply-To: <20261130063013.830741-1-rongh7426@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:24:37 +0100
X-Gmail-Original-Message-ID: <CAD++jLn2TCi7P0pYryhemdj-=C70p6y05G8nGZU=v6Tekf6xvQ@mail.gmail.com>
X-Gm-Features: Aa3M54o3oYzfMYwCB-KhV7mjBXIua99c26Vz8q8N_Vetvb4apdOfCNEjv_hONsY
Message-ID: <CAD++jLn2TCi7P0pYryhemdj-=C70p6y05G8nGZU=v6Tekf6xvQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: rp1: Return -EINVAL for pin settings that are
 not enabled
To: Lin Tzu Yang <rongh7426@gmail.com>
Cc: Andrea della Porta <andrea.porta@suse.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:30=E2=80=AFAM Lin Tzu Yang <rongh7426@gmail.com> =
wrote:

> struct pinconf_ops says that pin_config_get() should return -EINVAL for
> a setting that is supported but not enabled. rp1_pinconf_get() returns
> 0 with an argument of 0 instead, so callers can't tell an enabled
> setting from a disabled one.
>
> This shows up in debugfs, where the generic pinconf dump lists every
> bias setting for every pin. With a pull-up set on GPIO17 of a Raspberry
> Pi 5, pinconf-pins shows:
>
>   pin 17 (gpio17): input bias disabled, input bias pull down (0 ohms),
>   input bias pull up (1 ohms), output drive strength (4 mA), input
>   enabled, input schmitt enabled, output enabled, slew rate (0x0)
>
> Return -EINVAL when a boolean setting is not enabled. The slew rate is
> reported as a value, and 0 (slow) is a valid one, so leave it as is.
>
> Tested on a Raspberry Pi 5 with the Raspberry Pi OS 6.18.39 kernel,
> whose rp1_pinconf_get() has the same structure, by setting each bias on
> GPIO17 through gpiolib and reading pinconf-pins:
> - before: all 54 pins list all three bias settings, and all list both
>   input and output enabled
> - after: GPIO17 lists only the bias that was set, no pin lists more
>   than one bias, and the 26 pins that list both input and output
>   enabled really have both enabled
> The mainline change is build tested.
>
> The bug was found and the patch written with the help of an AI coding
> assistant (Claude). I tested it on hardware and reviewed the change.
>
> Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinmux/pinc=
onf support")
> Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>

Patch applied as nonurgent fix.
Thanks!

Yours,
Linus Walleij
