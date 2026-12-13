Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797142522;
	b=uZS2A48g/Z3dtthGsV5Q9DjHHl4fobRADVHV0LtJOpmCcHqnq9ze9gvhZZaGsuK81Hrm
	 A0x5cuLU1ryv7Yx3Ly2Fs+9Qnd47Oiq9YRpCBiD34jZiW0HStBeeU6qbn36+dnklnoN1r
	 RXaCO8riB/cQ1FNjfsVcXKZIdQVjceAsK2T6td8eRmfv9iTn/Yltt0P5o1nioEYIJv6AV
	 tMjw5ZQjs6ULuSmHB9yCtkVWeLGBj2GKSQiZX3ysAUOpXOBarzT13kyq5DK7WCnkqaEKK
	 9E5ZQ1mzyhBkze+Jn5+4kJTolWSGinH3R/oVhradHqLeChYSVvdrkY8JwQJgBxGHadA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797142522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1AuuYRbzXgajSWM+3zDGu5BIlBk3Wljqq5mjmzBQSi8=;
	b=T9xXkoqsnKj73rPujjVVyuEBu01k8hL+QNtNwqobJ0MWhW+GXrRGZvRl3TPWnDMYRcjI
	 9j3nR/mjIuqg0lyp/jG5eCAjWUl2dYVb/o1gfwao1ORfZBjTn5HsFespVWN+9fZGECK2f
	 uhg1tulFZyPbmqhxjEiuhyHjnzLqV1qSG4JdQGz8mNPrbs3Rwe8xsHJEEb8PsZ3A0Uu6g
	 +9YBNGN3VzCGhVOM9Ggxl1dkWNzD1W4E64mWaKB/JC0vjynTxC09nMPmA6xezxrpMSV12
	 fiBN9kS5fzRxcabOSbsnn/qbSVbITPJTu489Jc7EmsyfiYQo8mDNpXwOZNHbpVHohJg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqvrdRob;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214D5606A338
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:15:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214D5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QqvrdRob
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b532103594so4296141fa.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797142520; cv=none;
        d=google.com; s=arc-20260327;
        b=DFyS8ZPpu8xgJPfuUPBlkCZrQxHEFFU08e1HX1ElVBfTHYUujLZjAGJ0F07XT2MYm7
         MivlcEXBRzTqQce1EJ9aVgK6qjgmeDzoGg5DGUn7ZJrvQ2s1EF+ZeacMt+ty9kAMT/KV
         IK2ROfQzKfamB+PyNanb4L6K2vl8hqXj1aXJYvDcT9WkubzIIuQEHINySvFFkbhoMviR
         o/PKWumcYMXMkZdTXzEVJ43p8Vm2Wzz7DqSzoSCrllUMa/4V2nK4HFJIbu/H2fWGdYhf
         /Edz8eiIEfphZH/NYGN670hJZUSuBY6XxMhoHFxMRbdKw6ZlXEoAIWqoQtYJsNmwAwBX
         896Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1AuuYRbzXgajSWM+3zDGu5BIlBk3Wljqq5mjmzBQSi8=;
        fh=nC6y8G4u0GJYFJN4+k/6EGpMiNTWSCvaHyEwS6C1BN8=;
        b=GGeNpAqFHM97jpmt5vCGSXW+2D5RBKnLrEx0TeCZXriZf0pDcoJrBlBOuy4+DavP+n
         GB+c7oYZ1oRrfpGLjB/1EQQCF2le+PkMlL/bnqnmZHKCI83p5b7KF46Cdur5eO4lQ/+F
         JrhAXPzmPhtE0yv0mBp/WWiYKHqsqrXvtiwJReIDUpZybMzLhjqqfwbygq0RnCP864IH
         wCL20H4P/vxEO82vZdlVoMT7zkGbdJtuP/ZEhCUksgk1WWa36mjhRM18cVQpP3Vr1dia
         +sUHFGjRg4k5K/aSlYB0B4j89lxpqftF0LK0EPkvwzAjWel2kmyMtoH7kyY7iUyi6DpD
         qQTg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797142520; x=1797747320; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1AuuYRbzXgajSWM+3zDGu5BIlBk3Wljqq5mjmzBQSi8=;
        b=QqvrdRobcHkgDF8k5998cH9ZeXWK5XlhezAKlJmcUM2iDKQ/ptPNhvPydWu8p1jEhb
         uyFNOa00MA6yWdfH6t7+7ZPxNp0o1popIohbGslQaj7v4+sMLxkfsK6DBdKgN6x9moHV
         t5Zqk4g/MSaX8OzX+ssixXOkDLjOxuvRFmk35CUrHF/yjYPqVDyylzs53qwQJ+gO3cpG
         EcF51N9t0P2ZrLDOiGhEYyIMCLM5kHpc3OTv9lPdEP5WtCbcMkNyQT9UApGW1Pp1gbDY
         jjWRksaBBtRlE59/G50NJCZ2qxwmSlmpn89YJlH7ql0zEfg7MuM9f7R4P09cgwnZjAZg
         pZow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797142520; x=1797747320;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1AuuYRbzXgajSWM+3zDGu5BIlBk3Wljqq5mjmzBQSi8=;
        b=X5fUQ7+6gtS6EsoAYNa5voUKI6/SSs3QsQA0chHNigcKmqJvcAiS7p5NjzTHyxcbaK
         QWlFnJTfbZDUTzHh+lVOYw464Ol9yAoTF+xM0b4xvot9WzwB7FriXe74KYCO79F7PVPn
         ZOTCZxMQuJLZu5SXKGlcmJIYSQShuOyNwIMASLHuV+d7pyXCxT7DE2nyWTJ8Km+1fEP1
         RkkGeHvLQoHOHHIm663igQI31bSX5deCzFrnEWmPH4KFTZ+uuk1x1EVZ7wJfM85uOWJY
         qFCyFOu1Pw6J3zmt4XG11td40MzUPG1ztMkjxhN108gGcmhQYQ4DcBEetNOPhoX0NZHx
         Eaxg==
X-Forwarded-Encrypted: i=1; AL+hErEGy/raoINxat8t1uydYNAggtzeDCdZ9e3Hp/p0SVlv3tmrd43rRWPd62o8Gz8KU5B6l0DfL17Rmz73UJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMcnGgSmzjpt/rJCyvwHVeAu0n8HbYPibDkVhalBVeqCEjMC7u
	YCg/N2c2kfd6JCAqBJWPISwBDqlQznl9ibnKhLPBOQWeegtMFvZ8R/vbjc82shs3SJPc3Ul1HlN
	5mKMbvCDhM+CNt8laQ4Hh0R9nSdlmpoE=
X-Gm-Gg: AZFdTZeWS/dIH8uKYPzmID2w8UVLS8NVf7/4O1H9Le5uYlPDxm38hjUl4F7kUSg0/vz
	GVounhhegNRYusLMaKEJYOOojjB9cnDVCrXjbyAqNsyQGD133WqFLHi0hQwHQn7kvXGDyR1utzZ
	WVmJF5xjrBpyJMPFie5noexXCSkLZmNrYcnuvJRlhGsl0+up58wfGQwrbzW+qxmZx1FAbEbOptP
	g7Nqhg7PzpyWfW4TOORaRekfYncAEQJLhn7EoNyqdzgFxvQVwUVoaA3dLcC+NycQlq+o2IFfpMe
	ooh54Mts3HuSnHDVZB7l+p8Ew3URBf0+lR22RKNQvKLUZ7ovA6bF3yLbbHNitmcPGSB1Waw1gkM
	CzeSPBH/gmODeKZPs4ujmRy/xpu0YL9oiGLwC9a/15r5wXQO3GtTHWMb7sZO4ggJT1ySe6Qo1lh
	1a8InTZ9SR4ZZATtyiH/8gSc2/Qtm4y2g2kKalZ5H+pU1z+OGoqYKE
X-Received: by 2002:a05:6512:1103:b0:5c5:14ec:cd89 with SMTP id
 2adb3069b0e04-5c51897cb0bmr665602e87.48.1797142520074; Sat, 12 Dec 2026
 22:15:20 -0800 (PST)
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
In-Reply-To: <179683144895.3148.8337214551887910303@kernel.org>
From: Tomasz Figa <tomasz.figa@gmail.com>
Date: Sun, 13 Dec 2026 15:15:05 +0900
X-Gm-Features: Aa3M54pLkTuNvBerz0B9bNsSVpz0sPyGvpKrOQe-HGm9pBLSCopBzvP0zrtGrYQ
Message-ID: <CA+Ln22GxG6gxNxsegcyLwFXXFyzWTaJFqoVDcmnPvuKB3h+JDw@mail.gmail.com>
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, ansuelsmth@gmail.com, 
	andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=E5=B9=B412=E6=9C=8810=E6=97=A5(=E6=9C=A8) 0:50 <netdev-bot+sashiko@ker=
nel.org>:
>
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The new macro BIT(2 + (_i) * 2) has no port range limit.
> - [Low] The patch fixes a long-standing, user-visible bug, but the commit
>   message has no Fixes: tag and no stable Cc.
>
> --
>
> net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
>
> This patch turns QCA8K_REG_EEE_CTRL_LPI_EN() from a bit index into a
> BIT() mask, because qca8k_set_mac_eee() uses the result directly as a
> mask. It also moves the fixed offset of 2 out of the argument expression
> to address a checkpatch warning.
>
> > diff --git a/drivers/net/dsa/qca/qca8k.h b/drivers/net/dsa/qca/qca8k.h
> > index 9563388930325..c33871f63cb28 100644
> > --- a/drivers/net/dsa/qca/qca8k.h
> > +++ b/drivers/net/dsa/qca/qca8k.h
> > @@ -174,7 +174,7 @@
> >
> >  /* EEE control registers */
> >  #define QCA8K_REG_EEE_CTRL                           0x100
> > -#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       ((_i + 1)=
 * 2)
> > +#define  QCA8K_REG_EEE_CTRL_LPI_EN(_i)                       BIT(2 + (=
_i) * 2)
>
> [Severity: Low]
> Should this patch have a Fixes: tag and go to net?
>
> The old definition has not changed since the driver was first added:
>
> Fixes: 6b93fb46480a ("net-next: dsa: add new driver for qca8xxx family")
>
> qca8k_set_mac_eee() uses the macro value directly as a mask:
>
>         u32 lpi_en =3D QCA8K_REG_EEE_CTRL_LPI_EN(port);
>         ...
>         if (eee->eee_enabled)
>                 reg |=3D lpi_en;
>         else
>                 reg &=3D ~lpi_en;
>
> With the old macro, port 1 gives 0x4, port 2 gives 0x6, and so on. None
> of these masks reach the per-port bits BIT(4)..BIT(12). So ethtool
> --set-eee has never set the real per-port LPI bits on any kernel that has
> this driver.
>
> Without a Fixes: tag, stable trees may not pick up the fix.

Fair enough, happy to resend with a Fixes: tag if needed.

>
> [Severity: Medium]
> What happens with this macro for port 0 and port 6?
>
> The macro has no range limit. Port 0 maps to BIT(2) of QCA8K_REG_EEE_CTRL
> and port 6 maps to BIT(14). Ports 0 and 6 are MAC-only CPU/SerDes ports
> with no internal PHY.
>
> The vendor layout appears to define per-PHY-port LPI bits only for ports
> 1-5 (bits 4, 6, 8, 10 and 12). Nothing in the tree documents BIT(2) or
> BIT(14) as LPI enables.
>
> These ports can reach this path. qca8k_switch_ops sets:
>
>         .support_eee            =3D dsa_supports_eee,
>         .set_mac_eee            =3D qca8k_set_mac_eee,
>
> dsa_supports_eee() returns true for every port. qca8k_phylink_mac_ops
> does not implement mac_enable_tx_lpi, so the only thing
> dsa_user_set_eee() checks before calling set_mac_eee is whether the port
> has a phydev:
>
> net/dsa/user.c:dsa_user_set_eee() {
>         ...
>         if (!phylink_mac_implements_lpi(ds->phylink_mac_ops)) {
>                 /* Port's PHY and MAC both need to be EEE capable */
>                 if (!dev->phydev)
>                         return -ENODEV;
>                 ...
>                 ret =3D ds->ops->set_mac_eee(ds, dp->index, e);
>         ...
> }
>
> Take a user port on port 6 (or port 0) that has an external SGMII/RGMII

Given that those are CPU ports, is that even possible?

In any case, I think that should be a separate patch adding a bound
check to qca8k_set_mac_eee(), if really necessary.

Best,
Tomasz

> PHY. It would end up in qca8k_set_mac_eee(ds, 6, e), which toggles
> BIT(14) in the global EEE_CTRL register and returns success. The MAC LPI
> state for that port most likely does not change.
>
> The commit message says:
>
>     so LPI enable bits are set and cleared properly per port.
>
> Should ports outside 1..5 be rejected, for example with a qca8k-specific
> support_eee callback or by returning -EOPNOTSUPP from
> qca8k_set_mac_eee()? Or are BIT(2) and BIT(14) known to be the LPI enable=
s
> for MAC0 and MAC6?
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261206174843.34371-1-tomasz.figa%40gmail.com
