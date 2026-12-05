Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473107;
	b=dyEeVF1QmlhtcGSVQH5tQWdX2zxU1Tz5HcJmUHO77ZaNHwobdxa0mpsV5ecjpCG8bn48
	 9HhlcmP1TC/aV6z0aBMkBjUwo/xOFsflrklwNZS9n0JjUaakWgmXngWee9eHVngewyuRj
	 Xhd/f3/1RFawLKcmVNVUzZZdKVlrjZ+MYH609soAG+2SftdECzib9cZZt4/GSIZzb8RWi
	 B8oaHUZ9et8zwo9Wv5oTcG24tj0OXyvsreNHHJowrgMUCFVm6j/Kos+1re26AGwtrHOLF
	 A2Pe22BX88+5DL/g0vTwS6NkV/gYGPU7lYLnnCBW8n4cJh3ePVJegajpTlJmGdOj5qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473107;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=98HDtdYceyH1sVTjx9YM/4TadLeBbUPmtzntEXs28HE=;
	b=aNmwCmgbsB03cr0Qrxgw3QPkowf16m5GDYk5e9meXOyXH9Dsua8ShiJ7J0ExcG/pzxNP
	 RmEIXKXSw2ZJvnRv7R0uSQEzviJ7T3N2Z1aZt5h43pqS/abYw0JAaWPi/12tR1rVi3Dcd
	 kDvEpc58yowdlYRCo0WRsmJTvf0mZR2oYoS/f/MSLx43fi1TT2xRAIZmFlFzhe1FDdd9Y
	 3jDdCMPPfAtmkirIrTScOPc+qPoN51nodXrAoVGGpr6l83nST4qeMcjGZoByhq0zmX+Ag
	 vFgz+8cJFExg0Lli90MG2S5Mh3xBmgQeXFpQK8cDV8UQoBQey5hJqoaLFodPcoWGuFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SX2OVH2l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28AB606A685;
	Sat,  5 Dec 2026 12:18:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SX2OVH2l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870501F0092B;
	Sat,  5 Dec 2026 12:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473107;
	bh=98HDtdYceyH1sVTjx9YM/4TadLeBbUPmtzntEXs28HE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SX2OVH2lnkTHU0ptNX9gafBC7pjjNfRhepriE/2pEBLErYXeaUc/JR2v8dK0Mdpn1
	 yXHOBPz9MRxqBuDprn0O060CrUcwkHRCl3HQOBtlBvxI+OlU9nFTkHX0vxN+GPNPfH
	 DZnRxIFzcweA6VMTjbNGK7AexECzSlhEyr0UDz6pkp1SGtH5UJ/p9o4B9uKy5f7B+d
	 8S7wfdDeYEZGf1COVWM+xzfEEvGBJOavqF276VjctjS1MAT14aqdjuHSe2dEP//1R4
	 hoQMwGOuxRAnz+8uH26aUc5evjG9rkmVw/cAC55ydVqo0OUxagF3w+9Jkeh4rcL4pa
	 UmpwY45y1eN+A==
Subject: Re: [PATCH net-next 03/12] net: phy: Don't create the sysfs links for
 PHYs behind a mux
From: netdev-bot+sashiko@kernel.org
To: maxime.chevallier@bootlin.com
Cc: davem@davemloft.net, andrew+netdev@lunn.ch, kuba@kernel.org,
 edumazet@kernel.org, willemb@google.com, pabeni@redhat.com,
 linux@armlinux.org.uk, kabel@kernel.org, sebastian.hesselbarth@gmail.com,
 gregory.clement@bootlin.com, hkallweit1@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 thomas.petazzoni@bootlin.com, devicetree@vger.kernel.org, conor+dt@kernel.org,
 krzk+dt@kernel.org, robh@kernel.org, christophe.leroy@csgroup.eu,
 herve.codina@bootlin.com, f.fainelli@gmail.com, vladimir.oltean@nxp.com,
 kory.maincent@bootlin.com, o.rempel@pengutronix.de, nicveronese@gmail.com,
 horms@kernel.org, marcin.s.wojtas@gmail.com, daniel@makrotopia.org,
 dimitri.fedrau@liebherr.com, frank.wunderlich@linux.dev, p.ameruoso@live.it,
 f@lex.la
Date: Sat, 05 Dec 2026 12:18:25 +0000
Message-ID: <179647310509.3146.4826722371590579464@kernel.org>
In-Reply-To: <20261204110622.1106492-4-maxime.chevallier@bootlin.com>
References: <20261204110622.1106492-4-maxime.chevallier@bootlin.com>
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

- [Medium] For a PHY behind a mux, phy_attach_direct()
  (drivers/net/phy/phy_device.c:2022) now skips phy_sysfs_create_links()…
- [Low] The commit message says that two PHYs' sysfs links in the netdev
  entry would 'overwrite one another'.

--

net: phy: Don't create the sysfs links for PHYs behind a mux

This commit adds a mux_port pointer to struct phy_device. When that
pointer is set, phy_attach_direct() no longer calls
phy_sysfs_create_links(). The reason given is that a mux can attach
several PHYs to one netdev, and their sysfs links would conflict.

> Attached phys create sysfs links in the netdev entry, pointing to the
> PHY. We can't have two of them (otherwise they'd overwrite one another),
> so let's just not create these.

[Severity: Low]
Is "overwrite one another" accurate here? Sysfs links aren't overwritten.
When the name already exists, sysfs_do_create_link_sd() returns -EEXIST
from kernfs_create_link().

For the netdev side "phydev" link, phy_sysfs_create_links() logs that
failure, treats it as non-fatal, and still sets sysfs_links:

    err = sysfs_create_link_nowarn(&dev->dev.kobj,
                                   &phydev->mdio.dev.kobj,
                                   "phydev");
    if (err) {
        dev_err(...);
        /* non-fatal - some net drivers can use one netdevice
         * with more then one phy
         */
    }

    phydev->sysfs_links = true;

So the real problem looks different. An error is logged for each
additional PHY, and phy_detach_internal() removes the "phydev" link by
name:

    if (phydev->sysfs_links) {
        if (dev)
            sysfs_remove_link(&dev->dev.kobj, "phydev");
        sysfs_remove_link(&phydev->mdio.dev.kobj, "attached_dev");
    }

Detaching one PHY could then remove a link that belongs to another PHY
that is still attached.

The same collision and remove-by-name behavior already exists for non-mux
drivers that use one netdev with several PHYs, as the in-tree comment
says.

Could the commit message describe the failure more precisely, and say
that only the netdev side link can collide?

> diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
> index 60440b62e6c79..9630578a6a5c5 100644
> --- a/drivers/net/phy/phy_device.c
> +++ b/drivers/net/phy/phy_device.c
> @@ -2019,7 +2019,8 @@ int phy_attach_direct(struct net_device *dev, struct phy_device *phydev,
>  	 */
>  	phydev->sysfs_links = false;
>  
> -	phy_sysfs_create_links(phydev);
> +	if (!phydev->mux_port)
> +		phy_sysfs_create_links(phydev);

[Severity: Medium]
Does skipping the whole helper also drop the attached_dev link for mux
PHYs? phy_sysfs_create_links() creates two links:

    err = sysfs_create_link(&phydev->mdio.dev.kobj, &dev->dev.kobj,
                            "attached_dev");
    ...
    err = sysfs_create_link_nowarn(&dev->dev.kobj,
                                   &phydev->mdio.dev.kobj,
                                   "phydev");

The attached_dev link is created under each PHY's own mdio device kobject.
Several PHYs behind the same mux therefore can't collide on it. Only the
netdev side "phydev" link can conflict.

Later in the series, phy_mux_attach() calls phy_mux_port_bind_phy(), which
sets phydev->mux_port, and then calls phy_attach_direct():

    ret = phy_mux_port_bind_phy(port);
    ...
    ret = phy_attach_direct(dev, port->phydev, phy_flags,
                            port->interface);

phy_attach_direct() still sets phydev->attached_dev = dev and adds the PHY
to the link topology. Every mux PHY is attached to the netdev, but
/sys/class/mdio_bus/<bus>/<device>/attached_dev is never created for any
of them.

Documentation/ABI/testing/sysfs-class-net-phydev describes attached_dev as
a symbolic link to the network device this PHY device is attached to. It
makes no exception for muxes. The phydev entry in
Documentation/ABI/testing/sysfs-class-net doesn't mention the mux case
either.

Skipping the netdev side phydev link seems fine, because phy_mux_attach()
sets dev->phydev = NULL anyway.

Would it make sense to keep creating attached_dev for mux PHYs and only
skip the netdev side link? If not, could the exception be documented in
the ABI files?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261204110622.1106492-1-maxime.chevallier%40bootlin.com
