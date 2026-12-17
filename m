Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534329;
	b=lZSoXvBmi3SUn/KtvY7IrCmE2yHY+Tiwkj22gVyyj+5JWhE3Tm9Z3g6OfIMaCk3N8gbD
	 czpZa7GJh++0KlmHl9I67HzovDnkBzfGWvVbdywShLOh6rVcFIMqYdgiojht05EhtTrhE
	 Ac9ivrORprAM86aZyS4zzTqEpqyrqSJoDzd2b2x/C/LBncfJBPUHgrPWJAxD1sN8SkyUR
	 LiHiFJ2mL9cTKW646Jy9jf+OP2VlSPfSd0hoEg+SMBiFXVYrmIGgXMrqPV+0DAjVL5ziw
	 ehc6NMyXzqPFOl94lSBTBwJxWhKmYGPXB7rA0w+qgQVF//FH9jjNcditf5VmcLNxmaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534329;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Xomi89wxsz6bFrn8IdDgsAuv4dca809dchGCMGxTf3E=;
	b=StYNSLzr8zAVwIshg1JonNfoSTb64xvRZ5DaNC2N6QTCDi0qG3b5HPSi6GWVioyeFR7v
	 skat3ijH/ZcPEERgP/P+V40WZSCMqega6WAuIafQeMP2TLt2ScBDH+VI75BhDvKhudN84
	 bnvdrZalSXjbCoD+Zk1yLVG+nAPvbB/wJOqmEGDI0c4nuba4SoMMBR8zJpNqv/P/Sw+4O
	 0jEx55kM3kioqpZ0vXTKYtklSAzHWegwBX7iicsIpox2LR6fdH4XEVntQ3FygT6tBBDKF
	 U23Vy3TzFebwOceltuPE9JVRZFnmoHvttnEKcrnvlDZvY8JWx6ngOM1luQ6mGSiAJQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGlofvzV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2E3E606A334;
	Thu, 17 Dec 2026 19:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGlofvzV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B254C1F000D9;
	Thu, 17 Dec 2026 19:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534329;
	bh=Xomi89wxsz6bFrn8IdDgsAuv4dca809dchGCMGxTf3E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LGlofvzVMQ8tUL3TlNhdjTEq1R2X7LmWnno7+5Ou2Uybm1tIO5v9NOPrcmAqJsUaa
	 qAZXVy6R2IbxDMYBDJarUvmMhhPQQdQggLgimEWqGeP5TI80Gn+V+G+OtVrHJTYNEu
	 AYyl+ehzFBRtsysqq4As41C6bM6v4O6clq/CwspTE1E4UK4G74Cwt0igizEx9sK8CB
	 hPRTvAsFq3p4Gyw5WRpuq5y4EhUUfipLE/FLlVhlR2Tgm7p/VpmPTv0qgWhLVq7XL6
	 j1diufBq2EJ3ShY9jQn0b24BZVNy0Srt4aKK+K20KJXAerCglX9sJua6ZoWUSZ1hex
	 MfFtXsL0rzP+Q==
Subject: Re: [PATCH net v7 08/10] net: phy: smsc: wait for LAN83C183
 power-down recovery
From: netdev-bot+sashiko@kernel.org
To: f.fainelli@gmail.com
Cc: netdev@vger.kernel.org, horms@kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 hkallweit1@gmail.com, linux@armlinux.org.uk, shaojijie@huawei.com,
 runyu.xiao@seu.edu.cn, mmyangfl@gmail.com, hvr@gnu.org,
 danny.kukawka@bisect.de, mugunthanvnm@ti.com, sebastian.hesselbarth@gmail.com,
 linux-kernel@vger.kernel.org, manuel.lauss@gmail.com
Date: Thu, 17 Dec 2026 19:05:28 +0000
Message-ID: <179753432831.3147.13834309926149047275@kernel.org>
In-Reply-To: <20261215040455.33732-9-f.fainelli@gmail.com>
References: <20261215040455.33732-9-f.fainelli@gmail.com>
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

- [Low] In the configuration this series targets, the LAN83C183 recovery
  delay can be skipped without any warning.
- [Low] The new smsc_phy_driver[] entry (drivers/net/phy/smsc.c:705-708)
  and smsc_tbl entry (line 916) match PHY ID 0x0016f840/0xfffffff0.

--

net: phy: smsc: wait for LAN83C183 power-down recovery

This adds a LAN83C183 entry to the smsc PHY driver. Its resume callback
waits 500 ms after clearing BMCR_PDOWN, but only when the bit was
actually set. The ID match also covers the LSI L80227, which uses the
same OUI and model number.

Link: https://pdf.dzsc.com/LAN/LAN83C183.pdf#page=44
Link: https://datasheet.octopart.com/L80223-LSI-datasheet-11757091.pdf#page=73

> diff --git a/drivers/net/phy/Kconfig b/drivers/net/phy/Kconfig
> index 30e9d22c8d1a3..10466b2574eb4 100644
> --- a/drivers/net/phy/Kconfig
> +++ b/drivers/net/phy/Kconfig
> @@ -421,7 +421,7 @@ config SMSC_PHY
>  	tristate "SMSC PHYs"
>  	select CRC16
>  	help
> -	  Currently supports the LAN83C185, LAN8187 and LAN8700 PHYs
> +	  Currently supports the LAN83C183, LAN83C185, LAN8187 and LAN8700 PHYs

[Severity: Low]
This isn't a bug, but should this help text also mention the LSI L80227?

The new smsc_phy_driver[] entry and the new smsc_tbl entry match
0x0016f840/0xfffffff0. The comment on that entry says the ID is shared
with the L80227, so smsc.ko will now bind L80227 PHYs as well.

Someone with an L80227 board who reads this help text would not learn
that the "SMSC PHYs" option is needed to get the delay. In phylib, sysfs
and dmesg, an L80227 would also appear under the name "SMSC LAN83C183".

The help text was already incomplete before this patch. LAN911x,
LAN8710/8720, LAN8740 and LAN8741/8742 are in smsc_tbl but are not
listed here. Since this line is being edited anyway, could it be made
complete?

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
Can lan83c183_resume() be skipped without any warning in a plausible
MTX-1 configuration?

The au1000 MAC attaches the PHY at platform probe time:

au1000_probe()
  au1000_mii_probe()
    phy_connect()

With CONFIG_MIPS_AU1X00_ENET=y and CONFIG_SMSC_PHY=m, smsc.ko cannot be
loaded that early, so the generic PHY driver binds. Loading smsc.ko
later does not rebind the device. phy_resume() would then call
genphy_resume() with no 500 ms wait.

arch/mips/configs/mtx1_defconfig sets CONFIG_SMSC_PHY=m and does not
enable CONFIG_MIPS_AU1X00_ENET. A user who enables the built-in MAC on
top of that defconfig would still see the reopen hang, even with both
this patch and "net: au1000: keep the MAC stopped until the PHY link is
ready" applied.

The commit message documents the CONFIG_SMSC_PHY=y requirement. However,
the MIPS_AU1X00_ENET entry in drivers/net/ethernet/amd/Kconfig only
selects PHYLIB and CRC32, so nothing in the tree enforces that
requirement:

config MIPS_AU1X00_ENET
	tristate "MIPS AU1000 Ethernet support"
	depends on MIPS_ALCHEMY
	select PHYLIB
	select CRC32

Would adding "imply SMSC_PHY" there, or updating mtx1_defconfig, be
worth doing? No later patch in the series changes either file.

> +
>  static struct phy_driver smsc_phy_driver[] = {
>  {
> +	/* LSI/SEEQ OUI 00:a0:7d, model 4; shared with L80227. */
> +	.phy_id		= 0x0016f840,
> +	.phy_id_mask	= 0xfffffff0,
> +	.name		= "SMSC LAN83C183",

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261215040455.33732-1-f.fainelli%40gmail.com
