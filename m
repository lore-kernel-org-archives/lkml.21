Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797138855;
	b=V09ArEcZdSRss5Xseg4ngPQ8zbEHA4V70clseIDRhiXXzKnbITBNpUS+FH6FrlO7zng9
	 d0vY696tYKrFUe0RBKIO/Vr+lezs62J+titBsY2dAP0WEifwtW0i+6FZ1mh15xntZ33AW
	 ltCvYEvOzL44FGCMKDzKrWiFuEGqcIyBMu2ORzGDb8hOuo1rmkNnGucNS0XHJVKYXlqH8
	 ReXikFtunMFx/b/fxWzTObrm6Frr0KP58tIVPk2r7LHYZctwepgHZ/q5eYD4DqzinOA24
	 U5tIR3jI4EfrS4g3Sfnjb6OtY95iGnLV43SuGruZLNbbtELja/lFRnjzrKOl/dO/ZGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797138855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
	b=nZR8MrRWUsDo83huJ/XQTZQJYsjJ945uIZASby2TjyQ7wDyPGBksC0H0Czcl/NR5jWL+
	 j6TqeO6ou/+NOKVCdIyX6tP63y/L3Zq/KWomAPcjPFlJ6Ds2hc6/h5mEn4t4Ep5Tq3zFT
	 3zwUuozvQ3omyzChaBqnpdmiPRzBBmwxCgQ3agOcYe0vzMwwf7r9q1gtOeC+FuwhZFOvc
	 5ilJYGwEeSxkCVDN58HzLAhYC5rRGK2WVekkn42zcouJHSp9E9ugtO/C6JYeexV6qCIsh
	 IgUBCtManny/UY1LNtHmewMMj373YA7uiVKGt7nmEbAawefhSXFPu+qH6mPvhw+4mGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMw6zuwl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44167606A327
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 05:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44167606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hMw6zuwl
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bab377105dso2810086a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:14:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797138853; cv=none;
        d=google.com; s=arc-20260327;
        b=QOJWWDhoqSvy/YpgoNqjq3mHYGD8hX/zvk0aU0appGscyP1tk4PcpXRYyyLnCHj9kK
         gwEVLDE6yLOtHg2kv1af82Xl2Onq6e4bbUJ8X8OcWV3eZC1RFERacne7Fjb3WpL8gsHg
         JXxWtjET45bjD0J4j4IwzL4wM8JDK2aHNVfwpN1mX1Dkrs2Sn3bOMqVnKmh0CohgmjHT
         //A+dKn9zVjKCaHxhS2zUr8TNdfssH1d+Wgot3fj4JwJ29lGRZg++4/pn/HIojwNXUur
         x0s0Gtti+VpsuUrc9Apv+TqrbM4YzjV/f1YEFLJDId7DXLGAiC7mmopzuIKdY5F3BnbR
         aSUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
        fh=xwnpAN/p77tuDk6QVLPFuZoEXNo7I/9m4R76WtAFa1s=;
        b=gZ5ijQ7gl/3/upwFJDOsHHcDx1y0jJr9X1HI9N2KUdxYzc9tKUc8rfGwlk3ru+ZZyU
         fhMFxng/GQTt84aJbsvH3z6gZmqEKWzbfz/ChcC8yfr/V9gEOMBOzQ8djZqWd9GWH3YS
         2MmgW7t8TYwz1Kw7Xbb+Idh2Y/Cui74Y0mORvWXuzrWtwLCyz2HKIgh/BYl0P9Ac5CVQ
         kaNjDjdYbIuvd2YGQ+mp5+uKWVzak69tsj0zYRikBVwQ3VuzgvBirzZdBwCEmW8IM6Jz
         RnxmAwJ1whOS5weNRlE/S/fM4g00l7bMkcMau9qyaOezenTLwY55DkeBt/WmaozA/hOZ
         llBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797138853; x=1797743653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
        b=hMw6zuwlyBlJ1CLmvEO3WeJERLWPakwOZebWVhrdvdD6Fuv2qXLbYmWTYzpjW8N/CI
         mYmvFVDdL3m0dKuvrXFsWAGT/TEiBru4ZOST+htyAIu0Hvz34GghdHOXZ9GTFRaiw7bn
         y0QqFxSJJPcxOPYuM3DsMdmn7UdsJbz9SQdH96SnwNqx9IbLW4MB8efO4Nh3Ds0DWWbQ
         L9hfRWRF/ElSy9VJeyTajNIG6no8mDIbkozFab6xtey6O66mQmm8ABU867Pqm5tqpnd+
         G8VFlHRWEvf7Rg/z4aVJD2Bj4Q28H5EUcdpylctyW7vjZBnOZC5O/yRKotj3KTe69Nzu
         pXYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797138853; x=1797743653;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZG69ZxbQz9xAf3F5BrzPZH6hQXr2NNcRfFm2zgpMDzo=;
        b=ooraJ470ulzTZKecFm79ESpTew/AxS1Nzs28N3qd2z2iIvZk9fgyKso6bGQJRyYXf6
         dSyc/8Zwp8ItjZBgy2+AmYqbhrpr/hCswgEa0OJo5p+/ckQ1RT1PZHjd+pKPr+gTq6wT
         8MUHbUpko8QZCE9uUk7rrFJs+oOc8WKUq5ICuRFqvJ2v45GcTvGGiOn0jaUFpGQbYC5f
         NYrnEQ7RbBAqdWPYdNrfLE9pvATdkI1AC9y8/n+eWNpcO8wBiHDbKXmGFhLaveVL8A7l
         TN36WLKte3HupsrSgWOYxfxh85yi0P7uyZbfC7wSEwgh/k3Dlj8B7dbrq1aTVADfpaH7
         f5RA==
X-Forwarded-Encrypted: i=1; AL+hErFeCo8TpuiOl+fXGwEZHCUS2sUpRZLle16d1fChMqfsULlQ76mG3uRKCjjZOr5kXmyNaGagMNkaL+nDxBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiH+lZcuQX2nUd0V4euc4lutjK1mq/FSmLEDYTQE5Bww+vne7D
	ZaLmKBmtmYzT/fWgezxDt3RFwF9sSRtmhBEodRRIRNyoEFBuxwA+Dj/4/RDPAf6O4M+6aSVoy1h
	JUdcsFvOsFjfNIMugUQdNe5UMyrf7kQk=
X-Gm-Gg: AZFdTZdkpnkjO6YvnP0xYnAr2kY+ClSw81m5NK+Y1buwnxZ1xtj57/osOnhOekSnGOM
	z3tTIUeI+KMb17Uq/Y1TZ2rXTr6ynChv5mrRuapnGeDwHEme2zZo8uYh/f5Ky7cNHLYLBiFtXSz
	GEg7rkWf1UF2InFC0UelU8tbCWOZCsTlArLcl0N4FQK62MebYFMXuVgVzqqKrg/I7uP4k38jeSN
	JUIG25fnOrDQYDp9pGvCYwuINBeqGe+aZb2/4Zhn6IK8pIjuuxjNjNgXkKLPZCbJYnhuOaq4dnM
	QyFKZzrSJ3SmrQzgRseIZR+WN1yGWFcD6ny9FxIv7wf2GQVVTvWIWv1XnI37oweRXzQoPhKHAlw
	A4Gxu7RM5tUwKoeQm3fnPPusYs1dbhzwMdRHfZZtoBTwwtohAhjRffywqyu1w6MjgTT1uRGHX8y
	flxN7MJzLcFC1XMy4XmyYItX7BT1F7Gimy4EKrzW34TQV/4Rhe+wC78KRjl7iixc+fl1+6y633M
	EUfap36UjGZuMEng3RAAHb/jJLz/vlDE0ryb8nrzT+aFlGYcdqT/AfmvdUs4w2B5wVy/DjCayyx
	IZAhvN3jpAdqnfPwWky7DGt+5MlDi3FlfAsJ/NrBfGyxYpLyaADN
X-Received: by 2002:a05:6402:5512:b0:6ba:c8f5:180d with SMTP id
 4fb4d7f45d1cf-6c3c649a372mr1262191a12.19.1797138853368; Sat, 12 Dec 2026
 21:14:13 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212041819.2913099-1-yuanfuxie@stu.pku.edu.cn> <179713561197.3136.7415583933669808796@kernel.org>
In-Reply-To: <179713561197.3136.7415583933669808796@kernel.org>
From: Rosen Penev <rosenp@gmail.com>
Date: Sat, 12 Dec 2026 21:14:02 -0800
X-Gm-Features: Aa3M54p_6uJL4fwsGPCJPUHAgEHbkQxa9dGza6NU10Q3NYpdeKIVPaYcmlLoRSo
Message-ID: <CAKxU2N8+mrDJ=mXxdknDrRXyBmDOvmrUrGUKWtjL9xH-=6NAQw@mail.gmail.com>
Subject: Re: [PATCH net] net: ucc_geth: init priv fields before register_netdev
To: netdev-bot+sashiko@kernel.org
Cc: yuanfuxie@stu.pku.edu.cn, netdev@vger.kernel.org, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	stable@vger.kernel.org, kees@kernel.org, maxime.chevallier@bootlin.com, 
	horms@kernel.org, linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 8:20=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 (2) =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The patch moves the private-field assignments ahead of
>   devm_register_netdev(), but ucc_geth_probe() still initializes netdev=
=E2=80=A6
>
> Pre-existing issues:
> - [High] ucc_geth registers its netdev with devm_register_netdev(), so
>   unregister_netdev() runs only from devres_release_all(), after probe=E2=
=80=A6
> - [High] uec_get_regs() in
>   drivers/net/ethernet/freescale/ucc_geth_ethtool.c reads ugeth->ug_regs=
=E2=80=A6
>
> --
>
> net: ucc_geth: init priv fields before register_netdev
>
> This patch moves the ugeth->ug_info, ugeth->dev, ugeth->ndev and
> ugeth->node assignments in ucc_geth_probe() to before
> devm_register_netdev(). The goal is to stop ethtool callbacks such as
> uec_get_ringparam() from seeing a NULL ug_info once the netdev is
> visible.
>
> > diff --git a/drivers/net/ethernet/freescale/ucc_geth.c b/drivers/net/et=
hernet/freescale/ucc_geth.c
> > index 7af4b5e3f38ea..0e4427b30c95f 100644
> > --- a/drivers/net/ethernet/freescale/ucc_geth.c
> > +++ b/drivers/net/ethernet/freescale/ucc_geth.c
> > @@ -3580,6 +3580,11 @@ static int ucc_geth_probe(struct platform_device=
* ofdev)
> >
> >       ugeth->phylink =3D phylink;
> >
> > +     ugeth->ug_info =3D ug_info;
> > +     ugeth->dev =3D device;
> > +     ugeth->ndev =3D dev;
> > +     ugeth->node =3D np;
> > +
> >       err =3D devm_register_netdev(&ofdev->dev, dev);
>
> [Severity: Medium]
> With the assignments moved, ucc_geth_probe() still initializes netdev sta=
te
> after the device is published. of_get_ethdev_address() runs after
> devm_register_netdev() has returned:
>
> ucc_geth_probe()
>     devm_register_netdev(&ofdev->dev, dev);
>     ...
>     of_get_ethdev_address(np, dev);
>         eth_hw_addr_set()
>             dev_addr_mod()
>                 rb_erase(&ha->node, &dev->dev_addrs.tree);
>                 memcpy(&ha->addr[offset], addr, len);
>                 memcpy(&dev->dev_addr_shadow[offset], addr, len);
>                 __hw_addr_insert(&dev->dev_addrs, ha, dev->addr_len);
>
> This runs without RTNL or dev_addr_sem held.
>
> A concurrent SIOCSIFHWADDR or RTM_SETLINK IFLA_ADDRESS takes both locks a=
nd
> goes through ucc_geth_set_mac_addr()->eth_hw_addr_set()->dev_addr_mod() o=
n
> the same dev_addrs tree.
>
> Can these two updates interleave and trigger the WARN in dev_addr_check()
> or __hw_addr_insert(), or corrupt dev->dev_addrs.tree?
>
> The commit message also says:
>
>   The ndo_open path cannot reach the uninitialized fields before the MAC
>   is written, because eth_validate_addr() rejects the all-zero address
>
> Does this still hold once userspace has set a valid MAC in this window?
> With this patch ucc_geth_open() can succeed there, because ugeth->dev is
> now set and this call no longer faults:
>
>     err =3D phylink_of_phy_connect(ugeth->phylink, ugeth->dev->of_node, 0=
);
>
> ucc_geth_init_mac() would then program MACSTNADDR1/2 from the user's
> address. After that, probe overwrites dev->dev_addr with the DT/nvmem MAC=
,
> without going through ndo_set_mac_address and without NETDEV_CHANGEADDR.
>
> Wouldn't the hardware then keep filtering on the old address while the
> kernel reports the new one?
>
> The RTM_NEWLINK and uevent sent at registration also advertise
> 00:00:00:00:00:00, and nothing is sent after the MAC is written.
>
> Could of_get_ethdev_address() and its -EPROBE_DEFER check move before
> devm_register_netdev() as well, so that registration is the last step of
> probe that can fail? That would also remove the phylink_destroy() unwind
> that currently runs after registration.
>
> >       if (err) {
> >               if (netif_msg_probe(ugeth))
> > @@ -3592,11 +3597,6 @@ static int ucc_geth_probe(struct platform_device=
* ofdev)
> >       if (err =3D=3D -EPROBE_DEFER)
> >               goto err_destroy_phylink;
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch, but it
> sits right next to the reordered lines. The netdev is registered with
> devm_register_netdev(), so unregister_netdev() only runs from devres. Tha=
t
> happens after probe fails or after ucc_geth_remove() returns.
>
> If of_get_ethdev_address() returns -EPROBE_DEFER (for example passed on
> from the nvmem MAC provider), this goto runs:
>
> err_destroy_phylink:
>         phylink_destroy(phylink);
> err_put_tbi:
>         of_node_put(ug_info->tbi_node);
>
> while the netdev is still registered. ugeth->phylink is left pointing at
> the memory that phylink_destroy() freed with kfree(pl) until devres
> unregisters the device.
>
> In that window, can unprivileged ethtool getters pass the freed phylink t=
o
> phylink_ethtool_*()? Examples are ETHTOOL_GLINKSETTINGS
> (uec_get_ksettings()), ETHTOOL_GPAUSEPARAM (uec_get_pauseparam()) and
> get_wol.
>
> The remove path seems to have the same ordering problem:
>
> static void ucc_geth_remove(struct platform_device* ofdev)
> {
>         ...
>         ucc_geth_memclean(ugeth);
>         phylink_destroy(ugeth->phylink);
>         of_node_put(ugeth->ug_info->tbi_node);
> }
>
> ucc_geth_memclean() frees the TX/RX rings and skbs and the MURAM. It
> ucc_fast_free()s uccf and sets it to NULL, and it iounmaps ug_regs. If th=
e
> interface is up, TX, NAPI and the IRQ handler can keep running against th=
e
> freed rings until devres runs.
>
> Devres then does:
>
> unregister_netdev()
>   dev_close()
>     ucc_geth_close()
>       ucc_geth_stop()
>         phylink_stop(ugeth->phylink)      <- phylink already freed
>         ugeth_disable()
>           uccf->enabled_tx                <- uccf is NULL
>       phylink_disconnect_phy(ugeth->phylink)
>
> Does unbind or rmmod of an interface that is up end in a use-after-free
> followed by a NULL pointer dereference here?
>
> This ordering appears to come from the devm_register_netdev conversion
> (85d05befbbfc) and the phylink conversion (53036aa8d031).
>
> Moving of_get_ethdev_address() and its -EPROBE_DEFER check before
> devm_register_netdev() would address the probe side. Unregistering the
> netdev before teardown in ucc_geth_remove() would address the remove side=
.
I agree with this.  of_get_ethdev_address should move as well.
>
> [ ... ]
>
> [Severity: High]
> This isn't a bug introduced by this patch, but uec_get_regs() in
> drivers/net/ethernet/freescale/ucc_geth_ethtool.c reads through
> ugeth->ug_regs without checking it for NULL:
>
>         u32 __iomem *ug_regs =3D (u32 __iomem *)ugeth->ug_regs;
>         u32 *buff =3D p;
>
>         for (i =3D 0; i < sizeof(struct ucc_geth) / sizeof(u32); i++)
>                 buff[i] =3D in_be32(&ug_regs[i]);
>
> ug_regs is only mapped in ucc_struct_init(). That is reached from
> ucc_geth_init_mac() via ucc_geth_open(), ucc_geth_resume() and
> ucc_geth_timeout_work(), never from probe. ucc_geth_memclean() unmaps it
> and sets it back to NULL on every stop.
>
> Can ethtool -d (ETHTOOL_GREGS) on an interface that is registered but not
> open oops here while RTNL is held? ethtool_get_regs() calls
> ops->get_regs() without checking netif_running(). This covers both the
> time between probe and the first open and any time after an ifdown.
>
> uec_get_ethtool_stats() in the same file already handles a NULL ug_regs:
>
>         if (ugeth->ug_regs)
>                 base =3D (u32 __iomem *)&ugeth->ug_regs->tx64;
>         else
>                 base =3D NULL;
>
> Should uec_get_regs() have a similar check?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261212041819.2913099-1-yuanfuxie%40stu.pku.edu.cn
