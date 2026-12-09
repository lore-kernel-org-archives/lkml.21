Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818617;
	b=vrR3+i/HurTtHQCenar8yLPW+Nn4d461WEGAU8yMccQ/yViVYZBAPDdyiTr3CKpr6/lH
	 yPA2NOSw0FXY8puL4u5yaG4auAXkGzM5crOTnijD3QCeV39RrjKiPuGf8UFxzRzs493BE
	 VPv0E1ddggVoxvcZFc2tGDAMlKfOBqyIaxtfiFR4/QERhJ1FEdjNBggCrsgNSMMmrQBsv
	 2bIVov08NTHnoaWJ/+V1QCme9mGW4Qz8KX+iYU0o45eMouSDWZg9ldOxWxSXwk2s/GxbR
	 /gD4p1/qcgs6vz5Q5ojQTs+uEJVgxmyX7Of/QOumRdPS+1F228CoVPMJ+B+BSD4JboQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818617;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=yz+KUm8v+brxS+F55XojlkFk5NzCjjbHpSdUPGu1IsM=;
	b=SMakTnbA1NhfzyUZoQIpnHu8i0WtgTOHT/0sa+alWW6PdAb54GBshjBh6vB3VNu2AXvR
	 lqFarKpCd+iSPrGLxPZAzzRCEiqGlh5pmbVVDL0BPqtS7/qKQ8FsMN7LuPjqf9noQlVLo
	 Y25ElK5Pen0xYzufVIyul1mYuavvbLGwtIuP59kI8G1/Q5McVsCIg6+JojE0A+q6Ryvy7
	 Pt2euAzaqJ+Z9jt+bmI5sTz8Q9To6htEWk8IgCoPk0FnC1k1ARVJ79zvhISkxyPB2cr14
	 gLgVu/XgJ23YhaRDadYe5jo90REBudqV/KMwAfdnb/KRuX+nPEAzz4PW9qIMPpHIhPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DulosWEk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36020606A31D;
	Wed,  9 Dec 2026 12:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DulosWEk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12AEF1F0092B;
	Wed,  9 Dec 2026 12:16:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818616;
	bh=yz+KUm8v+brxS+F55XojlkFk5NzCjjbHpSdUPGu1IsM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DulosWEkjqzyworWiXaqS2UVvTZev6nMtpbX16zIPypJoCXCjyeb+gd8DSuY3Vh+r
	 4M2OEJPscaZ+H1Zx4WmcDnnfN6/xQ1UEN+uZ3MAjvMCw6FjTSb9Zf4IGdJe0heFQdD
	 vzJiIvfz1L252GzYSKdO60mitJYSW35KCt6P38hB6YsKjMuRB2vPcoK24iYHvMQI7L
	 UJYyHXiinkpSmnEcJe3apYQINCRXF0Vud6uek+pTgcB9BZ8apg+OCNR0PEGqBssoGo
	 UKBPQD6dLg0W7TEmDiSuLEdm6JpiCjaA8RY4P0goCGh50EfTKzJC2zGC9MGnfsCKim
	 NeGuTMa9tUs9g==
Subject: Re: [PATCH net-next v2 2/2] net: phy: realtek: add support for the
 RTL8251B 5Gbps PHY
From: netdev-bot+sashiko@kernel.org
To: jmulesa@gmail.com
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 daniel@makrotopia.org, markus.stockhausen@gmx.de, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Date: Wed, 09 Dec 2026 12:16:55 +0000
Message-ID: <179681861561.3148.9665875618930669110@kernel.org>
In-Reply-To: <20261206-rtl8251b-v2-2-754bb4264ad0@gmail.com>
References: <20261206-rtl8251b-v2-2-754bb4264ad0@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new RTL8251B driver matches every C45-probed PHY with ID
  0x001cc86a (rtl8251b_c45_match_phy_device ->…
- [Low] The new RTL8251B entry in realtek_drvs[]
  (drivers/net/phy/realtek/realtek_main.c, lines 3430-3438) does not set…

--

net: phy: realtek: add support for the RTL8251B 5Gbps PHY

This adds a Clause 45 driver entry for the mass production RTL8251B
(PHY ID 0x001cc86a). It reuses the RTL8224 C45 helpers. Its probe clears
devices-in-package bit 0 so that phylib restarts autonegotiation through
MMD 7 on Clause 45 only MDIO buses.

> diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
> index ece327d3cfc37..460184e1e6d56 100644
> --- a/drivers/net/phy/realtek/realtek_main.c
> +++ b/drivers/net/phy/realtek/realtek_main.c

[ ... ]

> @@ -3409,6 +3427,15 @@ static struct phy_driver realtek_drvs[] = {
>  		.resume		= rtlgen_resume,
>  		.read_page	= rtl821x_read_page,
>  		.write_page	= rtl821x_write_page,
> +	}, {
> +		.match_phy_device = rtl8251b_c45_match_phy_device,
> +		.name		= "RTL8251B 5Gbps PHY",
> +		.probe		= rtl8251b_c45_probe,
> +		.get_features	= rtl822x_c45_get_features,
> +		.config_aneg	= rtl822x_c45_config_aneg,
> +		.read_status	= rtl822x_c45_read_status,

[Severity: Medium]

Is it safe to assume a fixed host interface for every RTL8251B?

rtl8251b_c45_match_phy_device() matches on the PHY ID alone. This entry
has no .config_init, .get_rate_matching or .inband_caps, and it never
fills phydev->possible_interfaces.

rtl822x_c45_read_status() only decodes copper speed and duplex from
RTL_PHYSR. The RTL8221B and RTL8226 entries use rtl822xb_c45_read_status()
instead, which also keeps phydev->interface in step with the SerDes mode.

The commit message says:

  The driver doesn't configure the host SerDes. On this board it comes up
  in USXGMII mode, which doesn't change with the link speed.

Some boards may strap the RTL8251B to a SerDes mode that changes with
speed, for example switching between 5GBASE-R, 2500BASE-X and SGMII.
Others may use a mode that needs rate matching. On those boards
phydev->interface would keep the value it had at attach time.

Would phylink then leave the MAC/PCS in the wrong mode? That would show
link up but pass no traffic, and give no warning.

This depends on whether other boards strap the PHY differently. The
generic C45 driver that bound before this patch did not track the
interface either.

Could the driver at least read and check the SerDes mode, for example
in a config_init, or fill in possible_interfaces?

> +		.suspend	= genphy_c45_pma_suspend,
> +		.resume		= rtlgen_c45_resume,

[Severity: Low]

This entry has no .set_loopback. What happens when loopback is requested
on the Clause 45 only bus described in the commit message?

phy_loopback() falls back to the Clause 22 helper:

drivers/net/phy/phy.c:phy_loopback() {
    ...
	if (phydev->drv->set_loopback)
		ret = phydev->drv->set_loopback(phydev, enable, speed);
	else
		ret = genphy_loopback(phydev, enable, speed);
    ...
}

genphy_loopback() then accesses MII_BMCR and MII_BMSR directly:

drivers/net/phy/phy_device.c:genphy_loopback() {
    ...
	phy_modify(phydev, MII_BMCR, ~0, ctl);

	ret = phy_read_poll_timeout(phydev, MII_BMSR, val,
				    val & BMSR_LSTATUS,
				    5000, 500000, true);
    ...
}

Clearing MDIO_DEVS_C22PRESENT in rtl8251b_c45_probe() only changes the
paths taken by phy_restart_aneg() and phy_config_aneg(). phy_loopback()
does not check devices_in_package.

For example, ethtool -t on a DSA user port takes this path:

dsa_user_net_selftest()->net_selftest()->net_test_phy_loopback_enable()
  ->phy_loopback()->genphy_loopback()

The C22 accesses fail on this bus, because otto_emdio_run_cmd() returns
-ENXIO. The PHY loopback selftest then returns an error.

The generic C45 driver that bound before this patch has the same gap,
and so do the RTL8224 and RTL8261x entries. It is also not certain that
genphy_c45_loopback() would work on this PHY.

Is a C45 loopback implementation worth adding here?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261206-rtl8251b-v2-0-754bb4264ad0%40gmail.com
