Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307876;
	b=ItFORRum/cGPBFhzS0kku9SFFLhSOHu8K6dQTegxXmK7lu58n5m8XNOCsDziPxI3ABs5
	 Mdcu4xKIrNftF89ZR/VA88rsM52lvbeDcwNpQYbcrTDo+iWStHW4UADRSLN2uc3N8WXkH
	 sYt/TXE7+TkMKl1BnSjqQtKreC2GTBl8FyGAb9jWiQW0VUEl7U427xf5Gh7eckKvn1AFB
	 CU0TD4yA7ZNNBEUQWAmmszfG+nII+tSCUa+D5TbPGMuI9bAkYTbVfA4G0R6M1iS1SSEI1
	 N8XXYLGlOkV05cA3XYy28WfYLby1QaQk1KBTsnvoIO9rYS01XHDbCVRLabSSjPCIkhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307876;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6H9hrlwVywM//0V2N35MjatHdx1lnMH5INeX77lNMto=;
	b=CBcPidAEunIlaklCgldSibYZepDhkR55t39MLHkTG3J477PKU4uRjENbBH6hBjOTUO27
	 jMw8V3HR9a8+yRwpuAC8GTTNyXKrpanAEvL0OV0+BFFC+U2FSBN82iYydyEGTrShUIYs2
	 82m3QQU/Be/rzvJ6acEYxkKWYCTkmkhbxSo/3qA6P/keO19eS9Sr53GJx10C2u4inJ87i
	 aJlQfffcUenJcGf/tEt4SwmOF4aLxZ51nzHaN0/zNRwHZqWOpe6EhS6yWcMKrFIe0lIV+
	 7Yh7woOt5Ticig6JAvVlQTtZThw2jWWRGkLebulFybnP670VoSykE+byvBlvpB1Q8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBFO7ree;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF01606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kBFO7ree
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09A0F1F0089C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:24:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307876;
	bh=6H9hrlwVywM//0V2N35MjatHdx1lnMH5INeX77lNMto=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kBFO7reei6X79bVCAktu3Fv/2k9bOMHTnlcs7zSd0FE1whnMrJyoXV3D7vfMSa4qw
	 8dmfnWBFGhr8fLOJnFnvIcDfTbG70sx4AUPxl3nIRbb4GgcjAfKqVdKeuLVQTNGXKS
	 178RvbTnDe8Mh93QKISBVNSeKHwAFgTxwbR63E4aHVWK2JRHrt7pAMKTG5OvbZ2FpA
	 vMz2D4DIbWffS99kZ9eZ0F3LcHoZiARZNCmHCEo0vGsIyyIN6WP5y70mGtS+rmxKi+
	 h8Ikz0cdLeKzA9WxTJvkZT9JctGMF13Xbr1oDhqoW7o7qgfkAhUzffC52pWhTHJhmU
	 7SwG9FZsAiYvQ==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c378567fefso707282e87.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:24:35 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEiepLH4yNsHXyK3ROLVJbVN6nOIfXx1bmym9RfOUivSlkTKZsd2pMl8oZaHtWay9KsgkXKHIGyVFBVTuw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zEc7bb/P8BsESuk9zZ63HXemFIa/jJI0sMaCHuUjCn2pDA+7f
	NTxwu0UnzhGyHRQArJXVymdFwNYFbJ6QyeCHy/2RbfsiJKxvZCKdg9sOWMaYDber6mKQ+ZSZnSH
	fu+mPF1cfG/5PdPchkLe6gdoJQDmqbso=
X-Received: by 2002:a05:6512:b9a:b0:5c1:acda:6dc3 with SMTP id
 2adb3069b0e04-5c1bc6f6c92mr13283941e87.3.1796307874805; Thu, 03 Dec 2026
 06:24:34 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <59c7992d-1c83-4bf1-a2f4-c853d4777190.ref@yahoo.com> <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
In-Reply-To: <59c7992d-1c83-4bf1-a2f4-c853d4777190@yahoo.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:24:22 +0100
X-Gmail-Original-Message-ID: <CAD++jLmmBNdUKhW+CRLT8t0uEzzHBtn_uOQ2cxmMfgQwPRz=Rg@mail.gmail.com>
X-Gm-Features: Aa3M54rZjjqLuZ0UTNyRFKWePQK3shnRdEM4Ex_bkGF34FncIjKUWXsMmBAIPRw
Message-ID: <CAD++jLmmBNdUKhW+CRLT8t0uEzzHBtn_uOQ2cxmMfgQwPRz=Rg@mail.gmail.com>
Subject: Re: [PATCH net-next v19 00/15] net: dsa: realtek: rtl8365mb: add
 support for RTL8367S-VB
To: Mieczyslaw Nalewaj <namiltd@yahoo.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, kuba@kernel.org, davem@davemloft.net, 
	edumazet@google.com, pabeni@redhat.com, linux@armlinux.org.uk, 
	luizluca@gmail.com, maxime.chevallier@bootlin.com, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, alvin.sipraga@analog.com, gusfmora@gmail.com, 
	kuncy7@gmail.com, fabianotassotti@gmail.com, gabonpivovich@gmail.com, 
	contact@c127.dev, o.rempel@pengutronix.de
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Mieczyslaw,

On Thu, Dec 3, 2026 at 3:09=E2=80=AFAM Mieczyslaw Nalewaj <namiltd@yahoo.co=
m> wrote:

> This series adds support for the RTL8367S-VB (chip ID 0x6642) to the
> rtl8365mb driver. The chip belongs to a new "family D" that differs from
> the existing family C in its VLAN and L2 table layouts, speed/RGMII
> configuration, SerDes (SDS13) and untagged PCP handling.

Notice you now hit the netdev max patch series length of 15 patches,
the series began with 8.

The AI reviews have this effect. Also on me.

I don't know what can be done about it, maybe (sub)maintainers
can start merging patches from the front of the series when
they look correct, but they have many problems with the
AI patch flow in general now (also me, since I'm also a maintainer.)

Has it been discussed to make DSA it's own tree (like Wireless)
so Jakub don't have to take in everything? Or is that a bad idea?
Or nobody wants the job?

Yours,
Linus Walleij
