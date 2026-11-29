Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795970331;
	b=LDq06CUDW3IfirqthoJG6swuCTj4SEeP4Tsu2G5w7QxJekf4FZWTYbyeChF6IvBusXLT
	 3ZaznPJvWNO1d4x4R2nNVr60RAYAkJCslKju7QiLSWV+BWfw5BwKmzce7BHs3lCcy1GSN
	 vRAAiRnzTOtiSUDs9rdoWHt/JYWT99b83kD40ZUxd6Zx/z/NXAOar0QJYq1f4etDsnP1L
	 zWhzdJGPTRG06wfNx8UzEzQP7hzmSuxKkUOjCXKIWsW67n5xh/97nEKm8tqM6e+alMS8o
	 bYlHFuWYprxVoMIzt+Mv0tQTDE7Ks4UOYFaZqx7dctT2mJUdlAyGIKDJN5Ard0A3fgQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795970331;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1QUhbbB8591E41lg61yFW7UN4NrkYwg4kMNaauEa2hc=;
	b=fXYOeBbh9gJJbU9zAdbpIgYjpv+Kc5RMHhSI50QghC436YeGO/fCahKdFwwsyV+/AMl2
	 NaZtXnS9NvkUpmQg8dZX2Ds02GNKyCePdSBgHriZE9Tfd4vqX94b0QxFnSFaLWj6TBnRw
	 PAxmBDRIB7wVLUMa/sCwWZ5A1EvyhGHz44RH+xhJQcLtqGzVFX6xZDKVpQa4Flml2EG9d
	 z891YxbDP4fCmu8CQBEABbUeg7k3QeJMj8rGkTb2ohvYjlsVt9dXCDyncYMS3gWU0QSe8
	 ODr9XfjmRwSUatrgbV2ABFaRIhlp9xRc+SX/sxTN5jMxQdoVi9GksrrjwQB7VBapYSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNSIYNJ8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6706F606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:38:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6706F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mNSIYNJ8
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38644aedba1so16060225eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 08:38:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795970329; cv=none;
        d=google.com; s=arc-20260327;
        b=FQYbO8tDuE74CmL6Oj0i40HoP7sZEEck4VPjUMSYBNmlgRa5mVMzXidrJu/Ypsx74Q
         f3ml9y8q1KVzSYMCOgC2mWV2iH/X1F+FmqdxDUVa/xaXujI3pyY7Rm/R/XF/eibB5L+C
         u0AkY0NdkcIeSC1VqJ0j3v18fq74IynRYpVyFUkwRbMC89zqqLjAMQ8GUDqP5E4iulpT
         Br9HJKOmSau4KX8h+LHZYohEwtXjWB/P0ZdiaVCbb5hB3NWMjDtrYbGJKfXNjljheGeP
         gPOvCrshydj2XcWwdxhHxoYpVXfKeq1W8p+N/4KMJa/c+zFeSotUWIhYtyQpmEYPG7I7
         /YZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1QUhbbB8591E41lg61yFW7UN4NrkYwg4kMNaauEa2hc=;
        fh=1NqpXUe5GgAl0SldmAUcKNk1P9oBunivFvFs738ew6w=;
        b=cpMwu5d7EbyRYgO+XfkzDnrdUKent07Pg1TYLyqAdeRsGpdOTvj4tlHZJUkOXBWCRA
         qyLs2BbyQ/zOsRAn2PGZovSkKQXReJWq8a3jeNMxBQID/syEM91bow+dTbwdrm4UU0Oe
         LwgpcDWOijFINVg5h2rEcQwsEe5e+7NhtJRH6tTW+0BSYmbhzd3GFP4T7mtefv/TJRem
         e+kenA462rWqfAmmOJPCEpMNeMzEdTS59R8T8M+NVuOAtewOvH96CcEU1m4j8Rg2ONFS
         HV+/1e40i5iSOh2hXVNUJlLlaJAyvTyIjG50S/QpRSu2fry6Azf7eEoJfm4UP1OF095O
         +y8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970329; x=1796575129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1QUhbbB8591E41lg61yFW7UN4NrkYwg4kMNaauEa2hc=;
        b=mNSIYNJ8Ui7HtGaCsE1dxBNAuEhtIEoBFXm30hR08b+vvj9xeS/ykerRcVnqFXZu/c
         Kzmhyh7P9nLKZBGzafMwSRO/GVRMbBNLEihM8k7oP0xsNA6VM/rkbaOx/bbLGLpGd0S5
         HOcJdm+O8/XRrQAWAlvwXrSNmhw40SR40szFHzkH5v+iMJLw9feNzr+SKQ4P2ypy9vWU
         cK/sZvXN/3BmS/gkC8OejwX+n8RGFTlbyW9XIQpz6WIX+4B6/PbJgVuxAE0cZNF+qpsW
         kAcJMrTnt/XPUu3UuFGPrTXHYiZVjJa7dwZ4ASkAYzfaE8kbnfjRIsuUYxiY6M7o03ZP
         dgRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970329; x=1796575129;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1QUhbbB8591E41lg61yFW7UN4NrkYwg4kMNaauEa2hc=;
        b=aerUVIjTfUbaYOuZLvCT6WzfO+XpYehEd4MmL+AeDCggl6erwnNOCIz59kTARCKuzb
         576VP5K0Qqtjp4YoTlFLjNP/MYkHePSVHaFylaKTGZh4ZnytOOQhNLajmNlctBEPyyAT
         qhgl/q6cJ5v9s2agsGeNqbDBkC1TyjHU8MgibFIpgw4EX/uLfrn/WqF4qrDFf0XWfztr
         SD50rLM4du992FvNxE1WutcbF+b32xzQyqF8e+ExdDkAHAflTyTn+o2eSwZhdm/xOO+I
         a6W5vd2jMUHDWDCdnJt7SCEh+JdKDYqiBVlPzNWJKMwGx6u+akUYk5WDEDYqXSIxsa0x
         stYg==
X-Forwarded-Encrypted: i=1; AL+hErH+QZoNrVXLsha3tE7zW6vw9+XhqIyjovCeTOHK5IImpY/fhxxI6oug6JYsPbb3eytaIGTbmAeZgIheKac=@vger.kernel.org
X-Gm-Message-State: APuU4Z+XK8WPrO1hYQz1RNB1tzqdb/t2V72IskoYBmY8Hc8iRh5MLY/w
	lMfzKuQsw0SvG0UnAKssyfVkpnydwkU0PFDRNdpEodZIyxsdH67CDVzQtlRK+bwG7lBC1F2ckON
	cjQhlwvrqaCoKNEEO8g2sarDW/EXJ+xc=
X-Gm-Gg: AZFdTZdr0cA6jX9sWmINtCDdLMDmwL5g6NiIS1W8rMscFTXkBcnc5xWNDgg7w1E48NR
	ziER9dqktP2dV+ceDxiCSUeTZSrSspouYDwTG5LcJOK8Jgwh9X/OX0ra/LlWtBBuE/Bjprdsl5Y
	bYMGVFPebRG4GsyplQlr38t/BVXu/5+QRMHi80mYEGoHbjVq7LWmL1z8Jx3DGl8PlgLC9uv/eMF
	ML79jfnNu4zg3sJ2pc2egohWD+UtHTve/5+kfh0f4scAoY7ByWjUJCIz8DURycVDKRhDJqwSORr
	McxW/h3Nu4OVRKWvJ3xXX6Vo4yh7HqjbyQZt5hgOG29Hjf0gIfTI+y3VgIwIcSUU95DIlWpAUp0
	oV8o1i2hkQEC/nWdfilL0Gc9j7B00TelgAamEyV7idkzhCvK4RFxPAQC1gSdYITh5Ecqa/0jtrS
	elJsA9TJFuZkyySVs7UbKh3MnifRJQ9Q==
X-Received: by 2002:a05:693c:87d6:20b0:386:b05f:2192 with SMTP id
 5a478bee46e88-386b05f23e6mr22485247eec.21.1795970329451; Sun, 29 Nov 2026
 08:38:49 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118134555.195479-1-clamor95@gmail.com> <20261118134555.195479-3-clamor95@gmail.com>
In-Reply-To: <20261118134555.195479-3-clamor95@gmail.com>
From: Svyatoslav Ryhel <clamor95@gmail.com>
Date: Sun, 29 Nov 2026 18:38:38 +0200
X-Gm-Features: Aa3M54qk33ixkJgSaLJFSUSVlY1JKuI2Mna-mSWL4kcN_nvE_khpAxIbBjrIt8c
Message-ID: <CAPVz0n2q+N7dDO3FdBVyx76cdE6GoRwVbe7cwBctkjABpTfnOQ@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] platform/asus: Add driver for ASUS Transformer's
 Dock of Tegra based devices
To: Hans de Goede <hansg@kernel.org>
Cc: Andi Shyti <andi.shyti@kernel.org>, Svyatoslav Ryhel <clamor95@gmail.com>, 
	Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	=?UTF-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-i2c@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

=D1=81=D1=80, 18 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 15:4=
6 Svyatoslav Ryhel <clamor95@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> From: Micha=C5=82 Miros=C5=82aw <mirq-linux@rere.qmqm.pl>
>
> The ASUS Transformer dock used by Tegra-based devices has an extended I2C
> bus where certain devices are hot-pluggable and their presence
> is indicated by a GPIO line. The set of hot-pluggable devices must be
> predetermined and static.
>
> Signed-off-by: Micha=C5=82 Miros=C5=82aw <mirq-linux@rere.qmqm.pl>
> Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
> ---
>  drivers/platform/asus/Kconfig                 |  11 +
>  drivers/platform/asus/Makefile                |   1 +
>  drivers/platform/asus/asus-transformer-dock.c | 260 ++++++++++++++++++
>  3 files changed, 272 insertions(+)
>  create mode 100644 drivers/platform/asus/asus-transformer-dock.c
>
> diff --git a/drivers/platform/asus/Kconfig b/drivers/platform/asus/Kconfi=
g
> index 0219418ce3523..af670a3c0d014 100644
> --- a/drivers/platform/asus/Kconfig
> +++ b/drivers/platform/asus/Kconfig
> @@ -113,6 +113,17 @@ config ASUS_ARMOURY
>           To compile this driver as a module, choose M here: the module w=
ill
>           be called asus-armoury.
>
> +config ASUS_TRANSFORMER_DOCK
> +       tristate "ASUS Transformer Dock for Tegra based devices"
> +       depends on GPIOLIB
> +       depends on OF
> +       help
> +         Say Y here if you want support for ASUS Transformer Dock for
> +         Tegra devices.
> +
> +         This driver can also be built as a module. If so, the module
> +         will be called asus-transformer-dock.
> +
>  config ASUS_WMI
>         tristate "ASUS WMI Driver"
>         depends on ACPI_WMI
> diff --git a/drivers/platform/asus/Makefile b/drivers/platform/asus/Makef=
ile
> index 7bb25cba4853d..f130141dda534 100644
> --- a/drivers/platform/asus/Makefile
> +++ b/drivers/platform/asus/Makefile
> @@ -10,5 +10,6 @@ obj-$(CONFIG_ASUS_ARMOURY)    +=3D asus-armoury.o
>  obj-$(CONFIG_ASUS_WMI)         +=3D asus-wmi.o
>  obj-$(CONFIG_ASUS_NB_WMI)      +=3D asus-nb-wmi.o
>  obj-$(CONFIG_ASUS_TF103C_DOCK) +=3D asus-tf103c-dock.o
> +obj-$(CONFIG_ASUS_TRANSFORMER_DOCK)    +=3D asus-transformer-dock.o
>  obj-$(CONFIG_EEEPC_LAPTOP)     +=3D eeepc-laptop.o
>  obj-$(CONFIG_EEEPC_WMI)                +=3D eeepc-wmi.o
> diff --git a/drivers/platform/asus/asus-transformer-dock.c b/drivers/plat=
form/asus/asus-transformer-dock.c
> new file mode 100644
> index 0000000000000..7c9346af5e1f3
> --- /dev/null
> +++ b/drivers/platform/asus/asus-transformer-dock.c
> @@ -0,0 +1,260 @@
> +// SPDX-License-Identifier: GPL-2.0-or-later
> +
> +#include <linux/delay.h>
> +#include <linux/gpio/consumer.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/module.h>
> +#include <linux/platform_device.h>
> +#include <linux/slab.h>
> +
> +#define ASUS_TF_DOCK_ATTACHED          0
> +
> +struct asus_tf_dock_priv {
> +       struct i2c_adapter adap;
> +       struct i2c_adapter *parent;
> +       struct device *dev;
> +       struct gpio_desc *gpio;
> +       unsigned long state_flags;
> +};
> +
> +static inline struct i2c_adapter *asus_tf_dock_parent(struct i2c_adapter=
 *adap)
> +{
> +       struct asus_tf_dock_priv *priv =3D
> +               container_of(adap, struct asus_tf_dock_priv, adap);
> +
> +       return priv->parent;
> +}
> +
> +static int asus_tf_dock_master_xfer(struct i2c_adapter *adap,
> +                                   struct i2c_msg msgs[], int num)
> +{
> +       struct i2c_adapter *parent =3D asus_tf_dock_parent(adap);
> +
> +       return parent->algo->master_xfer(parent, msgs, num);
> +}
> +
> +static int asus_tf_dock_smbus_xfer(struct i2c_adapter *adap, u16 addr,
> +                                  unsigned short flags, char read_write,
> +                                  u8 command, int protocol,
> +                                  union i2c_smbus_data *data)
> +{
> +       struct i2c_adapter *parent =3D asus_tf_dock_parent(adap);
> +
> +       return parent->algo->smbus_xfer(parent, addr, flags, read_write,
> +                                       command, protocol, data);
> +}
> +
> +static u32 asus_tf_dock_functionality(struct i2c_adapter *adap)
> +{
> +       u32 parent_func =3D i2c_get_functionality(asus_tf_dock_parent(ada=
p));
> +
> +       return parent_func & ~I2C_FUNC_SLAVE;
> +}
> +
> +static const struct i2c_algorithm asus_tf_dock_algo_i2c =3D {
> +       .master_xfer =3D asus_tf_dock_master_xfer,
> +       .functionality =3D asus_tf_dock_functionality,
> +};
> +
> +static const struct i2c_algorithm asus_tf_dock_algo_smbus =3D {
> +       .smbus_xfer =3D asus_tf_dock_smbus_xfer,
> +       .functionality =3D asus_tf_dock_functionality,
> +};
> +
> +static const struct i2c_algorithm asus_tf_dock_algo_both =3D {
> +       .master_xfer =3D asus_tf_dock_master_xfer,
> +       .smbus_xfer =3D asus_tf_dock_smbus_xfer,
> +       .functionality =3D asus_tf_dock_functionality,
> +};
> +
> +static const struct i2c_algorithm *const asus_tf_dock_algo[2][2] =3D {
> +       /* non-I2C */
> +       { NULL, &asus_tf_dock_algo_smbus },
> +       /* I2C */
> +       { &asus_tf_dock_algo_i2c, &asus_tf_dock_algo_both }
> +};
> +
> +static void asus_tf_dock_lock_bus(struct i2c_adapter *adap, unsigned int=
 flags)
> +{
> +       i2c_lock_bus(asus_tf_dock_parent(adap), flags);
> +}
> +
> +static int asus_tf_dock_trylock_bus(struct i2c_adapter *adap,
> +                                   unsigned int flags)
> +{
> +       return i2c_trylock_bus(asus_tf_dock_parent(adap), flags);
> +}
> +
> +static void asus_tf_dock_unlock_bus(struct i2c_adapter *adap,
> +                                   unsigned int flags)
> +{
> +       i2c_unlock_bus(asus_tf_dock_parent(adap), flags);
> +}
> +
> +static const struct i2c_lock_operations asus_tf_dock_lock_ops =3D {
> +       .lock_bus =3D asus_tf_dock_lock_bus,
> +       .trylock_bus =3D asus_tf_dock_trylock_bus,
> +       .unlock_bus =3D asus_tf_dock_unlock_bus,
> +};
> +
> +static int asus_tf_dock_recover_bus(struct i2c_adapter *adap)
> +{
> +       return i2c_recover_bus(asus_tf_dock_parent(adap));
> +}
> +
> +static struct i2c_bus_recovery_info asus_tf_dock_recovery_info =3D {
> +       .recover_bus =3D asus_tf_dock_recover_bus,
> +};
> +
> +static int asus_tf_dock_activate(struct asus_tf_dock_priv *priv)
> +{
> +       int ret;
> +
> +       if (test_bit(ASUS_TF_DOCK_ATTACHED, &priv->state_flags))
> +               return 0;
> +
> +       /*
> +        * Store the dev data in adapter dev, since
> +        * previous i2c_del_adapter might have wiped it.
> +        */
> +       priv->adap.dev.parent =3D priv->dev;
> +       priv->adap.dev.of_node =3D priv->dev->of_node;
> +
> +       dev_dbg(priv->adap.dev.parent, "connection detected");
> +
> +       ret =3D i2c_add_adapter(&priv->adap);
> +       if (!ret)
> +               set_bit(ASUS_TF_DOCK_ATTACHED, &priv->state_flags);
> +
> +       return ret;
> +}
> +
> +static void asus_tf_dock_deactivate(struct asus_tf_dock_priv *priv)
> +{
> +       if (!test_bit(ASUS_TF_DOCK_ATTACHED, &priv->state_flags))
> +               return;
> +
> +       dev_dbg(priv->adap.dev.parent, "disconnection detected");
> +
> +       i2c_del_adapter(&priv->adap);
> +       clear_bit(ASUS_TF_DOCK_ATTACHED, &priv->state_flags);
> +}
> +
> +static irqreturn_t asus_tf_dock_interrupt(int irq, void *dev_id)
> +{
> +       struct asus_tf_dock_priv *priv =3D dev_id;
> +
> +       /* debounce */
> +       msleep(20);
> +
> +       if (gpiod_get_value_cansleep(priv->gpio))
> +               asus_tf_dock_activate(priv);
> +       else
> +               asus_tf_dock_deactivate(priv);
> +
> +       return IRQ_HANDLED;
> +}
> +
> +static void wrap_i2c_put_adapter(void *adapter)
> +{
> +       i2c_put_adapter(adapter);
> +}
> +
> +static void wrap_asus_tf_dock_deactivate(void *priv)
> +{
> +       asus_tf_dock_deactivate(priv);
> +}
> +
> +static int asus_tf_dock_probe(struct platform_device *pdev)
> +{
> +       struct device *dev =3D &pdev->dev;
> +       struct device_node *parent_np;
> +       struct i2c_adapter *parent;
> +       struct asus_tf_dock_priv *priv;
> +       bool is_i2c, is_smbus;
> +       int err;
> +
> +       priv =3D devm_kzalloc_obj(dev, struct asus_tf_dock_priv);
> +       if (!priv)
> +               return -ENOMEM;
> +
> +       platform_set_drvdata(pdev, priv);
> +       priv->dev =3D dev;
> +
> +       parent_np =3D of_parse_phandle(dev->of_node, "i2c-parent", 0);
> +       if (IS_ERR(parent_np))
> +               return dev_err_probe(dev, PTR_ERR(parent_np),
> +                                    "Failed to parse i2c-parent\n");
> +
> +       parent =3D of_find_i2c_adapter_by_node(parent_np);
> +       of_node_put(parent_np);
> +       if (IS_ERR(parent))
> +               return dev_err_probe(dev, PTR_ERR(parent),
> +                                    "Failed to get parent I2C adapter\n"=
);
> +       priv->parent =3D parent;
> +
> +       err =3D devm_add_action_or_reset(dev, wrap_i2c_put_adapter, paren=
t);
> +       if (err)
> +               return err;
> +
> +       priv->gpio =3D devm_gpiod_get(dev, "detect", GPIOD_IN);
> +       if (IS_ERR(priv->gpio))
> +               return dev_err_probe(dev, PTR_ERR(priv->gpio),
> +                                    "Failed to get detect GPIO\n");
> +
> +       is_i2c =3D parent->algo->master_xfer;
> +       is_smbus =3D parent->algo->smbus_xfer;
> +
> +       priv->adap.algo =3D asus_tf_dock_algo[is_i2c][is_smbus];
> +       if (!priv->adap.algo)
> +               return -EINVAL;
> +
> +       snprintf(priv->adap.name, sizeof(priv->adap.name),
> +                "asus-transformer-dock (master i2c-%d)", i2c_adapter_id(=
parent));
> +       priv->adap.owner =3D THIS_MODULE;
> +       priv->adap.lock_ops =3D &asus_tf_dock_lock_ops;
> +       priv->adap.class =3D parent->class;
> +       priv->adap.retries =3D parent->retries;
> +       priv->adap.timeout =3D parent->timeout;
> +       priv->adap.quirks =3D parent->quirks;
> +       if (parent->bus_recovery_info)
> +               priv->adap.bus_recovery_info =3D &asus_tf_dock_recovery_i=
nfo;
> +
> +       err =3D devm_add_action_or_reset(dev, wrap_asus_tf_dock_deactivat=
e, priv);
> +       if (err)
> +               return err;
> +
> +       err =3D devm_request_threaded_irq(dev, gpiod_to_irq(priv->gpio), =
NULL,
> +                                       asus_tf_dock_interrupt,
> +                                       IRQF_TRIGGER_RISING |
> +                                       IRQF_TRIGGER_FALLING |
> +                                       IRQF_ONESHOT | IRQF_SHARED,
> +                                       "asus-transformer-dock", priv);
> +       if (err)
> +               return dev_err_probe(dev, err, "Failed to register IRQ %d=
\n",
> +                                    gpiod_to_irq(priv->gpio));
> +
> +       irq_wake_thread(gpiod_to_irq(priv->gpio), priv);
> +
> +       return 0;
> +}
> +
> +static const struct of_device_id asus_tf_dock_of_match[] =3D {
> +       { .compatible =3D "asus,transformer-dock" },
> +       { },
> +};
> +MODULE_DEVICE_TABLE(of, asus_tf_dock_of_match);
> +
> +static struct platform_driver asus_tf_dock_driver =3D {
> +       .driver =3D {
> +               .name =3D "asus-transformer-dock",
> +               .of_match_table =3D asus_tf_dock_of_match,
> +       },
> +       .probe =3D asus_tf_dock_probe,
> +};
> +module_platform_driver(asus_tf_dock_driver);
> +
> +MODULE_DESCRIPTION("ASUS Transformer's Dock for Tegra based devices");
> +MODULE_AUTHOR("Micha=C5=82 Miros=C5=82aw <mirq-linux@rere.qmqm.pl>");
> +MODULE_LICENSE("GPL");
> --
> 2.53.0
>

Hello Hans!

May you please have a look if this driver can live in platform
subsystem, I have prepared a few updates.

Thanks.
