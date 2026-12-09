Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=156.67.10.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856735;
	b=TBVarCNwCL0wWWXjbs2wxOryxI2wnUsXWwVMemGtJuW32ci/S4PDwo5naYF0kURATqlK
	 Cq1pY51MxuvEDtpYdI/2zcXXOOYLJLR0scaluxCPY0LH0dktSXlmbKJEUWv4hHf6VK/S9
	 NPATAY0MpXPOe1xz05lLj45MZheZh6TvesyrJyUloCFZlZsy25p4a13625HuVcLNQBozw
	 +9lOXZUEK05mIgLjZaWp7CxjcA/MaEHmIRTBeftarqXAulwPec6MRB9b5kvB0k00JDbLn
	 XHXS96bwl+55oJlauic+Hnt13fNAmOKWQESXD8cM5UD1MyZ/O7X2wMw9JDrPcrYrgXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856735;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=GkFJwRlcvOgI2x2K0blSh16GP5mpmE6Z7zB5yxZ78iM=;
	b=FrV5kPwOdaqezHOuBc4dQVTDtN6KH1t+taBT/UmZdzS0OJbExtSUTbDCDShVbNi+2FOD
	 +kLIXlglCpOi5b9f/AveG5jfRdOyE3/mAQ8c6Ueb75gKHXmGxHLPEhAE5LmSpEjzjhMWK
	 oNYXlGLJ8M0JjUyHhLr8FcxJ+O7e66nvo1JHNTfysZkeOUG1pQnY3TnV40hYSNLbj/VZj
	 tSwX/G5pNhHl0igJzDwiGiZNhIH1ZphdvLTc+ZUJSYxxcHsS6ivJb78ozghdmMK90a8Nv
	 IgFXnFCjlH4BoR32CVm7DB299GiMS4sDSptteV1r54i9ppMrE/N9EF690KHjv+jW0aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunn.ch;
	spf=pass smtp.mailfrom=lunn.ch;
	dkim=pass header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vFUWOiaR;
	arc=none smtp.remote-ip=156.67.10.101
Received: from vps0.lunn.ch (vps0.lunn.ch [156.67.10.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12AA606A31A;
	Wed,  9 Dec 2026 22:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A12AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lunn.ch
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lunn.ch
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lunn.ch header.i=@lunn.ch header.a=rsa-sha256 header.s=20171124 header.b=vFUWOiaR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=lunn.ch;
	s=20171124; h=In-Reply-To:Content-Disposition:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:From:Sender:Reply-To:Subject:
	Date:Message-ID:To:Cc:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Content-Disposition:In-Reply-To:References;
	bh=GkFJwRlcvOgI2x2K0blSh16GP5mpmE6Z7zB5yxZ78iM=; b=vFUWOiaR3LbHLOarilzX6DAbMn
	6BRG7xMJ992uQFNcbsY1YTf8ecOpk214w6XekS3ikR6DFCOibrWzymJm4QzZ+Udt0oGdeHOBeuqp/
	orrmTQCPGC1oAIziX9fNNuoWusMPJu2e/rvTdaagBVZjAf5nrGJ2buUgRO+g6OGkR4A8=;
Received: from andrew by vps0.lunn.ch with local (Exim 4.94.2)
	(envelope-from <andrew@lunn.ch>)
	id 1xbQW6-004EHo-D1; Wed, 09 Dec 2026 23:52:06 +0100
Date: Wed, 9 Dec 2026 23:52:06 +0100
From: Andrew Lunn <andrew@lunn.ch>
To: filipp.dunsky@gmail.com
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Willem de Bruijn <willemb@google.com>, netdev@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v8 2/3] net: mdio: Add Cortina CS7542 bus
 controller
Message-ID: <09627779-b27f-40e1-b93a-6092d267e3ab@lunn.ch>
References: <20261209-b4-cs7542-mdio-v8-0-d94db449281a@gmail.com>
 <20261209-b4-cs7542-mdio-v8-2-d94db449281a@gmail.com>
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
In-Reply-To: <20261209-b4-cs7542-mdio-v8-2-d94db449281a@gmail.com>

On Wed, Dec 09, 2026 at 09:56:41PM +0300, Fil Dunsky via B4 Relay wrote:
> From: Fil Dunsky <filipp.dunsky@gmail.com>
> 
> Register a Clause 22 MDIO bus driven by an APB input clock. Set MDC
> from clock-frequency if present and otherwise keep a valid divider from
> firmware. Use a frame-dependent timeout for slow MDC rates.
> 
> Reject firmware auto-poll before writing registers. On Almond+ an
> active auto-poll engine stalls subsequent manual transfers, even after
> disabling its slot maps. Pair DONE with its request and read the
> result before acknowledging completion. Drain a pending command at
> system suspend and restore the manual mode and divider on resume.
> 
> Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
> ---
>  drivers/net/mdio/Kconfig       |  12 +++
>  drivers/net/mdio/Makefile      |   1 +
>  drivers/net/mdio/mdio-cs75xx.c | 230 +++++++++++++++++++++++++++++++++++++++++
>  3 files changed, 243 insertions(+)
> 
> diff --git a/drivers/net/mdio/Kconfig b/drivers/net/mdio/Kconfig
> index 6f272fae4bb5..3fd35d6be760 100644
> --- a/drivers/net/mdio/Kconfig
> +++ b/drivers/net/mdio/Kconfig
> @@ -87,6 +87,18 @@ config MDIO_BCM_UNIMAC
>  config MDIO_CAVIUM
>  	tristate
>  
> +config MDIO_CS75XX
> +	tristate "Cortina Systems CS7542 MDIO controller"
> +	depends on OF_MDIO && HAS_IOMEM
> +	help
> +	  Support Clause 22 PHY register access through the CS7542 MDIO
> +	  controller, retaining the prescaler configured by platform firmware.
> +	  Transactions use bounded polling.
> +	  Device Tree describes the PHYs sharing this management bus.
> +
> +	  To compile this driver as a module, choose M here: the module
> +	  will be called mdio-cs75xx.
> +
>  config MDIO_GPIO
>  	tristate "GPIO lib-based bitbanged MDIO buses"
>  	depends on MDIO_BITBANG
> diff --git a/drivers/net/mdio/Makefile b/drivers/net/mdio/Makefile
> index e02c66a02545..3680c781c806 100644
> --- a/drivers/net/mdio/Makefile
> +++ b/drivers/net/mdio/Makefile
> @@ -11,6 +11,7 @@ obj-$(CONFIG_MDIO_BCM_IPROC)		+= mdio-bcm-iproc.o
>  obj-$(CONFIG_MDIO_BCM_UNIMAC)		+= mdio-bcm-unimac.o
>  obj-$(CONFIG_MDIO_BITBANG)		+= mdio-bitbang.o
>  obj-$(CONFIG_MDIO_CAVIUM)		+= mdio-cavium.o
> +obj-$(CONFIG_MDIO_CS75XX)		+= mdio-cs75xx.o
>  obj-$(CONFIG_MDIO_GPIO)			+= mdio-gpio.o
>  obj-$(CONFIG_MDIO_I2C)			+= mdio-i2c.o
>  obj-$(CONFIG_MDIO_IPQ4019)		+= mdio-ipq4019.o
> diff --git a/drivers/net/mdio/mdio-cs75xx.c b/drivers/net/mdio/mdio-cs75xx.c
> new file mode 100644
> index 000000000000..68bd0b436df5
> --- /dev/null
> +++ b/drivers/net/mdio/mdio-cs75xx.c
> @@ -0,0 +1,230 @@
> +// SPDX-License-Identifier: GPL-2.0
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/clk.h>
> +#include <linux/delay.h>
> +#include <linux/io.h>
> +#include <linux/iopoll.h>
> +#include <linux/math64.h>
> +#include <linux/module.h>
> +#include <linux/of.h>
> +#include <linux/of_mdio.h>
> +#include <linux/phy.h>
> +#include <linux/platform_device.h>
> +#include <linux/pm.h>
> +#include <linux/property.h>
> +
> +#define PER_MDIO_CFG			0x00
> +#define   MDIO_CFG_MANUAL		BIT(0)
> +#define   MDIO_CFG_DIVIDER		GENMASK(31, 16)
> +#define PER_MDIO_ADDR			0x04
> +#define   MDIO_ADDR_PHY			GENMASK(4, 0)
> +#define   MDIO_ADDR_REG			GENMASK(12, 8)
> +#define   MDIO_ADDR_READ		BIT(15)
> +#define PER_MDIO_WRDATA			0x08
> +#define PER_MDIO_RDDATA			0x0c
> +#define PER_MDIO_CTRL			0x10
> +#define   MDIO_CTRL_DONE		BIT(0)
> +#define   MDIO_CTRL_START		BIT(7)
> +
> +#define CS75XX_MDIO_POLL_US		20
> +#define CS75XX_MDIO_TIMEOUT_US		10000
> +#define CS75XX_MDIO_DEFAULT_HZ		2500000
> +#define CS75XX_MDIO_FRAME_CYCLES		80
> +
> +struct cs75xx_mdio {
> +	void __iomem *base;
> +	unsigned long apb_rate;
> +	unsigned int timeout_us;
> +	u16 divider;
> +	bool pending;

Why did pending come back?

> +static int cs75xx_mdio_wait(struct cs75xx_mdio *priv)
> +{
> +	u32 val;
> +
> +	return readl_poll_timeout(priv->base + PER_MDIO_CTRL, val,
> +				  val & MDIO_CTRL_DONE, CS75XX_MDIO_POLL_US,
> +				  priv->timeout_us);
> +}

If this fails, the hardware is dead. You expect every following
operation to also fail. There is no recovery.

> +static int cs75xx_mdio_xfer(struct mii_bus *bus, u32 addr, u16 data)
> +{
> +	struct cs75xx_mdio *priv = bus->priv;
> +	int ret;
> +
> +	/* Discard any late completion before changing the command. */
> +	ret = cs75xx_mdio_drain(priv);
> +	if (ret)
> +		return ret;

Can there legitimately be a late completion?

	Andrew
