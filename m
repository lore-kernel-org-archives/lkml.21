Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797601819;
	b=J+poh8gWPlJDkqnsESjngkG0Ufku8i1lQmrSXdAWgXdBmnt+cnR2BhBcEEHUYdP2DHpm
	 5Vv7HaASNmQYXTrjILLSKO/Alo5gpfLHBJjWRqxeEiPtRyogw496Xgx5jXCuKx4UjOAql
	 foJ2jJqm3VB7zE3QC6B7D4iXXGFU4nRm2UXNfEKSSEsizUJe9+KhtNoMNOUTX24E9+TO3
	 92HAiIUw9nH/x0t+KGTGdonQ8SqqiLOAVc1hHjjoOXidb3NOJ3RbihPVudCZGYzpNV2We
	 CRD8ujNav/9NTy8A6DuNh39Z/xl3yAhtuTUhWvLKl0ZVeOEgZxqjI7GcSor59rNmy3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=miQSEoKhCKwZbsPhHwmbpRikrYz+9ozk+K/KLG3IAoU=;
	b=Ueeyzecp5N+MFsMZ91DJ12tHJEckgrjrt+Ne3vSL+fooB9LCJj9VXOZtgA2bMImmlbcz
	 k/VDPbIORVFYxxnbMl8DlDHgjg9AQlSNcEvIezLje1kk4maFytKNCdgwNCYWiRFy1C0oK
	 62wU+MjmR9iEv3W0nzfcDdPpSXaJhJ/UDk7XePqoif/uyDDxbUBKEH0orfgSY/a6QjWJP
	 QkRKszpAZWZf35/dxwPWgeztr20DVawqVtu6r1X9nKseb8b++moWHay4haHg1WRYVUcyv
	 DUexBWiddp4m+RcxiuKxu+aRwR5qeu6qN+iyiojNGVckUFZNTSihJz2Vz7Vi8Vic+hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnbGYrjU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CCD606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7CCD606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnbGYrjU
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-94c649bfee7so130287085a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:50:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601818; cv=none;
        d=google.com; s=arc-20260327;
        b=iY4FK2xWu4+QAaL2aQc43ygcgMHQNnyfhYYlWOgvJt16OgJC+Xm59vqt9HAJWqi+rn
         KE3KlOcGAufeTpmySx74RYsY21iy2XNO7nnkP4tbPE2ZiErpBux5buGPkiWto93Os5l7
         jRy6ezrN/CPyiNKchhB0tLjOEFE6mwwfgAraUG8v0yzszc6BcTwq4I6oEvYVVSekVGgQ
         BYlMRiNXneFTSsRBT0o6qjne4eJ4xbKhdRfYjLLV/0FzIq+rtXrY2NGSRk7umRHUdejw
         bSzkkTGpzpId2JpWkbZTAnU+3QAHriceoDIj8m87iey4AL8yLp5CKmo44xGNOu3wA9cc
         r1dA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=miQSEoKhCKwZbsPhHwmbpRikrYz+9ozk+K/KLG3IAoU=;
        fh=/ryLFx1WEpggUMgjXMsyhGTgEeuhlGvCsaBtsbAMaRM=;
        b=R9VsIxxrJuy27CLCgVrqQk9vKIwhJs4TWASERavN3aRVXm+IXHImjG1j4A76zKnkTR
         uQsAc4bGIs0VexY6OtC17xca3ZdUkbEVdkxord2dsPT0eed5yKjNHLNcBt6gt0kVy8l0
         +ONKTNRw4JsL5+BUKtAUdIj51gd3uVYgZWcpUbasGI2FIdthYrcBBaQFkT0d+/gH9A4E
         B24y6KLI+zuS2UgPbOn3J404ovo4G3OxTv2c9GeoXK8YwhXCRcTjdHgh9kvdz4F2yxl8
         nRfunbOxsSGqTQBK6SGkYisisAQRYdw+pDdT1hTYscjl/YRR7gNT9obFEbR40j2QM2p9
         eRlA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601818; x=1798206618; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=miQSEoKhCKwZbsPhHwmbpRikrYz+9ozk+K/KLG3IAoU=;
        b=JnbGYrjUuocLTvExRRdJe8O0Pc8yn4nBFFgrMrknzaRh/ZzknOkTsvUVDXAhyDMBt4
         DNg5K4eVPgn5ENqPxBLcU/YwYtHIprRbV0ghrFOeX1wRnRl3SyO0zpE4CllekKmbDyQQ
         lNEBwoqM7zu2AkQBRBE8DCoZjfbpLlO76FejTkZHKBg3PUzpL7JoszcPwEt5YVA/+2EI
         4/ZcU3yPZAg+lj0jfB4FOAnJgUw3WGmr4Da0oCUDxswxvwF21VF8ysZjtytzCw3Inu+Z
         HGQ1GXpYAEBE5gOQfB1O+7Ce2/WuGBgdBqJPhTjWg9Jo8+0uK7I6FZVtzRAaUre4y/0d
         00Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601818; x=1798206618;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=miQSEoKhCKwZbsPhHwmbpRikrYz+9ozk+K/KLG3IAoU=;
        b=krRIKgXhaUVLohr8/bQEg+eyKYh6L4F1egK6Bt9YeaWJjuthZUzLFn4w9lwT2lClt3
         B9FIKCQnXvQFQg7WpSCKcFjMiSMyCaBjHXYsCAf7qoXtjh2taek1uTC9Ca4jRN+Y83GM
         SffG+l52kmeMk6MMNdl8oZwSTMGuQObIcK8a9yUi1AOwNqxuKysAti0RsFuVRzQ0N/Dc
         /9ybtkM3EE3VWHz87C2fuaZAbANC6pxdxvS/k77NtxW+fLuAygsNBPnkxsvL7Q5iEI7k
         aStNn67aLA0PDvl6PWSkrEAveCO33xROpzwNfatMokKPK3nMpEThfM8jqDXQ1IOZVdVk
         ICGA==
X-Forwarded-Encrypted: i=1; AL+hErHAg3wgh3hskHCa33ta6UlLECK0og6qeGR7y52kvVlKk/gsZCpTTWvutlofteGzC1lVfGY6sgrNOMLJQws=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqW4zxZFpC3BwkiMerOr+Pc3ieO03JZU//J12d6DwRccVEZ8j4
	b1BTNq+3qn7cekfUZJodeHzMmxFpGlgXKH7q5LprSjvy2DQTKWqpx9ai1e8/ISSgAhlOrl4BcNS
	Ki6UF6xTIpXJCWVLM+OERWN/Bv+QNKBo=
X-Gm-Gg: AZFdTZd5x5vaskUbOIF9Jqi6pTnfLSTFNdm5QvH6a16lIsaiSZbPSCfJzqJcDGt8tFJ
	Es85lT3A9uJixnz0RyuA/BIaXkAQ5EejP5FnREROJ2KgLuJ2kW+NOPngjx1fDj0wv2kXoBI00rL
	dG3ubz7W4wVGThOFb2sD9KqlIQzV9Oo6Pvsu8YfMxbliYDsHTfXZyIAmYTe7tdjdae6ELeCHqD0
	uXFfjw5558cag/PxCk7cknmhJ/IEGwRUCDWouQq4rCqo4wW2NbPBptcE2oPaCiTXmLnvy+pN54c
	Mx/QHFQ57SEIukNmdo4cNGp0ltZYXycpS7+2w4uY5hHh4KSHmkizAmM4GzL34eyJSulZcPYxclR
	2H1gMG4lFDrmaq/mDw0SE+VkLlTyF2qpK5CRsSGY4sWUXW7bWEwzm1MsjNHgKGytOBrGbdwUO/J
	/f7MrX/ta3UMKk75pnU9bUYRLoz/02stoBwMyz1Ww2hTnR+QByzqNwgwxWVMHMNvMK2ZyKZLzy8
	rs=
X-Received: by 2002:a05:620a:4397:b0:94a:c232:5bf3 with SMTP id
 af79cd13be357-94f11efd34bmr933846885a.48.1797601817709; Fri, 18 Dec 2026
 05:50:17 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206174843.34371-1-tomasz.figa@gmail.com> <179683144895.3148.8337214551887910303@kernel.org>
 <CA+Ln22GxG6gxNxsegcyLwFXXFyzWTaJFqoVDcmnPvuKB3h+JDw@mail.gmail.com>
 <da3b02cc-ef08-4c7e-a4e6-75bbf002a8b0@redhat.com> <CA+Ln22ExRobLnTF9o+WySWzwUwfWmSTPSP+umDYPw=mmVvdwzg@mail.gmail.com>
 <f5e474bc-e0c9-433e-b19a-9a61e97ce924@redhat.com>
In-Reply-To: <f5e474bc-e0c9-433e-b19a-9a61e97ce924@redhat.com>
From: Tomasz Figa <tomasz.figa@gmail.com>
Date: Fri, 18 Dec 2026 22:50:02 +0900
X-Gm-Features: Aa3M54r_gf0JpHyKvUetTvOXf9ODp867jR9i2maSx2iA5uKhdqRCy51fYy7Qurw
Message-ID: <CA+Ln22FVkAnbTVTTxLOAY+DXNc6TqbftRR5FdMzpmum2E7cMtA@mail.gmail.com>
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
To: Paolo Abeni <pabeni@redhat.com>
Cc: ansuelsmth@gmail.com, netdev-bot+sashiko@kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, andrew@lunn.ch, 
	olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=E5=B9=B412=E6=9C=8815=E6=97=A5(=E7=81=AB) 16:26 Paolo Abeni <pabeni@re=
dhat.com>:
>
> On 12/14/26 17:42, Tomasz Figa wrote:
> > 2026=E5=B9=B412=E6=9C=8814=E6=97=A5(=E6=9C=88) 21:04 Paolo Abeni <paben=
i@redhat.com>:
> >> On 12/13/26 07:15, Tomasz Figa wrote:
> >>> 2026=E5=B9=B412=E6=9C=8810=E6=97=A5(=E6=9C=A8) 0:50 <netdev-bot+sashi=
ko@kernel.org>:
> >>>>
> >>>> Thank you for your contribution! Sashiko AI review found 2 potential
> >>>> issue(s) to consider.
> >>>>
> >>>> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
> >>>>
> >>>> If you believe none of the issues are legitimate, please reply to ea=
ch
> >>>> issue of Medium severity or higher and explain why the AI is wrong.
> >>>> If any of them are legitimate and you plan to respin, please let pat=
chwork
> >>>> know by including "pw-bot: cr" as a separate line at the end of your=
 reply
> >>>> (one such reply per series is enough).
> >>>>
> >>>> - [Medium] The new macro BIT(2 + (_i) * 2) has no port range limit.
> >>>> - [Low] The patch fixes a long-standing, user-visible bug, but the c=
ommit
> >>>>     message has no Fixes: tag and no stable Cc.
> >>>>
> >>>> --
> >>>>
> >>>> net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
> >>>>
> >>>> This patch turns QCA8K_REG_EEE_CTRL_LPI_EN() from a bit index into a
> >>>> BIT() mask, because qca8k_set_mac_eee() uses the result directly as =
a
> >>>> mask. It also moves the fixed offset of 2 out of the argument expres=
sion
> >>>> to address a checkpatch warning.
> >>>>
> >>>>> diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8=
k.h
> >>>>> index 9563388930325..c33871f63cb28 100644
> >>>>> --- a/drivers/net/dsa/qca/qca8k.h
> >>>>> +++ b/drivers/net/dsa/qca/qca8k.h
> >>>>> @@ -174,7 +174,7 @@
> >>>>>
> >>>>>    /* EEE control registers */
> >>>>>    #define QCA8K_REG_EEE_CTRL                           0x100
> >>>>> -#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       ((_i =
+ 1) * 2)
> >>>>> +#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       BIT(2=
 + (_i) * 2)
> >>>>
> >>>> [Severity: Low]
> >>>> Should this patch have a Fixes: tag and go to net?
> >>>>
> >>>> The old definition has not changed since the driver was first added:
> >>>>
> >>>> Fixes: 6b93fb46480a ("net-next: dsa: add new driver for qca8xxx fami=
ly")
> >>>>
> >>>> qca8k_set_mac_eee() uses the macro value directly as a mask:
> >>>>
> >>>>           u32 lpi_en =3D QCA8K_REG_EEE_CTRL_LPI_EN(port);
> >>>>           ...
> >>>>           if (eee->eee_enabled)
> >>>>                   reg |=3D lpi_en;
> >>>>           else
> >>>>                   reg &=3D ~lpi_en;
> >>>>
> >>>> With the old macro, port 1 gives 0x4, port 2 gives 0x6, and so on. N=
one
> >>>> of these masks reach the per-port bits BIT(4)..BIT(12). So ethtool
> >>>> --set-eee has never set the real per-port LPI bits on any kernel tha=
t has
> >>>> this driver.
> >>>>
> >>>> Without a Fixes: tag, stable trees may not pick up the fix.
> >>>
> >>> Fair enough, happy to resend with a Fixes: tag if needed.
> >>
> >> Since this was broken from day-1, the patch basically enables a featur=
e and
> >> is IMHO net-next material. Tag not needed.
> >
> > That works for me too.
> >
> >>
> >>>>
> >>>> [Severity: Medium]
> >>>> What happens with this macro for port 0 and port 6?
> >>>>
> >>>> The macro has no range limit. Port 0 maps to BIT(2) of QCA8K_REG_EEE=
_CTRL
> >>>> and port 6 maps to BIT(14). Ports 0 and 6 are MAC-only CPU/SerDes po=
rts
> >>>> with no internal PHY.
> >>>>
> >>>> The vendor layout appears to define per-PHY-port LPI bits only for p=
orts
> >>>> 1-5 (bits 4, 6, 8, 10 and 12). Nothing in the tree documents BIT(2) =
or
> >>>> BIT(14) as LPI enables.
> >>>>
> >>>> These ports can reach this path. qca8k_switch_ops sets:
> >>>>
> >>>>           .support_eee            =3D dsa_supports_eee,
> >>>>           .set_mac_eee            =3D qca8k_set_mac_eee,
> >>>>
> >>>> dsa_supports_eee() returns true for every port. qca8k_phylink_mac_op=
s
> >>>> does not implement mac_enable_tx_lpi, so the only thing
> >>>> dsa_user_set_eee() checks before calling set_mac_eee is whether the =
port
> >>>> has a phydev:
> >>>>
> >>>> net/dsa/user.c:dsa_user_set_eee() {
> >>>>           ...
> >>>>           if (!phylink_mac_implements_lpi(ds->phylink_mac_ops)) {
> >>>>                   /* Port's PHY and MAC both need to be EEE capable =
*/
> >>>>                   if (!dev->phydev)
> >>>>                           return -ENODEV;
> >>>>                   ...
> >>>>                   ret =3D ds->ops->set_mac_eee(ds, dp->index, e);
> >>>>           ...
> >>>> }
> >>>>
> >>>> Take a user port on port 6 (or port 0) that has an external SGMII/RG=
MII
> >>>
> >>> Given that those are CPU ports, is that even possible?
> >>>
> >>> In any case, I think that should be a separate patch adding a bound
> >>> check to qca8k_set_mac_eee(), if really necessary.
> >> I agree that should be a separate patch.
> >
> > If I'm reading the code correctly, port 0 is always a CPU port, but
> > port 6 could indeed be paired with an external PHY. Do you want me to
> > send a follow-up patch to address that? I wouldn't be able to test it
> > because both are CPU ports on my device.
> >
> > Given that the QCA8K_REG_EEE_CTRL register seems to actually configure
> > the internal PHY behavior, I suppose the right implementation would be
> > to:
> >   - implement .support_eee() to return dsa_port_is_user()
> >   - change .set_mac_eee() to bail out without an error for ports 0 and =
>=3D 6.
> >
> > Although it would be good if someone more familiar with this switch
> > than I could comment.
> Christian, WDYT?

It looks like Christian replied just a moment before your ping. Let me
quote the reply for your convenience:

2026=E5=B9=B412=E6=9C=8815=E6=97=A5(=E7=81=AB) 3:24 Christian Marangi (Ansu=
el) <ansuelsmth@gmail.com>:
> It's more of a testing thing... The thing is described as supported on 83=
37
> documentation but I have never seen any device doing that.
>
> On my ipq806x devices, port6 was always a CPU port. On ipq40xx it's
> absent and on ipq807x and new it seems used back as CPU port.
>
> I'm not even sure the port gets correctly configured as PHY mode

So it looks like maybe it's not worth bothering and we can defer this
until someone actually needs to use port 6 with a PHY?

Best,
Tomasz
