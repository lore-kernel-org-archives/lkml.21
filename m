Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593940;
	b=NUsQrzlNUkPNu9WOzvjU0QGMccNKmVao0N8Q19uhYwoy3BdWGkxhxlriB4rr8pVhmd0c
	 79aixYZQ7WNDaGA7LQ1ieAqRAtRLWUhfdWVxbqi62DLYt+c1Xdkk93lWOGIuNsYDF7Rkg
	 emwIcJk4KAu2KttKTrh7+7Uv7AFTf6rti25ZQTy8ZkdOh7zRfdN68NIR765v4S4hSGSIV
	 ro4asDyNj7IEa7Ocif/ydBLm2mPR8Y3Cul5taON78nYmhZnzDWBk+9X+0rWZqEH4VSfsa
	 3vImJ1+GkO7pmbw7NQ6MODsNBHFI0S82FSoJrrbwmcUV7XzUjcL+b/5YKedpyxBU73w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593940;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qBoHzxdCJ9MdtxjvmD0uUcZCgsaon9kFCStmZ3HpmJ4=;
	b=q6hXTb8QE80Vkbq3jRTMu/dTEEs6LWiY3BoOBPp1JQtC830xHjnmrsM94XNu9r0OynVI
	 YyxUbuGPjPDy0JHd6C5leJeNI8L9xpatpU9ZpTNsl2wE675kdTcts4VQh+Dow1YSWLrml
	 gOMZxFPHqgMWryjwiajqmf9zGyO0a2IswqHHQubwCEc6vUkIFZt2/6avJuiDJ+4+eamRk
	 KueYX0HOlbHSJB2KOy/YW5msoEDSc8nEIo4G3ZaxqsQYgvRjTyEASGjNTfgN7ETdWQHu8
	 smFqWY6AYSN0dwMD5oVU2AcAU58LrS23eJoHG0hhaPUcG5lBlfWi4AeRgUG5NYYh8Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpUTLq7j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01E0606A69C;
	Fri, 18 Dec 2026 11:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TpUTLq7j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B8381F000DE;
	Fri, 18 Dec 2026 11:38:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593939;
	bh=qBoHzxdCJ9MdtxjvmD0uUcZCgsaon9kFCStmZ3HpmJ4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TpUTLq7j3vKLF76vbXIRuYMv+Vniou175jX9p6zjg3GdPPFp2NodaUk2Vc4TLWmfv
	 jj1dgtHEoA8ydO18wrm7/RBYX1/JkhUxj/wm7yl630b6N39O0valXhBLHWWqxbv2mr
	 oQuCO8l9yPVFek05UOdxMpPeSHjbhHGaW64nrybkqc6K44we5MWLaUp7IibloSOZat
	 rioYqBwb3WeEZNwxBm+vjPrT6VIWkxS2NqPBcCiwQzX97SYryFvaUj+prHYC6CVEgr
	 tleyZOCRixepg8zVFZeGWxNcmqTjYwsIYfTFGZD9lfFJAl4gEhzdh+BO5IA22WGlZR
	 otg0tBrdvLcBQ==
Subject: Re: [PATCH net-next v14 11/15] net: phy: ncn26000: Enable enhanced
 noise immunity
From: netdev-bot+sashiko@kernel.org
To: Selvamani.Rajagopal@onsemi.com
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 parthiban.veerasooran@microchip.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org, richardcochran@gmail.com,
 andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 edumazet@kernel.org, piergiorgio.beruto@gmail.com, willemb@google.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 jerry.ray@microchip.com, ciprian.regus@analog.com
Date: Fri, 18 Dec 2026 11:38:57 +0000
Message-ID: <179759393780.3147.12966495940095768973@kernel.org>
In-Reply-To: <20261214-s2500-mac-phy-support-v14-11-75475944266b@onsemi.com>
References: <20261214-s2500-mac-phy-support-v14-11-75475944266b@onsemi.com>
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

- [Low] In drivers/net/phy/ncn26000.c, ncn26000_c45_plca_set_cfg() only
  updates the vendor ENI bit (MMD31 reg 0x8001, BIT(7)) when…

--

net: phy: ncn26000: Enable enhanced noise immunity

This patch wraps genphy_c45_plca_set_cfg() in a new driver callback,
ncn26000_c45_plca_set_cfg(). When PLCA is enabled or disabled, the
callback sets or clears the proprietary ENI bit (MMD 31, register 0x8001,
bit 7).

> diff --git a/drivers/net/phy/ncn26000.c b/drivers/net/phy/ncn26000.c
> index cabdd83c614f0..888d74b831256 100644
> --- a/drivers/net/phy/ncn26000.c
> +++ b/drivers/net/phy/ncn26000.c

[ ... ]

> @@ -100,6 +103,24 @@ static int ncn26000_read_status(struct phy_device *phydev)
>  	return 0;
>  }
>  
> +/* Intercept PLCA enable/disable request to
> + * set the proprietary, ENI mode accordingly
> + */
> +static int ncn26000_c45_plca_set_cfg(struct phy_device *phydev,
> +				     const struct phy_plca_cfg *plca_cfg)
> +{
> +	int ret = genphy_c45_plca_set_cfg(phydev, plca_cfg);
> +	u16 eni_cfg = 0;
> +
> +	if (ret || plca_cfg->enabled < 0)
> +		return ret;

[Severity: Low]
If genphy_c45_plca_set_cfg() fails partway through, can the ENI bit end
up out of step with PLCA_EN?

For a disable request, genphy_c45_plca_set_cfg() clears PLCA_EN as its
first write:

drivers/net/phy/phy-c45.c:genphy_c45_plca_set_cfg() {
    ...
	if (plca_cfg->enabled == 0) {
		ret = phy_clear_bits_mmd(phydev, MDIO_MMD_VEND2,
					 MDIO_OATC14_PLCA_CTRL0,
					 MDIO_OATC14_PLCA_EN);
    ...
}

After that it still accesses PLCA_CTRL1, TOTMR and BURST, and each of
those accesses can return a negative errno. If one fails, PLCA is
already off in hardware, but this early return skips clearing ENI. The
PHY would then run plain CSMA/CD with ENI still set, even though the
commit message says ENI is meant for PLCA enabled nodes.

For an enable request, PLCA_EN is the last bit the generic code sets:

drivers/net/phy/phy-c45.c:genphy_c45_plca_set_cfg() {
    ...
	if (plca_cfg->enabled > 0) {
		ret = phy_set_bits_mmd(phydev, MDIO_MMD_VEND2,
				       MDIO_OATC14_PLCA_CTRL0,
				       MDIO_OATC14_PLCA_EN);
    ...
}

If the phy_modify_mmd() of NCN26000_REG_PHYCFG1 below then fails, PLCA
stays enabled without ENI and userspace gets an error. Nothing rolls
PLCA_EN back.

Either mismatch stays until a later set_plca_cfg call with enabled set
explicitly succeeds. Hitting it needs an MDIO error, which can happen,
for example, on the S2500 MAC-PHY where MDIO goes over SPI through
oa_tc6. The S2500 entry added later in this series uses the same
callback. lan86xx_plca_set_cfg() follows a similar pattern.

Would it be worth clearing ENI on the disable path even when
genphy_c45_plca_set_cfg() returns an error? On the enable path, could
PLCA_EN be cleared again if the ENI write fails?

> +
> +	eni_cfg = (plca_cfg->enabled) ? NCN26000_PHYCFG1_ENI : 0;
> +	return phy_modify_mmd(phydev, MDIO_MMD_VEND2,
> +			      NCN26000_REG_PHYCFG1,
> +			      NCN26000_PHYCFG1_ENI, eni_cfg);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-s2500-mac-phy-support-v14-0-75475944266b%40onsemi.com
