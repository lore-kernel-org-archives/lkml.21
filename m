Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796151248;
	b=5kSYuCATmb7/85ugsvTOrhvS3HMIySzCxgd3sciqBONyNB7NDJjgikaRBZn8/t1RA+zg
	 8poaJpwgWMn7I4qYRZa1VYPe/F7q7IFIMee/atc6HRpJM0qfqCXSA0H1oDDDwGwcLOdHP
	 mnofSxNw48wspbG0+XS6NplqITEtvivkoqFDGbxAoblPgMQhDxubmiU2npTd7HEC2vRdt
	 MliBtc4F+6le8QLqCfVQGdJS75tr3OXYI8a5glfYBg4lk6bd/qeehXfAFK0tPX27PflYg
	 8UJty1W5Q7Uxi9yPlC43+Tqw4aAZ6xOuKi8gqeVcF3eebYOOnqQTLBZJGIumFSZD6Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796151248;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EhK7ASQ+tYIuo5QD52XImOUJxDXEo3hsHYQ6jca4+Bc=;
	b=2vkeD1BeZvyVUFdmXW/mWeOw55k18xIIj8erVoHN1jGENrXO0r4MQr3BfjaRHaVLvm00
	 H8QGW2szv6lFovibI2v6lr1idJzhpNm1gxE2qaXWXDnZjRWk/aNtfnVyUdeQKfXSWawo0
	 lttGPaEG4fjGUt23+OaU9+zyMzhcehnJpIAThIfUQaDGYUcGg9zRkuWl3054VDJg/zWo2
	 IwQ5e6iyJP64E2Nq7EJ+AQARHBZfw5QhcKa9AMNXCRXeY71gCbylhxGnnvv++0zyGuQJI
	 hen8tfsxJLamUNXg7A95RFO0hzwKJVsUrq4Of2fkYorS3HQeeYZ8YoRfmM8xWqE3S9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuMgTnTa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4129D606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:54:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JuMgTnTa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 043C11F0089C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:54:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796151248;
	bh=EhK7ASQ+tYIuo5QD52XImOUJxDXEo3hsHYQ6jca4+Bc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JuMgTnTagHY3V4g7PIlgiJxeWDlaroYJHwLMglZJSWBlJL8AWw3P8X51C8SWnYDlE
	 plR5/DZpiFZS0dpiCxdZJK8qFPYton0miHSyt51cWnbZBjBj701r7hxT0kIMFKM6ao
	 gZ6+lsipdQaAaBvhksvAoKgHhfBix/xfzV3iI2u87O8Vy8H+SdsVQZus5c8kAa4LOK
	 3qe4qphhP1rzJt+zxyO+SwMgWnKs5L1lCUiApAAU8aYomL2eB9ish3YymA0NW48wnQ
	 mDjt7KO2xKHRgNMxLKim68N6ka28jiNDw5dMvx5hT/bVLXERVPT1uEDYmMvcu7b8uO
	 A1L4X/ooa/eAA==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ae854fd0f5so95297761fa.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:54:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFcQxB52spC7XZyHkc5W2oL56C4/oNAe6u4sxbmZkCaZK7+Bi+O0PkWpu74pzFtOLZb/+fy4jGSzmAhhQo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Dk5qTS1o6hy5gU3Oh+YEG5ApvKr36UllagMJDrGo2IV0N670N
	+aoh3T4dbMzR9TLELMn4G2U4EzyLGoKCiJ8ZktWyH8GeUf1h43YzXu8WrrlCQRttZcaLkHtKPtB
	Bdcj+AMWa0m8fe3AduJEg+Ws8ARu2McA=
X-Received: by 2002:a05:6512:1042:b0:5c1:4c4a:f026 with SMTP id
 2adb3069b0e04-5c1bc6f633dmr11764395e87.4.1796151246812; Tue, 01 Dec 2026
 10:54:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de>
In-Reply-To: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:53:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLnmg2bTG9hYbNmJwfJA9VZo_4EbAgAO1ZwRqyF-NGGiHA@mail.gmail.com>
X-Gm-Features: Aa3M54pV1IkYxtctTNZTdHi6lnMY3y-vV4bJAiAjEbEdWydPKSMO1mh99EV35EI
Message-ID: <CAD++jLnmg2bTG9hYbNmJwfJA9VZo_4EbAgAO1ZwRqyF-NGGiHA@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: ethernet: cortina: Use
 devm_clk_get_enabled() in gemini_ethernet_port_probe()
To: Markus Elfring <Markus.Elfring@web.de>
Cc: netdev@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	Andrew Lunn <andrew+netdev@lunn.ch>, Christophe Jaillet <christophe.jaillet@wanadoo.fr>, 
	Dan Carpenter <error27@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Hans Ulli Kroll <ulli.kroll@googlemail.com>, 
	Jakub Kicinski <kuba@kernel.org>, Julia Lawall <julia.lawall@inria.fr>, 
	=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	Paolo Abeni <pabeni@redhat.com>, LKML <linux-kernel@vger.kernel.org>, 
	kernel-janitors@vger.kernel.org, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Fabio Estevam <festevam@gmail.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Frank Li <Frank.Li@kernel.org>, 
	Tobias Waldvogel <tobias.waldvogel@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Markus,

whoa! Your patches are improving and much more
interesting!

On Sun, Nov 29, 2026 at 10:34=E2=80=AFAM Markus Elfring <Markus.Elfring@web=
.de> wrote:

> From: Markus Elfring <elfring@users.sourceforge.net>
> Date: Sun, 29 Nov 2026 09:42:18 +0100
>
> Replace the combination of devm_clk_get() and clk_prepare_enable()
> by a devm_clk_get_enabled() call.
> Delete a clk_disable_unprepare() call on an error handling path
> and in the implementation of the function =E2=80=9Cgemini_port_remove=E2=
=80=9D.
> Drop the label =E2=80=9Cunprepare=E2=80=9D.
>
> This issue was detected by using the Coccinelle software.
>
> Signed-off-by: Markus Elfring <elfring@users.sourceforge.net>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
