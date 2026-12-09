Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796829908;
	b=LPVLwXhGsQ3t1w4hpDDZx0218aBiFRp9IcMWsjNOuR634E2jMeXF5nzQpOmTr7hx8vmm
	 ISCYtGIK9deYDiofMdnP7KZlFwRxu0eLcnaSoJaJTupENp1L/GpRTDQONtxKjHj1pw4KH
	 I5t94q/zJGiuhLpzM22yQVKssp9SeA6idg2cNuTUyWM+stDRj3LSteoB6o6TGPYcWwJ4M
	 3ofQDKlBBlI9CvgGFSxQXYsXXiYplF15q78XOO3y589n+3KCMaZXTDYNKq6TKOm+xdNWC
	 hK8Jmk8GcsBJzA7f4QOd5ndnNjjFJEV+tvNXcud0LI49xS49FLuKCjC6AaG/PBUOl+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eYGAehBfI+kXgmK6OV0Hg/4m1fyQEgfFep67CWkL5bw=;
	b=D2A6w5ocaD4445B98yGo8ptDNadBz5yhsKKZ2JYw3iQWu9yXnnUQFKm9MpV08VNRrzvd
	 juqJSUxCWA4Z4Agc8PwpZ7CVAqscm9WxW3arAPEfpCW0vi2zIidRzSr4njk5lXnnRwvjQ
	 HI8ejc7UVeIezBa46HVnsVx1K/HfT5FerA4mBlrWs4fgjQgRRf/CvAIQLDn5v3ZqqSpN5
	 PR8NiZyCFt/jx/zOX/yR47xID9zepGlKMF9npqZVYo3bEiWi2J5JmiEJ6of63beBZiq5x
	 tRwJE7H5gBIK0stpUu5GVq5FOpVjCVotlCgvsQFulc0y6xOXBRyQCrbIcUKHbvLRaxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxCOlPev;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92068606A6BE
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92068606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HxCOlPev
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b5e346b658so11703907b3.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:25:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796829904; cv=none;
        d=google.com; s=arc-20260327;
        b=kDId+qk8YHn16z6YnUqOR4hkjPHS/Y2JMVl/JLBC4nrmWN8/xm9BTO3OFFM80P4nWD
         dpvJZDQO/0APfwNtHBuUdGWcCuBcJLY0JllTIRz2M5c/v14LI9NBkdMeM9v/1UjAi8sw
         5Si3A1xEaUoNJ+/yUTAR/L8ElvU0yMEyuqwklrhWQQnc4SRfov5redNJXavLZVUnyBfr
         3725bOUaIELQnt1u8yESiPWLruR2LctgWRgri/YPwUFlIz5udxaLPlB//Q2e8phsMcDF
         umn4Mn+QDitSL1XAGe+gOty+cvmkq+65javuBXE3LZZjfQS1cBRW8vBghiCe3E8XINJg
         1dUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eYGAehBfI+kXgmK6OV0Hg/4m1fyQEgfFep67CWkL5bw=;
        fh=r7wxnqYVm7i6xud5J6JcwOM5cZHnvrDnsZS9PcZk73c=;
        b=A4nH/Xfd+HMnWn1V1KwzLCkb6Z2Q72a5YwOUcVymooP5kaacSxp5FqQyl4JtNmm83k
         BvJemZPZZWN4Iu7xOzddCw5dS7BDuTqUztZmxJdVjJZXkXOyxm4b8e46KjX2gZQTnWU1
         ImrvzeOrS4ThU/4nTy19BVLQs+YimVvdGOGMPaAcRv0p3fdER73o1NfjFnmHqQr6XeKb
         vpPfHFH5BjUiy0rJpaCYhg5KF4j9AxnYv5D+Aa+4wTSuST9o+uoN14w/JWfLHFJAULgo
         mWeyzDxXxYxaqAlFJSMn+av4Dmaij884c1TcIY2F58KaHGrMTlZKFtWqemKVi/gpl733
         Ygbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796829904; x=1797434704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eYGAehBfI+kXgmK6OV0Hg/4m1fyQEgfFep67CWkL5bw=;
        b=HxCOlPev1Ll0iYnWE6B8Z1d7sC+Q01OB8p7vTUwW0REdgZRyb0cG/g8dizr89uBy8x
         cHx+cFMKZgJKSmTjCjx6TVzSKI6d1eawTuDyc1EB5vCe5nE5eEM7N9c2yQ3nePLBATUJ
         RTluK72HZ/SucX/AkixFnxqLPscgCdqBPY2+7yCoTuIM74/oK3O3nZMUFhD53o0ulznv
         DmmfsS+oqexKMvzIu1VQ0yHIH77sDbFmWrxlbPGFrLxZ1Rl31W2QUoI8a+7fsFPBqztk
         duh/QXCJvZQff3d2qq8nGoLwX/tNeAX92hmUHKq7xsAPV6DIigfCwYW5zGJpOedb+5hf
         sMAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796829904; x=1797434704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eYGAehBfI+kXgmK6OV0Hg/4m1fyQEgfFep67CWkL5bw=;
        b=ce7RcskUb3dDYEjPlXbr/J0oILP8jSWH8wFPMOwFKUf/d/d7e/j4VQ22nr4Py68hFn
         R14v+L4BU27f65BeP/m62ZLwVGjhewDCGszgG7hmCiWDPIBNoe/44Et4QtnrseE97jVO
         u5I0ll11E7yJQUo4aqQQp+cL7ce6wZKVZRhxUJtDoF7UCTAmpfVMwLCus6PkqnfqFkUZ
         fmGyjX3d2lVXANe5eSeTPb5/TBIW5uQzLKG4iF5/TfQ4VjGV+IpuS9izeV+p0OtsnQtc
         BN9UHkArN+rRx96piBAQJjz41SBNMCNRLwYOElNMk4hiDyTS3lmkTcXHzTKlz57SDet9
         HH+A==
X-Forwarded-Encrypted: i=1; AL+hErHa3ntoZhtIFVIjihz0Rv9QUN6tHqm0TjGiG+GxOGQeFnrCsbh8caFhf1+1eUc/XaHBWvM7DpsbyURHVnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Uj3yYDyXly6uvlHogux6BGPT8odHd8xmI7acRDER8Cax7Cvrr
	irroVsln454rjJ4QAwQlkZ5zJy4Txncdl2AIeDPd3Sn1NWL3IYBQlN4YYQbYHTsUN3C0sPjwVEw
	HgTUvC0ZPlbZtuOKoQoK4VGrlCCurVMU=
X-Gm-Gg: AZFdTZfR5DEqURG5bA8eQDxw0QfZVF7dFL2LCULRBYL6BQDobshA5LyjdgwY4PgTsSo
	XUlWyIckedQ5ysHHLHepoZjxcSK0iqGL+jOO5L+onwy3ak/GnJznvV/oEvMMxgxi2RpACLWxclt
	NT5hjxkCd7na6qLQthbx31hcNLCmuEjR02NBNPmdc8LwV9fl/7kX4sxnZsg9MHE4w79WHOnxNIj
	p9L6NeleAS/bLyEJFqnnqzvZCdC33o0qudj6G9F6f+QJR3qnH79eoYIJQ9ntbZqfg8i1ddIfCPT
	a9yQmKDgXwI2pe86yq3NFanoWkGl43qNALQigswIt/BYBrLVSV2YkOl3MxmIGMIdLXlCv+IVPch
	ag8B9pFR1hVme2kTdwKFHxiKhmnFFXwPwvkFPJt56ZYHT4h16pmQfn8o4EDMX2QkVO3/5gqs5Pt
	eJDQ3YI71J2ZEX7IpizD9pQ3qwGg==
X-Received: by 2002:a05:690e:4849:b0:67d:a102:b8f5 with SMTP id
 956f58d0204a3-6802dbb148dmr862726d50.104.1796829904277; Wed, 09 Dec 2026
 07:25:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-rtl8251b-v2-2-754bb4264ad0@gmail.com> <179681861561.3148.9665875618930669110@kernel.org>
In-Reply-To: <179681861561.3148.9665875618930669110@kernel.org>
From: John-Michael Mulesa <jmulesa@gmail.com>
Date: Wed, 9 Dec 2026 10:24:52 -0500
X-Gm-Features: Aa3M54paYora58XjWMFwdXCvOEONJ6gwjC2JAE3zdcEQe5GZL4v-9MTrCiwFln8
Message-ID: <CAHTGGXOxk7VApRE7EF5mdV3UxEP7Kf9xhgii-8kana72Y4Qr+w@mail.gmail.com>
Subject: Re: [PATCH net-next v2 2/2] net: phy: realtek: add support for the
 RTL8251B 5Gbps PHY
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	daniel@makrotopia.org, markus.stockhausen@gmx.de, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> [Severity: Medium]
>
> Is it safe to assume a fixed host interface for every RTL8251B?

The v1 review asked the same question, and the v2 changelog states the
limit: the driver leaves the host SerDes in the mode it comes up in.

On the SR-S5G3008, the only board with this PHY I can test, that mode is
USXGMII (10G-SXGMII). It carries every speed, so phydev->interface
doesn't need to follow the link, and the link passed ping traffic at 5,
2.5 and 1 Gbit/s.

I don't have documentation for the RTL8251B's SerDes mode registers.
rtl822xb_update_interface() reads the RTL822x SERDES_CTRL3 register and
only knows 2500BASE-X and SGMII, so using it here would rest on a guess
that the register layout matches, and it couldn't report a 5 Gbit/s mode
anyway. Filling possible_interfaces would be the same kind of guess. As
the review notes, the generic C45 driver that bound before didn't track
the interface either. Support for another strapping can be added once
there's hardware that uses it.

> [Severity: Low]
>
> This entry has no .set_loopback.

Right. The RTL8224 and RTL8261x entries and the generic C45 driver have
the same gap, and I haven't checked whether genphy_c45_loopback() works
on this PHY, so I've left loopback out of this patch.

On Wed, Dec 9, 2026 at 7:17=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wrot=
e:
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
> - [Medium] The new RTL8251B driver matches every C45-probed PHY with ID
>   0x001cc86a (rtl8251b_c45_match_phy_device ->=E2=80=A6
> - [Low] The new RTL8251B entry in realtek_drvs[]
>   (drivers/net/phy/realtek/realtek_main.c, lines 3430-3438) does not set=
=E2=80=A6
>
> --
>
> net: phy: realtek: add support for the RTL8251B 5Gbps PHY
>
> This adds a Clause 45 driver entry for the mass production RTL8251B
> (PHY ID 0x001cc86a). It reuses the RTL8224 C45 helpers. Its probe clears
> devices-in-package bit 0 so that phylib restarts autonegotiation through
> MMD 7 on Clause 45 only MDIO buses.
>
> > diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/r=
ealtek/realtek_main.c
> > index ece327d3cfc37..460184e1e6d56 100644
> > --- a/drivers/net/phy/realtek/realtek_main.c
> > +++ b/drivers/net/phy/realtek/realtek_main.c
>
> [ ... ]
>
> > @@ -3409,6 +3427,15 @@ static struct phy_driver realtek_drvs[] =3D {
> >               .resume         =3D rtlgen_resume,
> >               .read_page      =3D rtl821x_read_page,
> >               .write_page     =3D rtl821x_write_page,
> > +     }, {
> > +             .match_phy_device =3D rtl8251b_c45_match_phy_device,
> > +             .name           =3D "RTL8251B 5Gbps PHY",
> > +             .probe          =3D rtl8251b_c45_probe,
> > +             .get_features   =3D rtl822x_c45_get_features,
> > +             .config_aneg    =3D rtl822x_c45_config_aneg,
> > +             .read_status    =3D rtl822x_c45_read_status,
>
> [Severity: Medium]
>
> Is it safe to assume a fixed host interface for every RTL8251B?
>
> rtl8251b_c45_match_phy_device() matches on the PHY ID alone. This entry
> has no .config_init, .get_rate_matching or .inband_caps, and it never
> fills phydev->possible_interfaces.
>
> rtl822x_c45_read_status() only decodes copper speed and duplex from
> RTL_PHYSR. The RTL8221B and RTL8226 entries use rtl822xb_c45_read_status(=
)
> instead, which also keeps phydev->interface in step with the SerDes mode.
>
> The commit message says:
>
>   The driver doesn't configure the host SerDes. On this board it comes up
>   in USXGMII mode, which doesn't change with the link speed.
>
> Some boards may strap the RTL8251B to a SerDes mode that changes with
> speed, for example switching between 5GBASE-R, 2500BASE-X and SGMII.
> Others may use a mode that needs rate matching. On those boards
> phydev->interface would keep the value it had at attach time.
>
> Would phylink then leave the MAC/PCS in the wrong mode? That would show
> link up but pass no traffic, and give no warning.
>
> This depends on whether other boards strap the PHY differently. The
> generic C45 driver that bound before this patch did not track the
> interface either.
>
> Could the driver at least read and check the SerDes mode, for example
> in a config_init, or fill in possible_interfaces?
>
> > +             .suspend        =3D genphy_c45_pma_suspend,
> > +             .resume         =3D rtlgen_c45_resume,
>
> [Severity: Low]
>
> This entry has no .set_loopback. What happens when loopback is requested
> on the Clause 45 only bus described in the commit message?
>
> phy_loopback() falls back to the Clause 22 helper:
>
> drivers/net/phy/phy.c:phy_loopback() {
>     ...
>         if (phydev->drv->set_loopback)
>                 ret =3D phydev->drv->set_loopback(phydev, enable, speed);
>         else
>                 ret =3D genphy_loopback(phydev, enable, speed);
>     ...
> }
>
> genphy_loopback() then accesses MII_BMCR and MII_BMSR directly:
>
> drivers/net/phy/phy_device.c:genphy_loopback() {
>     ...
>         phy_modify(phydev, MII_BMCR, ~0, ctl);
>
>         ret =3D phy_read_poll_timeout(phydev, MII_BMSR, val,
>                                     val & BMSR_LSTATUS,
>                                     5000, 500000, true);
>     ...
> }
>
> Clearing MDIO_DEVS_C22PRESENT in rtl8251b_c45_probe() only changes the
> paths taken by phy_restart_aneg() and phy_config_aneg(). phy_loopback()
> does not check devices_in_package.
>
> For example, ethtool -t on a DSA user port takes this path:
>
> dsa_user_net_selftest()->net_selftest()->net_test_phy_loopback_enable()
>   ->phy_loopback()->genphy_loopback()
>
> The C22 accesses fail on this bus, because otto_emdio_run_cmd() returns
> -ENXIO. The PHY loopback selftest then returns an error.
>
> The generic C45 driver that bound before this patch has the same gap,
> and so do the RTL8224 and RTL8261x entries. It is also not certain that
> genphy_c45_loopback() would work on this PHY.
>
> Is a C45 loopback implementation worth adding here?
>
> [ ... ]
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261206-rtl8251b-v2-0-754bb4264ad0%40gmail.com
