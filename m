Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797454829;
	b=aolkSubH9Aha99SfT8UL5u5vhmrmb7jxTVmUlsYLXmZlZ5gdTe2UBclfkddhM8HwE88w
	 5dE3K2k2ESi2Hiwq6Al0QnRnTOI8D3mh0/kahjuvKtOGI0NSA7PFMcXHt2iua7kEJnf49
	 zz+5MymS3ulwxX6HdZcD6lI6XFH9jKBU5V0q+ZN+eiaiak4ffzTPewef0bKH98i7qO28m
	 ByNAmL1E7pKWRxl4LA8ruIBzIcZuF5OgNyd+xNEgabD6EI4qCLd0fL06nhyIeH3f8Hm0D
	 LWw95qp+52ESaN5SrxUpaOFzdrkftJFIqksAB6nUqGiNaVgN/r3hZSpsnkZbsLG09eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454829;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Pd/07eGADujmtZpXHo1XEgIGp/yARbtSCVmKXTsO9V8=;
	b=Iw/xvivSI7QgzljqL7xGG03KK8rgCsqRXQu0/fDsQkB6Wm8iBy8uxX9xt7eF6NqjqEpy
	 e2wd2tOPZTDTPrbI3Cl1NA+TGoktXBUp9p9Fq+Hgu6rBOp7uWiTeMapeZO4X7N2Im2/uQ
	 HtWlRQLuuLHp7dme6OeFP/6SnCbnHEqieqB4Brw1C1kscoMN8H6aV3TBlGslzmNCkbGzM
	 LRa7bxzytv7xPmumrl0gGRUMDEkrm7/nmgtdwaGEMdaMJYCBjPXab9PtCeV+2c+qCRdvN
	 QOFFLW0hR4Dw2GE8yry3ShvuST+EeRQkwF2ZRest088TCCoqGcrlwp2Clnk/NDxW68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsqJ5vSd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B56F960A5BFC
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:00:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsqJ5vSd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 865141F0282F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 21:00:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454829;
	bh=Pd/07eGADujmtZpXHo1XEgIGp/yARbtSCVmKXTsO9V8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fsqJ5vSdZiKXzNTIhLt/X30/dm1vwEXoUz0j6/H31d38QWSqpYtCGMahS5VZNlTEy
	 9ILTICILSqEvREhJjXELhWPksEocg0f0kbqfvBHgnbzHm01edjqeHIqbwuTEyst4YC
	 WX5w+Cxsn48yslLtgj/YbruORK4iDfT9snbFE8ZbE2/4ZarraXh2GxxklWWKVcmfhI
	 IYsWYu63cFjtgUkmRKTFaVQLxcCWEnzSvzQwtXeGaj0CH2hkSGfu2RPNoiZ3Smghb4
	 7uwi2oNXW7spadt2k3QWvxlL1Lo4zuINkRhzQDN51+ok2EUdahe3Ww1dGkqK4o4JUY
	 I4JX79kJh7Isw==
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3b0967fbe4eso957171fa.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:00:29 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF+hqpRooaUG9PW8GrXEX/BBeG8ZMIn1bQkQ+UqKYOkA0RUXLOq6czoKRNlHda09nARZW//Kq6R/hYw5D4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHx+RBgp6khRmFba9xZN0Psj2c64CPXkQLBIdw7MUlo6zK4c+Bw
	/OCaDeq+i9bXVBWOy2JncXqX3oI+bGn6h07Od2sJRCtgjaNIQ8xoiUJohtExjjhiJpGPqAVAHIE
	Bq6RfHIXAu5u832yg3T6+AY4mQcKcnFo=
X-Received: by 2002:a05:651c:e0d2:10b0:3b0:48c1:f514 with SMTP id
 38308e7fff4ca-3b9ca2c8e10mr8356861fa.27.1797454828115; Wed, 16 Dec 2026
 13:00:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215224738.191955-1-wafgo01@gmail.com> <20261215224738.191955-4-wafgo01@gmail.com>
 <CAD++jLnQe=juJ+FBxLTEuPuVuth0wgBqpsqC5tNJ8Vh6Q8Sgkw@mail.gmail.com> <20261216203107.123295-1-wafgo01@gmail.com>
In-Reply-To: <20261216203107.123295-1-wafgo01@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 22:00:15 +0100
X-Gmail-Original-Message-ID: <CAD++jLnLN0oKo6XpK0igLm8MVuT49NMyR9OSR9FnKsJPirn2rw@mail.gmail.com>
X-Gm-Features: Aa3M54raPFv0ejBsATYVAc38SYf31cRekIxJwmKQX2dd21UDGlTVJGsUJpTTV6Q
Message-ID: <CAD++jLnLN0oKo6XpK0igLm8MVuT49NMyR9OSR9FnKsJPirn2rw@mail.gmail.com>
Subject: Re: [PATCH v5 3/3] ARM: dts: broadcom: Add ASUS RT-AX56U
To: Wadim Mueller <wafgo01@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Florian Fainelli <florian.fainelli@broadcom.com>, William Zhang <william.zhang@broadcom.com>, 
	Anand Gore <anand.gore@broadcom.com>, Kursad Oney <kursad.oney@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Jie Feng <hjf3108@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 9:31=E2=80=AFPM Wadim Mueller <wafgo01@gmail.com> w=
rote:

> Not yet, and I should have looked earlier. Yesterday I sent a series
> that adds the BCM47622 WLAN power domains to the old bcm-pmb driver,
> with its own PMC3 keyhole access [1]. Your bcmbca-pmb already does
> this, so I withdraw that series and add the BCM47622 to your driver
> instead. First the two WLAN domains, the WLAN driver needs them. I
> will send it after the merge window, on top of Lee's branch.

Aha I see, yeah for v7.5 we have an entire PMC complex modeled
the "righ" way with MFD core device, reset, pmdomains, hwmon,
clocks and all.
Series:
https://git.kernel.org/pub/scm/linux/kernel/git/linusw/linux-integrator.git=
/log/?h=3Db4/genexis-xg6846b-bcmbca-xrdp-reset

I think these could be massaged to handle also other BCMBCA
PMC/PMBs with a few new compatibles and patches to new blocks
here and there.

Yours,
Linus Walleij
