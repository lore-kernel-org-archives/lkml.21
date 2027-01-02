Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896349;
	b=yz349iyWZI7+Hob3KkiF/GvGdkcp31rXnAPXYcYROXmJjuRXGGpnyGIyQvnhMjZlHVMo
	 30k68BzxnfNMrhZ9KMc4BfSAzjE+2fNgmaifld4LdjHvO1JJNBB8xm+aesNCIGalUheit
	 aeYP8LL4loe9I8JjHu2BjvuK6I0JdkL3i73tl6iYaY+r6MjuqnUz4ZKI9z2UIPMHnb2zl
	 U7aWpvTL8CzJ59bwNbBsKI7bMQTbs/uLoAu+XKMx8oRn840u6a/r21QMHLw8VFy321s5L
	 D58PEXeZh0V7dafCS8eF8LctUNzHmFqMKAJK9OixWEoZ7XhwZDRDFs+i4puLHfZkgJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=v0UqguN0+K9pdAtQ8EcH4vkFU3HyirskKLxU5XfipFk=;
	b=O7kJfsL/1wITjO12DFjQq3PTO7XyCO9P6sMiNk9nNkWon7Q0im2IrgC7pJzVYUV3pAwk
	 o0nXHHCGD6Et7Z3I2y/Rhwi7p6tqtQidbMs5DS8dpDIsS/eINBZCbrssn+ruakhLvOdWg
	 NMwjwL4lkWb6WK50FTO4JCrbtQn7ujJtOmeltVaXmJOM4ywBnsdlimqGke5F822oNv8PG
	 Nhg1XV4Se+gnLWWuTwhCPP9fpI9u/10AFjkkC3jKeh0z3H/KPKQ15sEM/z/IIfm7XfqxZ
	 4nKDPyawChNWnjgO0sxE+ZBAJW4ziUYDCYZmPiyHr2+as+t41iFpeKPPSTDvIATNWhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVGa4qBV;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86565606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 13:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86565606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FVGa4qBV
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3bec6810a57so84459401fa.0
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 05:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896348; x=1799501148; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v0UqguN0+K9pdAtQ8EcH4vkFU3HyirskKLxU5XfipFk=;
        b=FVGa4qBVbp9Xdutq/YkbmkoO2jhoQ6aEbAz+MrGA60Xh+nKkcjXHFB/Pb19tXZpuhk
         5BGAtcYpfmvrSqc3F4nza1tv+D+Nx2D3hQgJYTAXgJ4P2Lnz6yzaRhQT3yEe8oemESCp
         kSI1XVIsmyJ1X7t4C2DeLVd/XFu6NcmH4wMQus9gS/CW5dZqlW2wcv8+XS7uygasWWnK
         Pu+HPC1Z/jmsswgIMCs1eqbykdElugvqShZRi5WuMVLvw5S/D2oxoVuDZrCe3JTOlbL5
         tdAK+CGjFPPAgS0fgO4mUJliLnqvcCJqf2JehL0/rHHXjL79z3y85lix7rOgPcfj3Dx5
         4Yyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896348; x=1799501148;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0UqguN0+K9pdAtQ8EcH4vkFU3HyirskKLxU5XfipFk=;
        b=qBQWWYfBmJuxqwp/QltV/kBcae/lN6lAzog5jsIrMBFaZquIE6gKtJS1jvxe4kBcl4
         AUwJp2k9VE3fMK9Sehs2vYi+9Pz6pOPYMq3ArqZNRv/sIXpKo7jQwWMXyTT/mm2Az+jB
         mH2m03JwZVeACNJAHb07IUgOSH6doDlG+ry86tP8QDDMQWmno30ptLoNeaj3HsaTU+Os
         qhmJ2BZJuJub5zWiPIpuLQX4ODaklK8CzNu10Tc779zeKjtYMB4Nd2tRk8KxpA31F7Pr
         JG0iTfJ7BEn/r6uP2TI5YsSDrXCqygx+/kgt10Oao01bgvKzCtiQpgMmeFtky3owrypw
         Znlw==
X-Forwarded-Encrypted: i=1; AL+hErF6EWFiphb45qb1tTWWJ6qvKbBUzOMfimEnlxpAPjoNEjgRQIZI7mAJDvNDPt65xrWqfLVir3g8EMlJYTI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvXIt0hNncvivroh3QN2Cf5bnsJsE+PHP5tfAzRxPBLcrr3p1S
	qAgkNJq7yGwfn4SmeEx/aDs5bSKxWzuyniuV4YpfccyLNJVez/S/d7og
X-Gm-Gg: AZFdTZeK9hhsQhA6dgD0a+uZZKyG0A9cvruyqmwh4eJfXwFhKymFdhTH5VnoAKOFAp/
	hJqI6jxzrMNgyQgtArQ+aYhOnMoba9rjXvygtjHQWUa2st2ySnI5XAHX/RWt/LUP6lKc1js6MCj
	JeDZG8oojTUCZstYX5YK9FyYK3vaMzH3rkZr6zdIlK4OF9S62zLbyplgvAQnQBPx9gkYB6TgY3L
	MgWPTFr179ryZziHtnaO7p46BoK2Jlw+2bMOme18AQa7fpu1Ux5UoI8CEcmfhZH731zhHQutUqr
	uIsrE6ITcjUHOx/8+M2MZ8RpiIxeOE/aD+FHPfuMQnxldneeSD05wEE8L/vEv4dw9MLtEhsle1J
	vW11peWDjQZcV+BCk7dfryiAmCJAk+70DrgBgo1ubeg6d/QBpdjBeXW3kUpITZ3eLAyR3qkmMvI
	G4LoEAZV7nX7ps/iyFgiRwim83zDeB+waEHPcoTBvbgQIEcze0zdA4x/uEcCpG7uoluaafpHdZC
	6umEjPpG/D76Xf2OMe+ePcAkzd8Tvw58L1sIyQgze0MDpECDfckGr2S2xgXh9qjRJMu57WNsH4p
	Sfp+OqWeVn4+rATaXlGIlVSmW7/Mh/bHwwTIM+rQ4oJ7CogNn2948FrFFzdhva0CUdn1Gw==
X-Received: by 2002:a05:6512:3c95:b0:5c5:cf10:6d25 with SMTP id 2adb3069b0e04-5c5cf107879mr6002156e87.44.1798896347259;
        Sat, 02 Jan 2027 05:25:47 -0800 (PST)
Received: from hekasnap.home.hekalab.eu ([2a00:fd01:82a4:d100:34c4:da37:4e1c:e424])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c583a91aa7sm7282122e87.0.2027.01.02.05.25.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:25:46 -0800 (PST)
Date: Sat, 2 Jan 2027 14:25:45 +0100
From: Troels Vognbjerg <hekatombe@gmail.com>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Bjorn Andersson <andersson@kernel.org>, Maxime Chevallier <maxime.chevallier@bootlin.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, shengchao.guo@oss.qualcomm.com, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org
Subject: Re: [PATCH v4 6/6] phy: qcom: qmp-pcie: Add Nord Gen5x16 PCIe
 multi-PHY support
Message-ID: <azjuM35HokShUzCa@cccf970d2e0dffcf17d54fa5>
References: <20260921-nord-v4-0-ed05c6e09240@oss.qualcomm.com>
 <20260921-nord-v4-6-ed05c6e09240@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260921-nord-v4-6-ed05c6e09240@oss.qualcomm.com>

On Mon, Sep 21, 2026 at 11:07:14 +0530, Krishna Chaitanya Chundru wrote:
> Add support for the Nord Gen5x16 bifurcated QMP PCIe PHY.
>
> Nord has a single PCIe PHY block split into four ports which can be
> used in multiple lane configurations: x16, x8+x8, x8+x4+x4 and
> x8+x4+x2+x2. The active topology is selected through the link mode
> configuration register, and the driver exposes the corresponding PHY
> instances based on that mode.
>
> Unlike Glymur, where the PHY is initialized by firmware, Nord requires
> Linux to program the PHY registers. Add the PLL, TXRXZ, PCS and PCS
> lane initialization tables, along with the required power-up,
> power-down and soft-reset sequencing.
>
> Add per-port and grouped PHY configurations for all supported Nord
> lane modes. Also add support for regular PHY resets in addition to the
> NOCSR reset.
>
> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
[...]
> @@ -39,16 +56,48 @@ static const unsigned int pciephy_v8_50_regs_layout[QPHY_LAYOUT_SIZE] = {
>  	[QPHY_PCS_STATUS]		= QPHY_V8_50_PCS_STATUS1,
>  };
>
> +static const unsigned int nord_pciephy_v6_40_regs_layout[QPHY_LAYOUT_SIZE] = {
> +	[QPHY_PCS_STATUS]		= QPHY_V6_40_PCS_STATUS1,
> +	[QPHY_PCS_START_CONTROL]	= QPHY_V6_40_PCS_START_CONTROL,
> +	[QPHY_PCS_SW_RESET]		= QPHY_V6_40_PCS_SW_RESET,
> +	[QPHY_PCS_POWER_DOWN_CONTROL]	= QPHY_V6_40_PCS_POWER_DOWN_CONTROL,
> +	[QPHY_COM_BIAS_EN_CLKBUFLR_EN]	= QSERDES_PCIE_V6_40_COM_BIAS_EN_CLKBUFLR_EN,
> +};
> +
[...]
>  static int qmp_pcie_pd_power_on(struct qmp_pcie *qmp)
>  {
>  	const struct qmp_phy_cfg *cfg = qmp->cfg;
> @@ -256,32 +1007,76 @@ static int qmp_pcie_init(struct phy *phy)
>  {
>  	struct qmp_pcie *qmp = phy_get_drvdata(phy);
>  	const struct qmp_phy_cfg *cfg = qmp->cfg;
> -	int ret;
> +	const struct qmp_pcie_offsets *offs = cfg->offsets;
> +	int i, ret;
>
>  	ret = qmp_pcie_pd_power_on(qmp);
>  	if (ret)
>  		return ret;
>
> +	/*
> +	 * We can skip PHY initialization if all of the following conditions
> +	 * are met:
> +	 *  1. The PHY supports the nocsr_reset that preserves the PHY config.
> +	 *  2. The PHY was started (and not powered down again) by the
> +	 *     bootloader, with all of the expected bits set correctly.
> +	 * In this case, we can continue without having the init sequence
> +	 * defined in the driver.
> +	 */
> +	qmp->skip_init =  qmp->cfg->num_nocsr_resets;
> +	for (i = 0; qmp->skip_init && i < cfg->num_regs; i++) {
> +		void __iomem *port = qmp->base[i];
> +
> +		if (!qphy_checkbits(port + offs->pcs, cfg->regs[QPHY_PCS_START_CONTROL],
> +				    SERDES_START | PCS_START) ||
> +		    !qphy_checkbits(port + offs->pcs, cfg->regs[QPHY_PCS_POWER_DOWN_CONTROL],
> +				     SW_PWRDN | REFCLK_DRV_DSBL))
> +			qmp->skip_init = false;
> +	}
> +

Hi,

I noticed a small issue with the skip_init check while analysing the
PCIe driver on an ASUS Zenbook A14 (UX3407NA, Glymur).

The pciephy_v8_50_regs_layout only define QPHY_PCS_STATUS, leaving
QPHY_PCS_START_CONTROL and QPHY_PCS_POWER_DOWN_CONTROL with anoffset of
zero. Resulting in the skip_init check evaluating the contents of
PCS + 0x000.

On my machine this results in skip_init being evaluated to false, even
though the PHY has been initialized by firmware.

The PCIe link stil works at Gen5 x4 in either case. As far as I can
tell, this is because the current Glymur configurations have
num_resets = 0 and pll_tbls = NULL, which prevents the driver from
resetting the PHY regardless of the value of skip_init,

While I haven't observed any bugs or undefined behavior, I still think
it is work fixing now, since this behavior is not exactly expected.

I have tested the following change locally:

static const unsigned int pciephy_v8_50_regs_layout[QPHY_LAYOUT_SIZE] = {
	[QPHY_PCS_STATUS]		= QPHY_V8_50_PCS_STATUS1,
	[QPHY_PCS_START_CONTROL]	= QPHY_V8_50_PCS_START_CONTROL,
	[QPHY_PCS_POWER_DOWN_CONTROL]	= QPHY_V8_50_PCS_POWER_DOWN_CONTROL,
};

This restore the skip_init behavoir, although it still leaves some
fields in the pciephy_v8_50_regs_layout array at 0.

Regards,
Troels
