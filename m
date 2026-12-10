Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899114;
	b=szin+O12qEmOKGRTp/ZsLKcPNLMUK9N1zHaO0DJyifCTsUNF4jZ6RfDU/ACT55wKc57S
	 RB6uq/NvB9pSEqe5wlmRByjeSDVTX0Y2FE1f1pMiqxp3hkmtxra9rFA1tPYMM9cjMI+MW
	 N3K1ARka+D5ROvTpJWKWOQbKcIJPQLxpGZwxbRO3TPiJS0/dWuM3qCo4jxo/SpD5etfxh
	 o1oanoXgFcpvAuYTBYdiXZQB+fzKDdAzHTN89x+dS6Yxg+72vUtfy1OJEodv6D3xtsIKo
	 qly6WhSkivFE8wlHB8Mhnj1QwakgsACTautz9Dx3qvOPh1nVPXnYaLsHF56yKByhHgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899114;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wzw3CNIhkb9z6E8mHWIxmxn5T09oLFdjNWqiivM8t9Y=;
	b=DzYNanh3iBnWgnqnANc41wY5ZCloCZ1qsbRYr9DxFsDUDBCjJkvL/hFJ+N0y35e+Ygf/
	 GTz8Xfm7Yb6xI6Tr+pI06ACNJoZR5Wa7+RH7nRKXVDxIQCC+AEjoGebu69Sd1210r5q9s
	 o1QSvfKXagA8aUA9pswkDohxPTmlcn8HxON7k6WcN9d+ZDL8HEP4jBOY9PB576ipLcCPz
	 GD1Et0MAk10EZyT4Zn4X4Y59XnbqbZrttPCAsUrKbkjcWA+fRWeRDQtXUfciCo990nTtg
	 hwfnKE9EIVmNOd82daEQMx6rea9FbLm97wjGxKjpSg23chjaCr98ybTixTRBYMiHH4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="n/p6fyHo";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D0C606A685;
	Thu, 10 Dec 2026 10:38:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n/p6fyHo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3851F0092B;
	Thu, 10 Dec 2026 10:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796899113;
	bh=Wzw3CNIhkb9z6E8mHWIxmxn5T09oLFdjNWqiivM8t9Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=n/p6fyHonBg4UMm8qCgGbYo2jrnOYjRcUc9OmQAAlll2rkWnYC5olRHPGJGM0y9x4
	 hGf5+/S3nrZzXiMvTxUjGi06CurmuOdFUHorP7tetKjrkZsSeNuE24T2AuMS/XoabU
	 Lp4h/ADsG1jFkxs4VByr1pFv7znpmDt0x0cH5QuFMOsEPZ9s9qSgepPWHixHkDbuLH
	 wma/WXgZ7nDq6+DI9iwRWvncdkzVlMYYKjT6Ax+dEIC5Jax0Wc1h7dNEp89t4oYJZe
	 94fxKEEkbBB20b1Kybh7Nb1rBgXTN+88+vN+v5BpupcFncmrVnrxy116Z1gD1i6/hs
	 rTXam9h3YMi/A==
Date: Thu, 10 Dec 2026 10:38:28 +0000
From: Lee Jones <lee@kernel.org>
To: Lakshay Piplani <lakshay.piplani@nxp.com>
Cc: linux-kernel@vger.kernel.org, linux-i3c@lists.infradead.org,
	alexandre.belloni@bootlin.com, broonie@kernel.org,
	mfd@lists.linux.dev, Frank.Li@nxp.com, lgirdwood@gmail.com,
	vikash.bansal@nxp.com, priyanka.jain@nxp.com,
	aman.kumarpandey@nxp.com
Subject: Re: [PATCH v23 2/5] mfd: p3h2x4x: Add driver for NXP P3H2x4x i3c hub
 and on-die regulator
Message-ID: <20261210103828.GB49569@kernel.org>
References: <20261129090506.101213-1-lakshay.piplani@nxp.com>
 <20261129090506.101213-3-lakshay.piplani@nxp.com>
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
In-Reply-To: <20261129090506.101213-3-lakshay.piplani@nxp.com>

On Sun, 29 Nov 2026, Lakshay Piplani wrote:

> From: Aman Kumar Pandey <aman.kumarpandey@nxp.com>
> 
> Add core MFD support for the NXP P3H2x4x (P3H2440/P3H2441/P3H2840/P3H2841)
> family of multiport I3C hub devices. These devices connect to a host via
> I3C/I2C/SMBus and expose multiple downstream target ports.
> 
> All variants share the same register interface. Read the implemented
> target-port count from DEV_CAPAB, so no per-compatible driver data is
> required.
> 
> Signed-off-by: Aman Kumar Pandey <aman.kumarpandey@nxp.com>
> Signed-off-by: Vikash Bansal <vikash.bansal@nxp.com>
> Signed-off-by: Lakshay Piplani <lakshay.piplani@nxp.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> 
> ---
> Changes in v23:
>  - Rebase onto v7.4-rc4.

This has probably gone on long enough, so I'm going to apply this.

However, I would like you to follow-up with the following changes please:

> Changes in v22:
>  - Factor common I2C and I3C MFD probe initialization into
>    p3h2x4x_probe(), removing duplicated initialization logic.
>  - Keep transport-specific device validation and regmap initialization in
>    the respective probe functions.
>  - Use dev_set_drvdata() in the shared probe path to publish the common
>    MFD device state.
>  - Rename the I2C device ID from "nxp-i3c-hub" to "p3h2x4x" for
>    device-specific naming.
> 
> Changes in v21:
>  - Rebased onto v7.4-rc2; no functional changes
> 
> Changes in v20:
>  - No change
> 
> Changes in v19:
>  - Retain only nxp,p3h2840 in the OF match table because the other
>    variants use it as their fallback compatible
> 
> Changes in v18:
>  - Rebased onto v7.3-rc1; no intended driver behaviour changes
> 
> Changes in v17:
>  - No change
> 
> Changes in v16:
>  - Use a named initializer for struct i2c_device_id
>   ({ .name = "nxp-i3c-hub" })
>  - Keep the shared header in include/linux/mfd/ (struct p3h2x4x is shared by
>    the mfd parent and its regulator/i3c-hub children). The i3c_hub_priv
>    back-pointer is retained for IBI routing, with documented publish/clear
>    ordering
> 
> Changes in v15:
>  - Read the device capability register to determine whether the device has
>    four or eight target ports
>  - Store the detected target-port count in the shared MFD data
>  - Add OF match entries for all P3H2440, P3H2441, P3H2840 and P3H2841
>    variants
>  - Add a shared hub-context pointer for use by the IBI handler without
>    overwriting the MFD parent's driver data
> 
> Changes in v14:
>  - Clean up MFD driver comments, formatting, variable names and author
>    information
>  - Define and document the I3C hub DCR value in hexadecimal form
>  - Use direct regmap bit-width values instead of local macros
>  - Add a shared protected_reg_lock for protected register accesses across
>    P3H2X4X child drivers
> 
> Changes in v13:
>  - Use i3c_device helpers (i3cdev_to_dev()) instead of direct struct access
>    to maintain API abstraction
>  - Avoid including internal I3C headers and use public device headers instead
>  - Ensure proper device matching by relying on manufacturer ID checks in probe
> 
> Changes in v12:
>  - No change, added Reviewed-By tag
> 
> Changes in v11:
>  - Use MFD_CELL_NAME() for child device registration
>  - Rename local variables for consistency
>  - Rename driver names to follow subsystem conventions:
>    - Use '-' instead of '_' in driver names
>    - Drop the "_drv" suffix from driver names
> 
> Changes in v10:
>  - Drop redundant is_p3h2x4x_in_i3c flag
> 
> Changes in v9:
>  - Renamed macros to follow consistent uppercase naming conventions
>  - Made REGMAP selects in the P3H2X4X MFD Kconfig conditional,
>    to avoid I3C/I2C dependency issues
> 
> Changes in v8:
>  - No change
> 
> Changes in v7:
>  - Use new config I3C_OR_I2C
> 
> Changes in v6:
>  - No change
> 
> Changes in v5:
>  - Corrected the ordering in the Makefile and Kconfig for MFD_P3H2X4X
>  - Updated dev_err_probe() for regmap_init failure.
>  - Updated module description
> 
> Changes in v4:
>  - Split the driver into three separate patches(mfd, regulator and I3C hub)
>  - Added support for NXP P3H2x4x MFD functionality
> ---
> ---
>  MAINTAINERS                 |   2 +
>  drivers/mfd/Kconfig         |  13 +++
>  drivers/mfd/Makefile        |   1 +
>  drivers/mfd/p3h2840.c       | 156 ++++++++++++++++++++++++++++++++++++
>  include/linux/i3c/device.h  |   2 +
>  include/linux/mfd/p3h2840.h |  41 ++++++++++
>  6 files changed, 215 insertions(+)
>  create mode 100644 drivers/mfd/p3h2840.c
>  create mode 100644 include/linux/mfd/p3h2840.h
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 44540a1eb2b8..39a773e392f9 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -20330,6 +20330,8 @@ L:	linux-kernel@vger.kernel.org
>  L:	linux-i3c@lists.infradead.org
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/i3c/nxp,p3h2840.yaml
> +F:	drivers/mfd/p3h2840.c
> +F:	include/linux/mfd/p3h2840.h
>  
>  NXP PF5300/PF5301/PF5302 PMIC REGULATOR DEVICE DRIVER
>  M:	Woodrow Douglass <wdouglass@carnegierobotics.com>
> diff --git a/drivers/mfd/Kconfig b/drivers/mfd/Kconfig
> index 87ed55c155f0..680d81a0e572 100644
> --- a/drivers/mfd/Kconfig
> +++ b/drivers/mfd/Kconfig
> @@ -631,6 +631,19 @@ config MFD_MX25_TSADC
>  	  i.MX25 processors. They consist of a conversion queue for general
>  	  purpose ADC and a queue for Touchscreens.
>  
> +config MFD_P3H2X4X
> +	tristate "NXP P3H2X4X I3C Hub Device"
> +	depends on I3C_OR_I2C
> +	select MFD_CORE
> +	select REGMAP_I3C if I3C
> +	select REGMAP_I2C if I2C
> +	help
> +	  Enable Support for NXP P3H244x/P3H284x I3C HUB device using I3C/I2C
> +	  communication interface.
> +
> +	  This driver provides support for I3C hub and regulator, each subdriver
> +	  can be enabled independently depending on the required functionality.
> +
>  config MFD_PF1550
>  	tristate "NXP PF1550 PMIC Support"
>  	depends on I2C=y && OF
> diff --git a/drivers/mfd/Makefile b/drivers/mfd/Makefile
> index f8101d2a9ce9..f3780584e97e 100644
> --- a/drivers/mfd/Makefile
> +++ b/drivers/mfd/Makefile
> @@ -122,6 +122,7 @@ obj-$(CONFIG_MFD_MC13XXX)	+= mc13xxx-core.o
>  obj-$(CONFIG_MFD_MC13XXX_SPI)	+= mc13xxx-spi.o
>  obj-$(CONFIG_MFD_MC13XXX_I2C)	+= mc13xxx-i2c.o
>  
> +obj-$(CONFIG_MFD_P3H2X4X)	+= p3h2840.o
>  obj-$(CONFIG_MFD_PF1550)	+= pf1550.o
>  
>  obj-$(CONFIG_MFD_NCT6694)	+= nct6694.o
> diff --git a/drivers/mfd/p3h2840.c b/drivers/mfd/p3h2840.c
> new file mode 100644
> index 000000000000..54eb078a3906
> --- /dev/null
> +++ b/drivers/mfd/p3h2840.c
> @@ -0,0 +1,156 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Copyright 2025-2026 NXP
> + *
> + * Authors:
> + *	Aman Kumar Pandey <aman.kumarpandey@nxp.com>
> + *	Vikash Bansal <vikash.bansal@nxp.com>
> + *	Lakshay Piplani <lakshay.piplani@nxp.com>
> + *
> + * NXP P3H2x4x multi-port I3C hub.
> + */
> +#include <linux/i2c.h>
> +#include <linux/i3c/device.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mfd/p3h2840.h>
> +#include <linux/regmap.h>
> +
> +static const struct mfd_cell p3h2x4x_devs[] = {
> +	MFD_CELL_NAME("p3h2x4x-regulator"),
> +	MFD_CELL_NAME("p3h2x4x-i3c-hub"),
> +};
> +
> +static const struct regmap_config p3h2x4x_regmap_config = {
> +	.reg_bits = 8,
> +	.val_bits = 8,
> +	.max_register = 0xFF,
> +};
> +
> +/* Read port count from the device capability register (4- or 8-port variant). */
> +static int p3h2x4x_read_num_target_ports(struct device *dev,
> +					 struct p3h2x4x *ddata)
> +{
> +	unsigned int val;
> +	int ret;
> +
> +	ret = regmap_read(ddata->regmap, P3H2X4X_DEV_CAPAB, &val);
> +	if (ret)
> +		return dev_err_probe(dev, ret,
> +				     "Failed to read device capability\n");

Unwrap this and everywhere you can fit in to 100-chars.

> +	ddata->num_target_ports = (val & P3H2X4X_TARGET_PORT_COUNT) ?
> +		P3H2X4X_TARGET_PORTS_8 : P3H2X4X_TARGET_PORTS_4;

Line this up with the (

> +	return 0;
> +}
> +
> +/*
> + * Shared probe path for both transports. The bus-specific probe functions
> + * validate the device and initialize the regmap, then hand over here.
> + */
> +static int p3h2x4x_probe(struct device *dev, struct regmap *regmap,
> +			 struct i3c_device *i3cdev)
> +{
> +	struct p3h2x4x *ddata;
> +	int ret;
> +
> +	ddata = devm_kzalloc(dev, sizeof(*ddata), GFP_KERNEL);
> +	if (!ddata)
> +		return -ENOMEM;
> +
> +	ret = devm_mutex_init(dev, &ddata->protected_reg_lock);
> +	if (ret)
> +		return ret;
> +
> +	ddata->regmap = regmap;
> +	/* The hub child driver retrieves information from i3cdev. */

This is expected of dddata - you can drop this comment.

> +	ddata->i3cdev = i3cdev;
> +
> +	ret = p3h2x4x_read_num_target_ports(dev, ddata);
> +	if (ret)
> +		return ret;
> +
> +	/* Child drivers fetch the shared state from their parent. */

As above.

> +	dev_set_drvdata(dev, ddata);
> +
> +	ret = devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO,
> +				   p3h2x4x_devs, ARRAY_SIZE(p3h2x4x_devs),
> +				   NULL, 0, NULL);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "Failed to add sub devices\n");
> +
> +	return 0;
> +}
> +
> +static int p3h2x4x_device_probe_i3c(struct i3c_device *i3cdev)
> +{
> +	struct device *dev = i3cdev_to_dev(i3cdev);
> +	struct i3c_device_info devinfo;
> +	struct regmap *regmap;
> +
> +	i3c_device_get_info(i3cdev, &devinfo);
> +	if (I3C_PID_MANUF_ID(devinfo.pid) != I3C_MANUF_ID_NXP)
> +		return -ENODEV;
> +
> +	regmap = devm_regmap_init_i3c(i3cdev, &p3h2x4x_regmap_config);
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap),
> +				     "Failed to register HUB regmap\n");
> +
> +	return p3h2x4x_probe(dev, regmap, i3cdev);
> +}
> +
> +static int p3h2x4x_device_probe_i2c(struct i2c_client *client)
> +{
> +	struct device *dev = &client->dev;
> +	struct regmap *regmap;
> +
> +	regmap = devm_regmap_init_i2c(client, &p3h2x4x_regmap_config);
> +	if (IS_ERR(regmap))
> +		return dev_err_probe(dev, PTR_ERR(regmap),
> +				     "Failed to register HUB regmap\n");
> +
> +	return p3h2x4x_probe(dev, regmap, NULL);
> +}
> +
> +static const struct i3c_device_id p3h2x4x_i3c_ids[] = {
> +	I3C_CLASS(I3C_DCR_HUB, NULL),
> +	{ /* sentinel */ },
> +};
> +MODULE_DEVICE_TABLE(i3c, p3h2x4x_i3c_ids);
> +
> +static const struct i2c_device_id p3h2x4x_i2c_id_table[] = {
> +	{ .name = "p3h2x4x" },
> +	{ /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(i2c, p3h2x4x_i2c_id_table);
> +
> +static const struct of_device_id p3h2x4x_i2c_of_match[] = {
> +	{ .compatible = "nxp,p3h2840", },
> +	{ /* sentinel */ }
> +};
> +MODULE_DEVICE_TABLE(of, p3h2x4x_i2c_of_match);

Move this match table so it's above p3h2x4x_i2c.

> +static struct i3c_driver p3h2x4x_i3c = {
> +	.driver = {
> +		.name = "p3h2x4x-i3c",
> +	},
> +	.probe = p3h2x4x_device_probe_i3c,
> +	.id_table = p3h2x4x_i3c_ids,
> +};
> +
> +static struct i2c_driver p3h2x4x_i2c = {
> +	.driver = {
> +		.name = "p3h2x4x-i2c",
> +		.of_match_table = p3h2x4x_i2c_of_match,
> +	},
> +	.probe = p3h2x4x_device_probe_i2c,
> +	.id_table = p3h2x4x_i2c_id_table,
> +};
> +module_i3c_i2c_driver(p3h2x4x_i3c, &p3h2x4x_i2c);
> +
> +MODULE_AUTHOR("Aman Kumar Pandey <aman.kumarpandey@nxp.com>");
> +MODULE_AUTHOR("Vikash Bansal <vikash.bansal@nxp.com>");
> +MODULE_AUTHOR("Lakshay Piplani <lakshay.piplani@nxp.com>");
> +MODULE_DESCRIPTION("NXP P3H2X4X I3C HUB multi function driver");
> +MODULE_LICENSE("GPL");
> diff --git a/include/linux/i3c/device.h b/include/linux/i3c/device.h
> index e30ea2cb13cb..24b8819db6ef 100644
> --- a/include/linux/i3c/device.h
> +++ b/include/linux/i3c/device.h
> @@ -86,9 +86,11 @@ struct i3c_xfer {
>  /**
>   * enum i3c_dcr - I3C DCR values
>   * @I3C_DCR_GENERIC_DEVICE: generic I3C device
> + * @I3C_DCR_HUB: I3C hub device
>   */
>  enum i3c_dcr {
>  	I3C_DCR_GENERIC_DEVICE = 0,
> +	I3C_DCR_HUB = 0xC2,
>  };
>  
>  #define I3C_PID_MANUF_ID(pid)		(((pid) & GENMASK_ULL(47, 33)) >> 33)
> diff --git a/include/linux/mfd/p3h2840.h b/include/linux/mfd/p3h2840.h
> new file mode 100644
> index 000000000000..eb4792de5440
> --- /dev/null
> +++ b/include/linux/mfd/p3h2840.h
> @@ -0,0 +1,41 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +/*
> + * Copyright 2025-2026 NXP
> + */
> +
> +#ifndef _LINUX_MFD_P3H2840_H
> +#define _LINUX_MFD_P3H2840_H
> +
> +#include <linux/bits.h>
> +#include <linux/mutex.h>
> +#include <linux/types.h>
> +
> +/* Device Information Registers */
> +#define P3H2X4X_DEV_CAPAB					0x0a
> +#define P3H2X4X_TARGET_PORT_COUNT				BIT(3)
> +
> +/* Downstream target port counts per variant. */
> +#define P3H2X4X_TARGET_PORTS_4					4
> +#define P3H2X4X_TARGET_PORTS_8					8
> +
> +/* Device Configuration Registers */
> +#define P3H2X4X_DEV_REG_PROTECTION_CODE				0x10
> +#define P3H2X4X_REGISTERS_LOCK_CODE				0x00
> +#define P3H2X4X_REGISTERS_UNLOCK_CODE				0x69
> +#define P3H2X4X_CP1_REGISTERS_UNLOCK_CODE			0x6a
> +
> +#define I3C_MANUF_ID_NXP					0x011b
> +
> +struct p3h2x4x_i3c_hub_dev;
> +
> +struct p3h2x4x {
> +	struct i3c_device *i3cdev;
> +	struct regmap *regmap;
> +	/* Number of downstream target ports (4 or 8). */
> +	u8 num_target_ports;
> +	/* Serializes protected register unlock/lock sequences across MFD children. */
> +	struct mutex protected_reg_lock;
> +	/* Hub context for the IBI handler to reach hub state via the parent i3cdev. */
> +	struct p3h2x4x_i3c_hub_dev *i3c_hub_priv;
> +};
> +#endif /* _LINUX_MFD_P3H2840_H */
> -- 
> 2.25.1
> 

-- 
Lee Jones
