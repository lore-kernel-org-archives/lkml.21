Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753028;
	b=OdbBvyUGqyuy/pHQrRjBa3FERZ7wYyH8NxFW67hqNO2ozex7b1GvcWHw02hTkpGhW15b
	 vTANLd/08n5kGZHCEJvP3juAuz6dCxIkh2+QWgz5DqSUsbS7G3awXbrD0E8dcc+qcPcKw
	 U6LjB4zV0/i020IDnzFHqlYbncNokoaiNgYfYLbKscUipz9gEhu3murLqfPvzrZFqpRxi
	 SM1EgKMujAPVUirFzVJT4hXTMqk5x+cOvAHRGOAFTWZkljwcRbvSGuDi7FFOr1j3cUs6M
	 qb5E7FMqyFBuFSSCy63K24TJz9TKEmlvHQ/m738v2YiYZx1dQVtF8elBNRD2E9m+8mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753028;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=l8rKz1UCuENMHbZ04l53om1WoHzRyROeLOfi1qbxbSs=;
	b=5UsR22ey0V9Tlizml2BD/WZ6kKYOAc+uAxRz+rvdtJkqHYOlF99l6BdM+OP7x4s17daJ
	 2NtE6qkiP6TC/T816Wx5joR+elmM369BEA1wHHU2Z962h8osHSUQjqeZW2jJ9W9e/eG68
	 JZuDzlRe0qzCfISqV3iXd6fDvtJXjWTd7x/dpOmarc8LqYkUoRmRXBcJHc5ThzYP2RVW6
	 SOeXJ0wFiZakYEtyB0tpfOi7bif82d7vvn2tkwQ06tfYYqeOUyGpZI7j3yuzzOOiZxI31
	 P6ZQEzHy43J1dY9A2h92gthfOEuyutU4wSDuxUWlEL66wi2zGFiCLPVhQEYDzFWhAHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5BrXUsP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39575606A31A;
	Sun, 20 Dec 2026 07:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q5BrXUsP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2E511F000D9;
	Sun, 20 Dec 2026 07:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797753027;
	bh=l8rKz1UCuENMHbZ04l53om1WoHzRyROeLOfi1qbxbSs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q5BrXUsPvaYBaaRxg5TvZDqv/PNULoJRf6cHkYVxuHmKchzlV1Qi8lCCSUBH2pKN4
	 VS1T66w5ydAIkxkVcaYFX8swdG4nZjkd2jDYEHZw4isJrYzEBne55RRet/wykLHytc
	 38VROn/F+3xQ/iapMiBVeie6Ep+NZzULAdV52pGneG7uyA5zItADZ9241UCM6jiz6o
	 FAIXIhi9LwUs0u1ZWnMEyMqbbb3jqQXRhRnXrHy6XJl6c+1+oy2JSe1nI7okapxRTE
	 H31n0ZgxZK/g/OpdiYTIAakKZlaVsEPwkbtGtHK9KU62icyXecYjRQGaa1uS6aMt2W
	 0ypKDJLmD8XmQ==
Subject: Re: [PATCH net-next v8 2/7] net: phy: mediatek: move MTK GE SoC
 registers define to dedicated header
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, daniel@makrotopia.org, dqfext@gmail.com,
 SkyLake.Huang@mediatek.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, joey@tinyisr.com, naseefkm@gmail.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Sun, 20 Dec 2026 07:50:26 +0000
Message-ID: <179775302631.3147.11572213343308152364@kernel.org>
In-Reply-To: <20261216065812.1788737-3-ansuelsmth@gmail.com>
References: <20261216065812.1788737-3-ansuelsmth@gmail.com>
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

- [Low] The new shared header drivers/net/phy/mediatek/mtk-ge-soc.h
  includes the wrong header.
- [Low] net: phy: mediatek: mtk-ge-soc.h narrows SPDX license from
  GPL-2.0+ to GPL-2.0

--

net: phy: mediatek: move MTK GE SoC registers define to dedicated header

This commit moves the MTK GE SoC register defines and calibration enums
out of mtk-ge-soc.c into a new header, mtk-ge-soc.h. This prepares for
Software Calibration support on the Airoha PHY, which will share the
same defines.

> diff --git a/drivers/net/phy/mediatek/mtk-ge-soc.h b/drivers/net/phy/mediatek/mtk-ge-soc.h
> new file mode 100644
> index 0000000000000..008efd148a2c7
> --- /dev/null
> +++ b/drivers/net/phy/mediatek/mtk-ge-soc.h
> @@ -0,0 +1,357 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +
> +#ifndef _MTK_GE_SOC_H_
> +#define _MTK_GE_SOC_H_
> +
> +#include <linux/bitfield.h>

[Severity: Low]
Is the license change here intentional?

Everything in this new header is moved verbatim out of mtk-ge-soc.c.
That covers the MTK_GPHY_ID_* values, the Token Ring and MDIO_MMD_VEND1
register and mask defines, and the NO_PAIR, calibration_mode, CAL_ITEM
and CAL_MODE enums. mtk-ge-soc.c carries GPL-2.0+ on its first line,
but the new header declares GPL-2.0.

GPL-2.0 is the GPL-2.0-only identifier. As written, this patch narrows
the license of about 340 lines of existing code from GPL-2.0-or-later to
GPL-2.0-only. The commit message doesn't mention it.

This has no runtime effect. Relicensing other contributors' code isn't
something a code-move patch should do silently, though. The later
airoha-ge-soc.c in this series, which will include this header, is also
GPL-2.0+.

Could the header keep the original GPL-2.0+ identifier so the moved
code stays under the license it already had? If the narrowing is
intended, it should be called out and justified in the commit message.

[Severity: Low]
This isn't a bug, but should this header include <linux/bits.h> instead
of, or as well as, <linux/bitfield.h>?

Nothing in mtk-ge-soc.h uses FIELD_PREP(), FIELD_GET() or any other
bitfield.h macro. Every mask in it is built from GENMASK() and BIT(),
and those come from <linux/bits.h>.

<linux/bitfield.h> doesn't pull in bits.h directly. Its own usage example
lists both includes:

include/linux/bitfield.h:
 *  #include <linux/bitfield.h>
 *  #include <linux/bits.h>

The commit message says the header is meant to be shared by multiple
source files. Each of those files would then get GENMASK() and BIT() only
through whatever it included before this header.

The current users include <linux/phy.h> and "mtk.h" first, so this builds
fine today.

> +
> +#define MTK_GPHY_ID_MT7981			0x03a29461
> +#define MTK_GPHY_ID_MT7988			0x03a29481

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216065812.1788737-1-ansuelsmth%40gmail.com
