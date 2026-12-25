Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798188120;
	b=Nl86IdC3tW7LuCRg0ABLGaBqB4FDsxuIzqKJhpDEJ0FWW3phf3cYpKZTLq8iN4NM9gLb
	 XQf8CcZnocjpvETqsmvOYsLDHVcFr+zgpyJB6hoR0hOkqb8JlWwvkj4CgycNKJyuAoRl4
	 1e80WLUSGKy9TLMEE8wkXuXl0cWOLUzXQ0DskiH3oy+bJkGcSt+LhaYf2mRW9bySStY0j
	 GgQnGl3y6cKv8vFoawy/0wAAEB7WNZPVlvaHASQK3mUwk0Bz0z/BD+FJhCOiSo6cymCY6
	 V1bNpYf2WuymZ3ejdDHzvJ/X+PAxOB/RkAsHnYzHViZHMn1EgifBKzm7UZr57d+Kd/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798188120;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=plnJD7UNIZO3VLVLJ7R/Bvwmu/HDW46pWtCtv2wON90=;
	b=0qhynCY7FOv3M/50YKIp2wIDKHiWpBg3VWqLsEcNJUA0JalB/14ElFMaxSxTJanjV11H
	 MXEwklUxBjxhc7PED5TdGhIM8s1y4l5O9Rg4OeRhr+Vy5pkcmCbNQu5mX02mrfDbFB4dr
	 JuSkQN1+O73RYLL8oFVeKH5O86mgRp7amfWl7PhK2JCyzpZwg85+FBwtYlf8nPV+mIFcq
	 52fcaGcNFhqZGVKlhARnJ1kwuTRNxOSgaHtxbHAQp3m97I20V5WImWYNOoMbIQ5y5JQnd
	 STo18fBNMnb/5Yld9ujwMKRpCO5WAoonXi7hlaEqXM0eogpbLcfe+86aOFWWEY6MKcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOK3R2LW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E567606A336;
	Fri, 25 Dec 2026 08:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOK3R2LW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A95D91F000D9;
	Fri, 25 Dec 2026 08:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798188119;
	bh=plnJD7UNIZO3VLVLJ7R/Bvwmu/HDW46pWtCtv2wON90=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DOK3R2LWq07uXgtTASKcGHQQIqB0+hqXbLCzcobtRyg5u7eQ3Ply875ZRu5cpMpBG
	 mqwdTgABxw3Jy0fRgv41Hj5MM5hHtZq7cprNyEvvv5NZ3TzydxbXqDj6Jx/zPkaCPk
	 TKugRfbmtBYiFIUs0jkBdHem+jd9v174J9oNIp0KjlZeRYyl7iwM9A2sSa2gurHMFp
	 5MbtNYOKjGDRyt3W55EWQWtHNW8A5F8jOHS+xs3Wi348rlNlUP9h8hH2cVT9nGjhch
	 K7IU2YfaLwbyzDhCRNFIoBUDtLYgF1+a6P5u71byG7Kt5BhGlOpcpM3GuW8/FC4h4x
	 +hAZE6NmmFVfg==
Subject: Re: [PATCH net v8 08/12] net: phy: smsc: wait for LAN83C183
 power-down recovery
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Fri, 25 Dec 2026 08:41:58 +0000
Message-ID: <179818811824.179043.1776938990309146694@kernel.org>
In-Reply-To: <20261222174133.2885567-9-f.fainelli@gmail.com>
References: <20261222174133.2885567-9-f.fainelli@gmail.com>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The only in-tree board config for the hardware this fix targets
  is arch/mips/configs/mtx1_defconfig, and it does not meet the…

--

net: phy: smsc: wait for LAN83C183 power-down recovery

This adds a LAN83C183 entry to the smsc PHY driver. Its resume callback
waits 500 ms after clearing BMCR_PDOWN, so the Au1000 MAC on MTX-1 does
not start before the PHY recovers. The ID match also binds the LSI L80227.

Link: https://pdf.dzsc.com/LAN/LAN83C183.pdf#page=44
Link: https://datasheet.octopart.com/L80223-LSI-datasheet-11757091.pdf#page=73

> diff --git a/drivers/net/phy/smsc.c b/drivers/net/phy/smsc.c
> index 48487149c2252..c0713017e54b0 100644
> --- a/drivers/net/phy/smsc.c
> +++ b/drivers/net/phy/smsc.c

[ ... ]

> @@ -684,8 +685,33 @@ int smsc_phy_probe(struct phy_device *phydev)
>  }
>  EXPORT_SYMBOL_GPL(smsc_phy_probe);
>  
> +static int lan83c183_resume(struct phy_device *phydev)
> +{
> +	int ret;
> +
> +	ret = phy_modify_changed(phydev, MII_BMCR, BMCR_PDOWN, 0);
> +	if (ret < 0)
> +		return ret;
> +
> +	/* The PHY needs up to 500 ms to restore operation after power-down. */
> +	if (ret)
> +		msleep(500);
> +
> +	return 0;
> +}

[Severity: Low]
Should the MTX-1 defconfig be updated along with this change?

The delay only runs when this smsc entry, not genphy, is bound at attach
time. The commit message says:

    For a built-in au1000 MAC used during early boot, enable
    CONFIG_SMSC_PHY=y.

arch/mips/configs/mtx1_defconfig is the only in-tree config for the board
this fix targets. It still has:

    CONFIG_SMSC_PHY=m

It also has no CONFIG_MIPS_AU1X00_ENET line. That symbol is tristate with
no default, so the MAC is not built at all.

Suppose a user starts from mtx1_defconfig and sets MIPS_AU1X00_ENET=y. The
au1000 MAC probes at device initcall time, before smsc.ko can be loaded
from the rootfs. phy_attach_direct() then falls back to genphy, so only
genphy_resume() runs. As the commit message notes, loading smsc.ko later
does not replace that binding. The reopen hang could then still happen.

arch/mips/configs/gpr_defconfig, another Alchemy config, has the same
split:

    CONFIG_MIPS_AU1X00_ENET=y
    ...
    CONFIG_SMSC_PHY=m

It is not confirmed that the GPR board uses a LAN83C183 or L80227 PHY.

Would setting CONFIG_MIPS_AU1X00_ENET=y and CONFIG_SMSC_PHY=y in
mtx1_defconfig let a standard MTX-1 build pick up this fix?

> +
>  static struct phy_driver smsc_phy_driver[] = {
>  {
> +	/* LSI/SEEQ OUI 00:a0:7d, model 4; shared with L80227. */
> +	.phy_id		= 0x0016f840,
> +	.phy_id_mask	= 0xfffffff0,
> +	.name		= "SMSC LAN83C183",
> +
> +	.get_features	= genphy_read_abilities,
> +	.suspend	= genphy_suspend,
> +	.resume		= lan83c183_resume,
> +	.set_loopback	= genphy_loopback,
> +}, {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222174133.2885567-1-f.fainelli%40gmail.com
