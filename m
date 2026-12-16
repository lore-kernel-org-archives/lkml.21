Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408537;
	b=O9Jc4o2jc+ugmCft68lkjz94+DhBs4oZ/+nTmoGg/WxU2m6csWlofcXK+kB4Lx504FAA
	 c06vISwzPMfw0YQibia21jjgAO//924CNyr8rXcyAgFZY28Ec9DaZ8iyut+pP23DPOD0m
	 e0f7bkebh3x2IlMcmoybiBkXwt99GgZIpc6zFwZMzmmxfwrR5omZPsevP7ITL1bIcEh1i
	 reFUK2fExKoAFP3cwdbQVJSXURhr9fDsfhHTszFDZTOu21IoZ6QZJKjcphMWoJNRtpyYc
	 XF6+wi+mCp5SJJjdym1uZxuC38gu5OqcR+4MyY0ZreBNwl48Z8dLe7F5u9+JZRyAa2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408537;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=UJTxzeEUgRurrMCMJOXBS8BfBfp1erz796HpklDpO3k=;
	b=i9xudrJuwcEz2C733lT69D7J3nRiWlUth8UCSlvSi2jlf4/ErPIlj5Rx52cSJjyTMC5+
	 /s1kz1ymGxp/GxRHhXB+LRFDMM1DxLn481tMsXiJp8ybseEAhiVk7QxZZaSQsYcWGA2LZ
	 fWsV+XNSEaNFDKqpN/JbBcF3e0ySgQEvB3SCZawQSSkLq4fbQWkKbSFhvCsVRZIhyRWTL
	 C9Iuhb0wBS8glWJ0hBntJOs3TMIho5SUtDPKzKEqnciPTbfHaVUtFjHetncv14uu5+aDU
	 Mhh6ahH9tn2XBmV34iSN1XVfiwZx3VyXKj88+5xvRtn/LMOFbgyBTYwGN6TdMxqTcRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UERR13Eg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691EC606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:08:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UERR13Eg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25CDB1F01577
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:08:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797408537;
	bh=UJTxzeEUgRurrMCMJOXBS8BfBfp1erz796HpklDpO3k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UERR13Eg36dq9T1zBN/4EtF+ESmKj+yWedw6geoc9zpSgXpfaNbFn8qztFiAxLliV
	 rfUGw9maZ1DQiT0MgA6/wZiWVdHN3ISb/JQzZ+rSL47uE/ErlzabWUigOuQPINCYXl
	 iWxCbelHiAL/89bR7b+WUUBwd5JzJZGEsdqvgYiOPBh0B6NuxcD8BxQf6bJgknxUXF
	 w8QNU91Z0x845PcCFfKO4J0KKc9F/zGP+GFPeTR/hAJnkI0UjkjireXa2BD05sNjzw
	 jyi1mKxZbxpzEpFKz4LjiCbBP2ErZ505i1fMb/qJlfn9U+03N5AO3nMfJpQw3Fe6Sd
	 DdAof6YWdUHkQ==
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b03082c3d9so18175961fa.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 00:08:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFSXQBF5r3IQOeRIvaDekM1CLlsmuESW3OdVS0r62RXJzoe7fu63G+Fmokh/sKpg5aDBKjLWAQjcaEfBNU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfOsvxebctuP+3c8hDjOV+2R9RbdskVXsx2CIgCLwMpJDgiVso
	ExcTAKwXHjUPSkKeoW97CrmZ3Tz9L25M8zhClJimK27jafmcIG00pmHyWOiB89+EmhRte29CNcg
	CCb19XKWxIE9DYzUlZcbJAOk9ds7XSvc=
X-Received: by 2002:a05:651c:a202:10b0:3b0:3eee:1f41 with SMTP id
 38308e7fff4ca-3b9ca2c9ec9mr3982591fa.28.1797408535843; Wed, 16 Dec 2026
 00:08:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
In-Reply-To: <20261212-pinctrl-fwnode-fix-v3-0-17b2f02d030a@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 16 Dec 2026 09:08:43 +0100
X-Gmail-Original-Message-ID: <CAD++jLmMaEXhRKSC9qkSE6OptBDFAyjmT7xos-dRz4cuDYwpZQ@mail.gmail.com>
X-Gm-Features: Aa3M54pL6eaJCYmDtoL3ogBY34MLS25pLj00WAprzhkWqFgf2gBkhvi_zWsx0Z4
Message-ID: <CAD++jLmMaEXhRKSC9qkSE6OptBDFAyjmT7xos-dRz4cuDYwpZQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/9] pinctrl: Fix firmware node reference count underflows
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

Hi Dmitry,

oh there is a v3.

I ditched v2 and applied v3 instead.

Yours,
Linus Walleij
