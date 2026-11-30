Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072905;
	b=nMzhuwWPuKpqMlO/lzqm4QsED12mMeCzpKXm9TMXFAo0GODUCU0LJ7LCYCeSGA5qtBqD
	 DHIpsmVYBFV1MXI8kD6njoV3vpyzZtHtM7EDadobHWw7lFEbad81D1ktltxWLwQGl4+3+
	 sQRs4a+uvP9uWdhPsmK6x3Bjl5N41wBbeD9Ux1sYgjMzB6TdFfG6lcKCSCNpi3fYLRI+W
	 6AZymxePq8L6quwr7ctC7sWIBcz7M4sFEPdFLbrY/2kK5zTA8f6jPa+5CkxaopLVE1W0h
	 BkNL8lJebA0ACIY/Y8n+Zs5elju9igC9JAt4BXcywnDtbu+w5zy8s+Lagm0EPoltyQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072905;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MaByMDG2oogxGufg6qT24za1ZlmeJbs1i8At/CrdIQI=;
	b=XrGOle+gX5ziMgFsdnay3Grabj2gKj+TegashMqIy11W2lVBjm0Yau6xYJmHqxsamiA2
	 s7Unia075cmzPX5CCZ9aXXNPOLt029/2fKlaQUnNEQ3N8mzDIBE7P3ox+DcROuT7bmdNT
	 zD/J8BKlzQj26fRz7dCVUqwIzGVO5+g1hrcv/jAQa2NhLgJc2/9WlZEGSA6h0WNpOngzT
	 iO+FniaRn3be5W6jxZce6XE9Xi94BBFWRavyJDAlUZTiHhDXD51JskcNZu6aM/AuKq0RZ
	 4gjMG2L1gbfcQ4cwcCn0CEayn70cU1Ku3i2g6Q6/hKHJFjP9d+8y4iCZfKStS3Z7p3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLAQwTZy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 222FF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NLAQwTZy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC1FB1F000C1
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:08:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072904;
	bh=MaByMDG2oogxGufg6qT24za1ZlmeJbs1i8At/CrdIQI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=NLAQwTZy91ZaTPBuXwD2fB6qLmoOapO7GJZ/mLD5c4fz4xi8kAgkxLxUJeEjQTbY9
	 607Chl4uFZH1DgmugiYvapJtkW2Uz972ItEy6HTUuSD7ah/Vvh6fY0OgZyE/MELC9t
	 LiCrOLKpTWSEQdT5gxpZszhM2XLGEHYsB5LyHuEw4+RMRpoLp5ObuW5pFs3eLFPGcW
	 dD3T1/oBiffi5nfmNgY+94wzf8KHijgJ8sDk9CRPm6514hWzFpj6U9xZOnAmm4a8X2
	 GXES8yvPt5BjRNiGyAsKFU370+684GsdzlifKkLzQwQ1tmyAulokDn6o+eNuJXANrY
	 Biv1+Ra0y13xQ==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3adfed9a887so101450461fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:08:24 -0800 (PST)
X-Gm-Message-State: APuU4Z+RHPmGyvgFo2yq8vJoaP6sr+zrDcCq8S4q3+HrgG2BGaEOoDeC
	R4y4xJ5q6u0ES9aga8xApnOfN7RVI7gWG8fY/n2gK1noTa2LRna5/aeN7n3G8oxDmLUlJutA611
	gplXIlOTW6mT9+ZPJH9QfOOWhdcZrmYo=
X-Received: by 2002:a05:6512:a8d:b0:5c3:5f67:8971 with SMTP id
 2adb3069b0e04-5c35f678a2emr491492e87.44.1796072903518; Mon, 30 Nov 2026
 13:08:23 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127140602.2790001-1-lee@kernel.org>
In-Reply-To: <20261127140602.2790001-1-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:08:07 +0100
X-Gmail-Original-Message-ID: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
X-Gm-Features: Aa3M54qfiA08o3JNNf6kWjU4m8rK_5zmtgJTscydV7EifdHjeKeSMOG0b-4IiIA
Message-ID: <CAD++jL=54Gmiq_Tyh7qcMJXPWDVTDPWtDMqpXXTQQeEGtA-5yA@mail.gmail.com>
Subject: Re: [PATCH v3 00/12] pinctrl: Fix memory leaks, OOB writes, and
 resource handling bugs
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, =?UTF-8?Q?Andreas_F=C3=A4rber?= <afaerber@suse.com>, 
	Andrew Gaylard <ag@ffroot.co.za>, Andrew Jeffery <andrew@codeconstruct.com.au>, 
	Andy Shevchenko <andy.shevchenko@gmail.com>, Avi Fishman <avifishman70@gmail.com>, 
	Benjamin Fair <benjaminfair@google.com>, Dan Carpenter <error27@gmail.com>, 
	Dvorkin Dmitry <dvorkin@tibbo.com>, Haojian Zhuang <haojian.zhuang@linaro.org>, 
	Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, Jacky Huang <ychuang3@nuvoton.com>, 
	James Tai <james.tai@realtek.com>, jordan_hargrave@dell.com, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-omap@vger.kernel.org, linux-realtek-soc@lists.infradead.org, 
	Maulik Shah <maulik.shah@oss.qualcomm.com>, Nancy Yuen <yuenn@google.com>, 
	openbmc@lists.ozlabs.org, Patrick Venture <venture@google.com>, 
	Shan-Chun Hung <schung@nuvoton.com>, Tali Perry <tali.perry1@gmail.com>, 
	Tomer Maimon <tmaimon77@gmail.com>, tomer.maimon@nuvoton.com, 
	Tony Lindgren <tony@atomide.com>, Tzuyi Chang <tychang@realtek.com>, Wells Lu <wellslutw@gmail.com>, 
	Yang Yingliang <yangyingliang@huawei.com>, Yu-Chun Lin <eleanor.lin@realtek.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Lee,

no point in holding these back because Greg has said
we must fix these and so we should, so I just applied all except one:

On Fri, Nov 27, 2026 at 3:06=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

>   pinctrl: single: Free pinconf settings array with
>     pinctrl_utils_free_map()

This one has a nontrivial merge conflict and needs rebasing
on my "devel" branch or linux-next
whatever you prefer.

Thanks for your efforts!!

Linus Walleij
