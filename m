Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912640;
	b=Ok5GuGIbo/oQhGonlTE6k0Q+pwHVPoAAfRIEbgI03vMMs1zxpNl3Iq8844p0OfiT1BCa
	 bgKTgafnfLDPFaAqflol1dTqwHqKaDp67A7v4cGOyp9t4gtYNL5qPTHAyxEzA0gnoAQwI
	 15b3k0DO4c7xUU7I5QBzSAZL9qbfC1UMweJprQug0HAfbuvF1nOPsX6JlTGkB8tsFw97I
	 8VRrm+D4qk80/FW6qYSkKvdGxdOCnvgBgz5HxCv4TNt4XvuXYqimF0ef/h+ldi7ptaH4x
	 wxuWcNmJwrfmL69+BHSJId+ZAij9DFUY1DBzvnA82NmpP8/1M/VjyDs3jjTIhRKUWaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912640;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gDZlAfyl9XFj9+GYzH+EhuZ6sfpsvuP5z7PXwBrlfwg=;
	b=L1B7Mh2yN991zhIQi/0tpxcX1+JXpiU/R9KVApKFwzxZrVPN6+biRdxbX0gqPtb6Oetf
	 Qg+hcOIwlCW7msxr5Xb37adGbj6TNHFZ9MXkAZqHikrXnBTrUg4HQCEyPtpKBi2uXuumx
	 eDE9sLIIrmV4E79gzxIzvNURDPGNKLJFzI7TvB3ihsYafQ5urjPckkORDsWv29Omz2W6k
	 PP7DBdqym1OwnX0eirlip57e4YrGeUoFsVRhNgpm3wFakHPK69HSJ9XE/SOPHv3YSNihK
	 rFmFE8hxKc11jljhagb4gsOW7pGSRPf1FVgkfHjkma8h1CvjSWFGqdhRYtctxzFtV2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXRSnVnO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E444606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cXRSnVnO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 020B51F00A18
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:23:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912640;
	bh=gDZlAfyl9XFj9+GYzH+EhuZ6sfpsvuP5z7PXwBrlfwg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cXRSnVnObauqeAIKUO1CFhHUig9A+1+jjuWa7v5ut4oJmudIgmAv5Kvy0aOi5ssYz
	 c0Va7QNZuIVnoaAglLi1gSxaLmqzWNW4oFGNJ9RuFDDSq3YkGrzP5ewnuCEWM1uSbz
	 pXMLS/ZRsA1cfKnmiG8f0xkp9//o+ZUgT718C1N2Msv/I7fAfKtLvJuDNVO+pC0TWo
	 Ew/e0JGu7s3BgqHaCAly4ldscFx+1SojM1qJEtQlW6aXJBBZhDoKWlsgsIUHSJ+eeE
	 Tq1i97cImQTghTK1dd2V18MCsf1dGRPsSYlM9kL0CKyzujBTDOcn3PEKHPNh1zhoMo
	 v/djpkd192GHg==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b00804c30aso9518361fa.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:23:59 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGt151C4BwWgY1+1uWHOxUedtMdYL63+LszIIViZCWs4i2jjLp1alOJCvCLCYEmQtRRdXsDz/xnrS2PW8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUMLyJ6LkX82GfxaMMnbvrgXxXQteVxDYk7N1u7/Uo3Ft92j59
	9vyBGv3MOz47OYbY+GdWNajG/uGr4634mwdAcCI9gss8WsuU+D0hR2xMVVtxpgZDaZZc51qlTq0
	UteQt39mECHMkNB7CoQOqePqfMeyMGqo=
X-Received: by 2002:a05:6512:3e0e:b0:5c3:a0db:76dc with SMTP id
 2adb3069b0e04-5c4218dd0d2mr709878e87.17.1796912638762; Thu, 10 Dec 2026
 06:23:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
In-Reply-To: <20261204-pinctrl-fwnode-fix-v1-0-8589cbd35fb2@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:23:42 +0100
X-Gmail-Original-Message-ID: <CAD++jL=7CFoo9S1RBZbu-uGM-gpHW1FJLRftDD5LhOYG2rF4JQ@mail.gmail.com>
X-Gm-Features: Aa3M54oTokLvUbnOuuEoLe6jmc3ELEAfTesVuiH3HLYqnvbc7m9RSx-SI6iRkaI
Message-ID: <CAD++jL=7CFoo9S1RBZbu-uGM-gpHW1FJLRftDD5LhOYG2rF4JQ@mail.gmail.com>
Subject: Re: [PATCH 00/12] pinctrl: Fix firmware node reference count underflows
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Support Opensource <support.opensource@diasemi.com>, 
	Charles Keepax <ckeepax@opensource.cirrus.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Laxman Dewangan <ldewangan@nvidia.com>, 
	Richard Fitzgerald <rf@opensource.cirrus.com>, Lee Jones <lee@kernel.org>, 
	Joseph Chen <chenjh@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, 
	Herve Codina <herve.codina@bootlin.com>, Christophe Leroy <chleroy@kernel.org>, 
	David Rhodes <david.rhodes@cirrus.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
	Nikita Shubin <nikita.shubin@maquefel.me>, Bartosz Golaszewski <brgl@kernel.org>, 
	Haotian Zhang <vulab@iscas.ac.cn>, linux-gpio@vger.kernel.org, linux-sound@vger.kernel.org, 
	patches@opensource.cirrus.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

thanks for your patches, much appreciated!

On Sat, Dec 5, 2026 at 7:39=E2=80=AFAM Dmitry Torokhov
<dmitry.torokhov@gmail.com> wrote:

> Dmitry Torokhov (12):
>       pinctrl: devicetree: Factor out dt_find_controller() helper
>       pinctrl: devicetree: Do not re-claim hogs for sibling devices
>       pinctrl: Add optional fwnode to struct pinctrl_desc

Applied these.

After this point the patches do not apply to my "devel" branch,
and needs a non-trivial rebase (maybe other patches fixed
similar issues?)

Yours,
Linus Walleij
