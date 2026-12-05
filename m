Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796507287;
	b=xHuQlSFuWC8QS3/1N5diqqZb/+VlZqs7wls5RcUQYyzX68Y3u8OO1qRgsKogF+XFKXBu
	 vDKoVEFuuZr3l57tCbsmZfGg6syqY6paznF2qx0zMM3E806V8XXbpU/3G4AK9AyzVJtk/
	 Hz70WTTxh54AdUbYFuTRxwEyZ6EmVLTHD6dZtJGiZWPHeDHZ7sm9h5tVZ4+kYisfKepY4
	 KYXal9N8BOC363W3GinZOl3SiNCQd0nk58zlei/L0tDRBt42bUhRzeFlu4fUcvH10QMrk
	 +aSn75OhS2/syYJsh9OkQv/AWAkHGT8HFgAACnzAYnDMKm6G1hbD8SyYS3UmmpbMOBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796507287;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ikE6bZP+TVh1u9Ln360yF56LopBT2N9d1lxcKZYEBKI=;
	b=0ZrzfpqhPAvdK89i85daeSyr6ZaVP87TJdNlhK0ZuKGfi4G7n/nTFMNxr12l6w+Xb0nt
	 aULcmmSzMoLAj2LI9RoYE2lb1RG6Oc7RADgkIYyH47lqTsgtFbZMNbavjS2Qpk19P0yeH
	 l7mauinJ5smX8IuL4PuifK2hF0IDNByZE238yTX/aGohIiatRssid+8CZLsLQnts4g8e4
	 lyLSNzTB3w9QNdcqn+Q8GLL5P9ol5oD6xTcyWk8u07Th0SKnCyee5rhxCKb0mf3RWBbRE
	 tLsK7rSAp+Sm3cT75pUgvo7CJnihq9rJ9u5ZiAKn+GZf/j8HL+i6yXculicbtYKbekg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzpGuUKP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DA8606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AzpGuUKP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9621F00A14
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 21:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796507287;
	bh=ikE6bZP+TVh1u9Ln360yF56LopBT2N9d1lxcKZYEBKI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AzpGuUKPutyl196RkUjpVhQG442e0bVUoGAoAZztx5hXVF6tcrYRW+5jC3JVp8pzX
	 pyX/OFm49JdcW5oBrqQ23IhnkVlXDMLXGN6RAVv10QQEaTrnanvfjOZbODMT3iaR9X
	 eUyMWlCK5+wwqjE/B1i/aSiEVZ9+yhSKYPUiPGON0UTH819LGsitlj8UAShAvkJ/ZA
	 AIfiTAgi4n2ZRcob/1Z66Dky/1t9z27RfKL0Q550kIgdxXQJKOZ5IobUOSJkT8JTa9
	 2f1lYdZJScd3KUtekMQcsLPbvd9Y3xDKkFpcR1YEvmqM5FART6xxHAi0oxBiqZD/bs
	 Mhcmyx+Xutwrg==
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b00804c30aso14195211fa.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 13:48:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFFvk/d+XZW/dnDIDCb56US7FTDDkvUX59IwC0qhRwYfHj9SbRC8p6oloZXFXSx+VXo8IR0dV9GdXf0Luk=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1Ky5TzsHRmsa3RK/SZnS6tekTzwicbzyA1Q2BgF0mpZvQMk36
	GeF2kTNPn7THmn34G/HpsxxLElpXHwX7PZXnrpL3f8+NnUFLLdLXYbu1TIV5Z275A4n8vncM1gO
	5NDFb3wF+3UCCIEFaPj7et6ZC4AOcwt4=
X-Received: by 2002:a05:6512:12cd:b0:5c3:6be8:9281 with SMTP id
 2adb3069b0e04-5c379a1e777mr2003910e87.36.1796507286413; Sat, 05 Dec 2026
 13:48:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ecbd05cf-9dca-4901-b38a-897c1fc3dbb2@web.de> <179635201453.779478.5221702166865365006.git-patchwork-notify@kernel.org>
In-Reply-To: <179635201453.779478.5221702166865365006.git-patchwork-notify@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 22:47:53 +0100
X-Gmail-Original-Message-ID: <CAD++jLmAWAnx0RQ25DRytnHQvCZHzaxqPzy7EnbLB3V3pnoy4A@mail.gmail.com>
X-Gm-Features: Aa3M54qv8idi6BpF8rHn24qyoEYNC-GO2DofkODMM1D8W9e6G0Hd5UsdP0am2TI
Message-ID: <CAD++jLmAWAnx0RQ25DRytnHQvCZHzaxqPzy7EnbLB3V3pnoy4A@mail.gmail.com>
Subject: Re: [PATCH net-next v2] net: ethernet: cortina: Use
 devm_clk_get_enabled() in gemini_ethernet_port_probe()
To: patchwork-bot+netdevbpf@kernel.org
Cc: Markus Elfring <Markus.Elfring@web.de>, netdev@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, andrew+netdev@lunn.ch, 
	christophe.jaillet@wanadoo.fr, error27@gmail.com, davem@davemloft.net, 
	edumazet@kernel.org, ulli.kroll@googlemail.com, kuba@kernel.org, 
	julia.lawall@inria.fr, mirq-linux@rere.qmqm.pl, pabeni@redhat.com, 
	linux-kernel@vger.kernel.org, kernel-janitors@vger.kernel.org, 
	andriy.shevchenko@linux.intel.com, festevam@gmail.com, f.fainelli@gmail.com, 
	Frank.Li@kernel.org, tobias.waldvogel@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:40=E2=80=AFAM <patchwork-bot+netdevbpf@kernel.org>=
 wrote:

> This patch was applied to netdev/net-next.git (main)
> by Willem de Bruijn <willemb@google.com>:

Ooops that conflicts the more urgent series of gemini fixes that is
pending.

Nevermind, I rebased and resent it.

Yours,
Linus Walleij
