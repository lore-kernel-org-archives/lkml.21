Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437516;
	b=5Q0bGzaLwMjjDGtnt2HXj+PIPOpl4gMmf9/5lzN36WXjKu5ljn0EVZNgelV1Drfh+qoC
	 LR3dRdKxKC2SaTRQmPsQ0UFrWwUlAEi3mNymG8uo9xTyKxA6pfQeC1VFErUhPXTES5JnK
	 AQlu11J+66igGToz4W8DDbpWWLTeGHr9dT9qXkfJ/C0yXmR37kfcF+sSqt0G7wsnGMpFT
	 QBUj4/Jv3A2xo88IBs928HgSnjJiAKZxtmxI2/i6OCK1Q1gC/11eS5g2rU0Dpg0nUxCzY
	 PS2ysUGDf0Z4J07OA7F3SMMae7qXWyxNM+aUG8Gb/3np6kjGsEh1F+cLbZ43/IY+zUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
	b=VOnTKXJ2K8xt+hEsKJ8x5NpgFwh/9CI86L13YwuoRrW/+OaDwlN24rAk6wu2syAIY/Gv
	 VpPhdgOhUeTqG80jyUn74VrhA57aNVSQlNhRruKSI239jVYwlujalfVW7TrDcIgrE1mlB
	 8rHZC5tqJFdKI/06qWLPt+q7J0IC239JY1GYyJeJEOhR44yXtCERWkTk/tiuvkxfpekHV
	 qYYYFX5UYT/Jji3KLIBAqQTWGvKZ4nRtxwTmN79hteQyloTJJuQU05Gn6TONeCFAAV0ul
	 rGVIF4OrdnTwtjA7924WXVgrU4UlbSlFi4tZDOhbajBmVkPpz2JGf+u3VX5aB12R/3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVbVro1T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.53
Received: from mail-vs1-f53.google.com (mail-vs1-f53.google.com [209.85.217.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A31AA606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A31AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVbVro1T
Received: by mail-vs1-f53.google.com with SMTP id ada2fe7eead31-7d2b25786d9so1095438137.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:11:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437514; cv=none;
        d=google.com; s=arc-20260327;
        b=E3JfHMYDFmeqnw2tr9Lj8CuRjIZXyt2484hbxCSpqhHVzfp1x60DL+ZeybbD6SOCWS
         glHhwrxf6WRE5/UX0ZPejbCyPJSVju97rK3rNVexaStn4SiwQxwu4+EfW5Cqx0nCgspR
         3t0cgFg+yGUeEmrA7bO5vUIseApgvB3n9zRmTEPG2A3utccSBoE/X/6Mc2nfKAtHzOMs
         4lte/XOvLqJqGCA8AYkATIvzuofOJGaSveEeLlD1Bam2BiHS9AfbYAbrO3t4g/1jtGl4
         HJXcNOp03irkW345H06wW62+m41guLMX0ICLkPBrVL1FKa+BhPya8w7y+IVZPumBB6Hq
         VAFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
        fh=zRtWGEC5am9eyDQFPkQzPq03aHfaOfa9sfOPz2B59LU=;
        b=p4FZEmaW43Wr2IGc7/OP2DhDSR5Fs/nxZTARxeHHDm5B6TWsu9QeXwy9cAkb7jJce/
         Y9MEOhfIMa0fRI38KJwl22ksVtcnGsZy7Lmhx9y8jSoZaww3mPdDLWFgT1zH52H/QgP0
         u3crwiFDGFd/QUkeJhNq69igA0FjseCNzJOE7drgZxcFxE/OJumJhb54lORglky4MBxp
         58nNVoWK+9nDWxeA5wkyCV97DsGKP95IxRVTM6zD9c90zbFisit8RiBEiRoNCXbdBdWf
         3+sfoleHywjml1P0O2kqJ+5rGf7c+Fp9tEm2Hpv8bLSoz+nBlVfEnK96oCnBgjwXp27D
         9caw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437514; x=1798042314; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
        b=zVbVro1TLhc9MeUXgLZIX22mDGfTrkeVklqmEzkY1LLmg/qVcYqWK4EMXq6QHhLJVU
         +E5LV3yt3dnwiZq78ZWp9R/Q7gd4OlZOyykM2B+Q4Qe7LCx9GpdP1oIr6FPN6sQ3NNsA
         LKZiPMHNBvLfk3Fhox1ad9GNz8IJdbBm3S7f+Qr79M2roAgYzfg3dzoDOhUMFDXAnkpA
         MUI9gExBSlPS1ejYbCxaC9HW8mMtrnhrzmVhp5QBIqaWURlShDyVr30V/l07uslP8wke
         4ef9bG6UeEvja+Dof9gcokf5hRfoDug7sLQIxldZHnYsyLnH7mXeURVsFUAe5y/+3OKN
         0AuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437514; x=1798042314;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NBFheaBp/3zCJQ2rEwftp6XbSNRhPj+WEOEJtHtzzLI=;
        b=NelJpbpOhcYPCR3iMnfnkK9MkHkBo/i6R0hSJKEx+c4mKTF70fBvhk9qRwQfnRsH9d
         geicKACJRpEb2j0JsdW8F7MoiJJuFrJrHnL7LJqsdMaAHJnwm6Nb2n/y0G/FzG8zz4T2
         N4/FoXEIHX5HOahJHZU1BAbQlSTS2R7PxLHyGHQCOWVHbnj0A8F6ahsPzUTfNtSBGCui
         7ZCeqsMnzIarJ0CDsLcUefchcNu43Gu4ifHHXleHhCGncGgtJznzWBSYikC7q4DsAeDc
         IaxUDa7Uys2phQkKJiYch3SDCChaa3SpCiDLIlt2HR6keOV/c6d3r3o0BHOsB94g4nbu
         HTOA==
X-Forwarded-Encrypted: i=1; AL+hErF9nhms2btBUjSOLpVGoDamkRkXP/QdK3MfhRovQP62yOGMyXRSub/LQo6d5G2Yc3W+muyS71ZTwaF7bhE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHakoqjBQ+h8A5mj18V8DYYMWQ/0mQernVp+sIaFD6Q+80RZqyO
	yL6RO0pDoo9nRR+ZbhHmMoY1hn1t9DEWudkwF9MQijm5qlq7RcWRmyu9Bi6hrBuoo7YVBivWR7m
	2lGK9yMsmUBneldM8XXOOCKS1em6ri7s=
X-Gm-Gg: AZFdTZfysEhoM+VAsjqAEd3o5czsRpHfIUaIRrymAoqGDhfCFhhv31JwgBScc2rKc2V
	Yb32/afccEQAl/7fZ4YQ9nZ+4tvp0YR2Tyyx2xSTMOEiD3Kfj5/SBxPVGztK8LL1tPqieu1DNmq
	NdLEoqfaHXh9n73ixjuCTstggq7ApmJql0r/xHGGK9hAYm0yHPr4YTf4QAT0ZydYOHH0cm0vt6K
	R3cYxW5mQJtRZM8NGpYD4ZCa+eDW1fJ9B3hPH8wu2RU8IHpt59DiteYrHBgkLIFL8cmvLw1Dzo6
	5rVjdyQW19rP2CGjosJqQutzXbONmwF1vy8hBC932PsD68pTktcPhIWGSIntUNykoAlqgt51F4b
	YtdEYqSESZShEZ1FrSHuzhQlHfAlflZbJadZBowCRj9tNXE2PvyAnQK9x/uOc2yAv9JzHPUA5+H
	2ZKAMblddhioO8vJP725BJKyaLYb9Qc4R9smjlQRwpikWV+c3l7yLdqvt7XnrErpMv9d5llHLdw
	zZkRfPiIDkwBzRuKF7Wp3SmJAWSZmil6WAZlPmzvjw5zSYsj7mOR2QQ5daC8rOSao7T2Xjb0w==
X-Received: by 2002:a67:e7c4:0:b0:7cc:26a8:e726 with SMTP id
 ada2fe7eead31-7dbd2622c4fmr1208306137.26.1797437514493; Wed, 16 Dec 2026
 08:11:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-submit-acx00-phy-stats-v1-v7-0-d32bb6de5669@gmail.com>
 <20261210-submit-acx00-phy-stats-v1-v7-3-d32bb6de5669@gmail.com> <8454f306-8224-49fe-83a3-e30460462090@lunn.ch>
In-Reply-To: <8454f306-8224-49fe-83a3-e30460462090@lunn.ch>
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 16 Dec 2026 09:11:42 -0700
X-Gm-Features: Aa3M54q3YTOX-okNYLS95h1e9VsbKfq-RRF0dJYcm30Q3gIfrfCTDGGyCvcPclg
Message-ID: <CADvTj4qJHTZ2ZLdYda4wDqENgt46TUw7PEjARsRjPovvpQGFcQ@mail.gmail.com>
Subject: Re: [PATCH net-next v7 3/3] net: phy: acx00: report receive statistics
To: Andrew Lunn <andrew@lunn.ch>
Cc: Heiner Kallweit <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Willem de Bruijn <willemb@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 6:33=E2=80=AFAM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > +static int __acx00_ephy_update_stats(struct phy_device *phydev)
> > +{
> > +     struct acx00_ephy_priv *priv =3D phydev->priv;
> > +     u32 counts[ACX00_NUM_STATS];
> > +     ktime_t start;
> > +     ktime_t now;
> > +     int oldpage;
> > +     int valid;
> > +     int i;
> > +
> > +     lockdep_assert_held(&priv->state_lock);
> > +
> > +     if (!priv->stats_active)
> > +             return 0;
> > +
> > +     start =3D ktime_get_boottime();
> > +     oldpage =3D phy_select_page(phydev, ACX00_PAGE_9);
> > +     if (oldpage < 0)
> > +             return phy_restore_page(phydev, oldpage, oldpage);
>
> I guess this is LLM induced. You should consider that
> phy_select_page() either works, or it does not. In general in Linux,
> if a function fails, it should clean up before returning. So either
> the new page is selected, or the old page is selected and there is an
> error. Just return the error.
>
> The LLM currently does not understand fatal errors, there is no
> recovery, the hardware is dead, which if phy_select_page() fails is
> what has happened.
>
> In general, don't make the code more complex trying to read with
> phy/mdio read/write errors. If it happens, the hardware is dead, there
> is nothing you can do other than return the error.

The phy_restore_page() call here is needed to release the MDIO bus
lock. From the kernel-doc for phy_select_page() in
drivers/net/phy/phy-core.c:

 * phy_restore_page() must always be called after this, irrespective
 * of success or failure of this call.

phy_select_page() leaves the MDIO bus lock held even if reading the
current page or selecting the new page fails.

When oldpage is negative, phy_restore_page() skips the page write,
releases the MDIO bus lock and returns the original error without
performing any additional MDIO transactions.

Returning oldpage directly here would leave the MDIO bus locked.

>
> >  {
> >       lockdep_assert_held(&priv->state_lock);
> >
> > +     /* Even a failed power-off can have reset the hardware counter. *=
/
> > +     priv->stats_active =3D false;
> > +     priv->stats_valid =3D 0;
>
> How can a power off fail, in a non fatal way?

For example, both ac200_ephy_ctl_disable() and
ac300_ephy_ctl_disable() can successfully shut down the PHY and
subsequently fail in regulator_disable().

The existing acx00_ephy_suspend() error path attempts to power the
PHY back on and restore the link configuration before returning the
suspend error.

If that succeeds, the PHY is operational again, but its hardware
counters may have been reset. That's why the previous counter
baselines are invalidated before attempting to power off the PHY.

>
>         Andrew
