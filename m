Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263158;
	b=Y5GJ9V0bxSODzEqAPsAnLZ+XIHxicimcEezDsxrs1i6yHDmH2E2xWVj8oWE36qlXGEwQ
	 IRRSK+O8iKxA4emkSGmSyRskLKkLKurwVCH3Chf35zMwAQhqu+0iD63DmVVjy3nfqmdPF
	 Z63/0UkIlc7KgKaSlwANvIEj/CkupAjOE2IoB4rT3ECnIUYasP9fp2TATZLA8wTMBwLr0
	 PVkR0dDP6SrQ4E9e58yvJ2XgarUUNUKvWhLaHQy4lvqsZDKPqpFoR3YmHaRheI4/t0xRO
	 /jwpv15h+0fUC3g2AP5FqdIC60F73RyAdYrGjV5hmsYGmdPRO77rmwW1+YBXpSJy95A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263158;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:Sender:Date:X-OQ-MSGID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OxWiaLJxgPGkjIy8dRzrCHyCX/gYvqMPzuT/Ixxu2/0=;
	b=BpQxa+zkZ4Ko3ohCzXVdm+hOwcjOcfPH9VDYsDdU9QgoKIvD5dxEo/47EeZftlbaY7OZ
	 p2LefuJ39vrOBhpG+s6bYKSzmMoy0FddBqicrjbvMWuypWXT5Ff9OP1/RyfFl5K5o9Pgu
	 7UNybatPR63uduxb1CEnCHevr9rJrsrV48IqdGmbS0fKruBjzO5pIX7y5NFzrgddie6x+
	 7G3SdM3ErIWi13M4v+5IBPRkUFzZlovGIYDCxfRk4FUbiBvbqerhLM8nukoDOZzwJf1vU
	 ET6Hu6WKGscG7RLouzz2Dekz1PhPKbI8knZhtLz1xBcEOv99dSgzKMoPCLhjbHC+YVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vip.qq.com;
	spf=pass smtp.mailfrom=vip.qq.com;
	dkim=pass header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=QiKzQd88;
	arc=none smtp.remote-ip=43.163.128.49
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D9A606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 05:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vip.qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=QiKzQd88
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798263146;
	bh=OxWiaLJxgPGkjIy8dRzrCHyCX/gYvqMPzuT/Ixxu2/0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=QiKzQd88a35lbjpTOTJ5eYmVd03AKGF4CTOjGmaUJkAatc146SEnHX6kdH5SQ0Tjh
	 4CepKLA3abA4DfdQLHYlnJi1eDSEnyTgNv+EM1xfIzW6H2Rwcj850dmjs8Fms3BDdf
	 qY+AmEXKoci4a2mSU4KnCB+An+yXA4JRuXGpB9BA=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 818A582B; Sat, 26 Dec 2026 13:32:24 +0800
X-QQ-mid: xmsmtpt1798263144tlhnf5rxw
Message-ID: <tencent_C5B28AC4048E1A843560193A07E6CB5C0009@qq.com>
X-QQ-XMAILINFO: NGZp1yYNf7Y+SCXf9ZDjb50/20KtKoQPLhOUW7GYVrOp1Y7G38ab6jjyH8sIvE
	 F7psbu46rg3LNLWDZy70ZXH0cBLb89nMMnoyJRZS2JadXjW5/ER3WDQ6i4m5DiiyWU9zgUwtKe61
	 7FLEQk9ae5ccIrKiVsJLeOVSV9ydkzn9HWUl/biL/s7CjczFuevCpvaF8oOcg9ChZbRCPxENuFUR
	 xGHzG1s3gWA06J7CLFSVn7aV41bo3+7ZoTZjcgo/KePzSU/VJqprf7q/enZX8xQTOyGYRE++u8Gb
	 q5+GL5BVCKnXnLl+zJ4J6Pt83REu1rVSOVIYUQFCdlIX7lAgGrKOua9fjYVuFpdFGlOKP9JwF+Xv
	 Crhp0TbqCIvyt4x+VXzWqqUGCqa5nTe/qP2DH1exlsRORr/iErZ/qSiMwMM48IC6grklJAGjLX8P
	 r6E4LkQahz9NC/z2wZwKpjQqMBJa8tb6QH809v0ReC3HwGXuHzVH1MX2SF9zF/vgeUDXNY71lBru
	 WqjiuaGRputhmVuTeUZ6gXfy8CWlcRGChthHKBrevelOLtSGfFpI77SnO8PxHB0VWGQluKPtnl4c
	 8zbirwjidLFxuHA7RD84wV5fsuSuI0Gab96UG8b1CxZUseHGJo6+PChdhTgvlNSANGJOWyYjR98/
	 fX77UyayrvqPMknHjvcS+Rc82VnMIUjqSdkAncWB6UCANn+Rzv9e7tw2D+VwIQFOmH5rzasbJ5Rs
	 t3TC3UipNMepXcDt9V6S6xjnclHmoO+C0Tnc9BalO276tQCSdgQgaWoAvEhN5KtQ/eENcY6VmTj+
	 WMnDp0Uw6uGL5gIrDiR0VqDAbd3EnLLKHKJanz7hPUSQl7EIGFFLvCjNw9ygio7e4DT+cSx9SUU8
	 E5Pmmm+ZSRQa5XD1Z6NpHhjxUQSgWotjDZD02ITyCRBKUI4lT6qz7FkUI72YDNB/Y0k3KgF6m8lj
	 tHEmaQmxCi+/w5aC+l1tZiriMx2RIwsw9FS8eSsxaAAe0GPWSueSdDbrYALEWh01dT1/Vj5pDRTT
	 0nEtqpNw+EpzJYP7pvwaP0MBbrPv+2EXoS4tEZg3P9Pin0MVe6zdYiaX//5RZoOx70wnT9mg==
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
Sender: pnut@vip.qq.com
Date: Sat, 26 Dec 2026 13:32:24 +0800
X-OQ-MSGID: <40e203681ac719632a4606a422daa6f4@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Alexey Charkov <alchark@flipper.net>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>, Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, Shengfei Xu <xsf@rock-chips.com>, Heiko Stuebner <heiko@sntech.de>, linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806 LDOs
In-Reply-To: <CAKTNdwFirR5pg5RkJaEw48GWRxaSBZ6HaknD2jBW2UkpMTdtmw@mail.gmail.com>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com> <ay8B7eWYmNs_wHuF@saturn> <CAKTNdwFirR5pg5RkJaEw48GWRxaSBZ6HaknD2jBW2UkpMTdtmw@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Sat, Dec 26, 2026 at 08:39:31AM +0400, Alexey Charkov wrote:
> Agreed: before the affected boards get fixed, applying this change
> would make them unusable, so my series (or some variant of it) must
> land first, and backporting should probably be skipped (the
> alternative is trying to make sure that DT and three different
> subsystem changes land as one block, which is fragile)

Hi Alexey,

Agreed completely -- let's hold the RK806 fix until your RK3576 HDMI
supplies series lands, and drop Cc: stable@vger.kernel.org.

> FWIW, this PMIC fix is exactly what I did locally, but note that more
> rk8xx variants are affected the same way, not only rk806.

Thanks for the pointer. I audited all 8 variants in
drivers/regulator/rk808-regulator.c and found two more affected:

- RK816 (4/10 rails, Fixes: 5eb068da74a0): all 4 DCDCs
  (rk816_buck1_2_ops_ranges, rk816_buck4_ops_ranges, and dcdc3) use
  regulator_is_enabled_regmap() on volatile write-masked
  RK816_DCDC_EN_REG1. Note that dcdc3 currently shares rk808_switch_ops
  with non-write-masked RK808/RK818 switches, so it needs a dedicated
  rk816_switch_ops (which can also wire rk816_set_suspend_{enable,
  disable} using the already-defined rk816_suspend_bits[RK816_ID_DCDC3]
  instead of rk808_set_suspend_*).

- RK801 (7/7 rails, Fixes: 3e10bbd9c8a6): rk801_buck_ops,
  rk801_reg_ops, and rk801_switch_ops all use
  regulator_is_enabled_regmap() with ENABLE_MASK() on
  RK801_POWER_EN0_REG / RK801_POWER_EN1_REG.

(RK809/RK817 already use rk8xx_is_enabled_wmsk_regmap() everywhere;
RK808/RK818 are non-write-masked and RK805 uses single-bit enable_mask
with enable_val = 0, so they are unaffected for is_enabled. Separately,
drivers/mfd/rk8xx-i2c.c also omits RK801_POWER_EN0/1 and
RK816_LDO_EN_REG1/2 from volatile_reg.)

I only have RK806 hardware for testing (no RK801/RK816 boards), though
neither RK801 nor RK816 currently has any in-tree DT users. Mark and
Alexey, how would you prefer to proceed:

1. Send RK801 and RK816 as separate compile-tested-only patches now
   (or let Alexey send them if already queued), and resend RK806 v2
   (without Cc: stable, with Sebastian's Reviewed-by) once the RK3576
   HDMI supplies series is merged; or
2. Hold everything and send a 3-patch series once the RK3576 series
   lands?

Best regards,
Ruiqi

