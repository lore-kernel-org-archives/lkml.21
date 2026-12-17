Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499752;
	b=DKsKeDLD/i4HBhOgSgffFBQDb2KwBLhiIVGxaAGheZOKSP7/vUl7mO/+LCCNjTigrL6A
	 Dn+MO4SGl6NKSsfoVz/YeeWyMZvmOBWLErr4H6s1mKVsBAZhkQnHUortpOyFx1kIgZwqE
	 fLGCbMHeYn0nStSAhaqMl3jgvq14AR7aMk6CwiyJzPzixq+y2GKMlruVpgjrkIk/0XF43
	 E188KN+It/Tdc/cXnN0f+DGZTcY4z5HC0Q1Vgz5eFGt1t3GBPMScqC4k1Xz7gfl9q9Vtc
	 qeN9kJ4xMjktSeDEb95qPYJ/SSp/9bwl18UmSmS6hExOkbOX64mWWw/s1ZKxas16Fvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499752;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=B9KEnybhObIZWMaeUKl9XMqRxtILMpCuMCr5DISK1R8=;
	b=E6fx1sRyOjr+StK0qxnqUVL8z4tRjlIhT5ZcuoG8ncMPsYLEDvBY8XCJl+c/hVWJvc5n
	 5s401u2GwYJ/gmlFP6QdNN6LQEcLKc86tCj7QCLVeFtUxLRm0tlOxNQ9ImwwdHTjPs881
	 zAGAeKCaNWsy5eMPjl8Peigqw48Fh5gdhg8whqP3eposPx+Vd9WMeiG+vlDMwWNqg3iup
	 RypVGMGZHiHcb7HmoEo2jXbiqKtllb/+FFp8MjDY4lKwLf4tTGKaHy1mwFnY0h8G8zWJv
	 s10G7J6VbNDrkge1AlrNnxn6Ov+ZkcFL/LnONeNl1PL5rHRK7svwJyU5HXDBGPcpchg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNaGaiGt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E388606A33D;
	Thu, 17 Dec 2026 09:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNaGaiGt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CB821F01572;
	Thu, 17 Dec 2026 09:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499752;
	bh=B9KEnybhObIZWMaeUKl9XMqRxtILMpCuMCr5DISK1R8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NNaGaiGtPE0vNKnXiuc3/0CgrFRzRvPyaX0oKfuUYD85kKMgjFsv3cregzBL4LSYT
	 Yy7ZCDCYNhOzwF4/f2vqMIBzAw1FuM5lC5mLnUXVuYTuSD1O1Qkg9mJcIb09j3E9MB
	 0JViFRTe5FmtdBjhO64cBt7hb8VK90YuzuQLnw+mOfKqWwQXR+cj3RRmLn6y7kAOOt
	 nSdKCw4SI8B5Qfw/J1nB9uiCpXtHgEZN3fvaWORxSgtoyLp05jRW9tPwj56LGbMnms
	 b0rx8eU7wColI6WJVN3o1Z14UKpmU68lt0zFnumGMXaqyu3+GM81lyZ08ONSWH0jbV
	 ziAz2sSlosXOg==
Subject:
 Re: [net-next v3 4/7] net: z87: read the MAC address from EEPROM over I2C
From: netdev-bot+sashiko@kernel.org
To: dev-josejavier.rodriguez@duagon.com
Cc: netdev@vger.kernel.org, dev-Felipe.Jensen@duagon.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, mohsin.bashr@gmail.com,
 linux-kernel@vger.kernel.org
Date: Thu, 17 Dec 2026 09:29:11 +0000
Message-ID: <179749975118.3147.4674663010508255468@kernel.org>
In-Reply-To: <20261214152855.68066-5-dev-josejavier.rodriguez@duagon.com>
References: <20261214152855.68066-5-dev-josejavier.rodriguez@duagon.com>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net: z87: live open-drain RMW and broken i2c_bug workaround in
  z87_set_scl()
- [Medium] net: z87: algo_bit.timeout set to 1 ms via
  usecs_to_jiffies(1000)
- [Low] z87_i2c_load_mac_from_eeprom() in
  drivers/net/ethernet/men/z87/men_z87_i2c.c contains dead and leftover…
- [Low] drivers/net/ethernet/men/z87/men_z87_i2c.h is not self-contained.
- [Low] net: z87: z87_i2c_alloc() does not set SCL/SDA high before
  i2c_bit_add_bus()
- [Low] net: z87: missing newline in dev_err() in
  z87_i2c_load_mac_from_eeprom()
- [Low] net: z87: MMIO base passed as unsigned long in z87_i2c_alloc()

--

net: z87: read the MAC address from EEPROM over I2C

This commit uses i2c-algo-bit to register a bit-banged I2C adapter on top
of the Z87 SMBus control register. It reads the MAC address from the
EEPROM at address 0x50. Before using the address, it checks the magic
number and parity in the leading byte, and it also accepts a legacy
parity value.

> diff --git a/drivers/net/ethernet/men/z87/men_z87_i2c.c b/drivers/net/ethernet/men/z87/men_z87_i2c.c
> new file mode 100644
> index 0000000000000..16862b2449192
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_i2c.c

[ ... ]

> +int z87_i2c_load_mac_from_eeprom(struct z87_i2c *i2c, u8 *mac)
> +{
> +	u8 msgbuf[MAC_EE_BUF_SIZE] = {0};
> +	bool legacy_parity = false;

[ ... ]

> +	parity = z87_calc_mac_parity(((u8 *)msgbuf) + 1);
> +	if ((msgbuf[0] & 0x0F) != parity) {
> +		if ((msgbuf[0] & 0x0F) == MAC_EE_LEGACY_PARITY) {
> +			legacy_parity = true;
> +		} else {
> +			dev_err(&i2c->adapter.dev,
> +				"Incorrect MAC parity. expected: 0x%01x found: 0x%01x\n",
> +				parity, msgbuf[0] & 0x0F);
> +			return -EINVAL;
> +		}
> +	}
> +
> +	/* Accept legacy parity without rewriting EEPROM; the caller validates the MAC. */
> +	memcpy(mac, ((u8 *)msgbuf) + 1, MAC_ADDR_SIZE);
> +
> +	return 0;
> +}

[Severity: Low]
This isn't a bug, but is legacy_parity ever read in
z87_i2c_load_mac_from_eeprom()? It is only set in the legacy branch, and
the function returns 0 on both the legacy and the normal path. In W=1
builds this looks like it would trigger -Wunused-but-set-variable.

The comment above the memcpy() says "without rewriting EEPROM", but no
code in the series rewrites the EEPROM. Is this comment left over from a
larger implementation?

Similarly, nothing uses BRDID_EE_I2C_ADDR, BRDID_EE_NAME_OFFSET,
BRDID_EE_MAC_OFFSET or ID_EE_NAME_LEN at the top of the file. They
describe a board ID EEPROM at 0x57.

MAC_ADDR_SIZE duplicates ETH_ALEN, which z87_calc_mac_parity() already
uses.

Could these be dropped?

> diff --git a/drivers/net/ethernet/men/z87/men_z87_i2c.h b/drivers/net/ethernet/men/z87/men_z87_i2c.h
> new file mode 100644
> index 0000000000000..691ac3c96f86e
> --- /dev/null
> +++ b/drivers/net/ethernet/men/z87/men_z87_i2c.h

[ ... ]

> +#include <linux/types.h>
> +
> +struct z87_i2c *z87_i2c_alloc(struct device *dev, unsigned long addr);

[Severity: Low]
This isn't a bug today, but should men_z87_i2c.h forward declare struct
device? The header only includes <linux/types.h>. If it were ever included
before anything that declares struct device, GCC would warn:

  'struct device' declared inside parameter list will not be visible
  outside of this definition or declaration

The z87_i2c_alloc() prototype would then no longer match its definition.

Both current users, men_z87_i2c.c and men_z87_main.c, include
men_z87_main.h first. That header pulls in <linux/i2c.h> and
<linux/netdevice.h>, so the build only works because of the include
order.

[ ... ]

> @@ -0,0 +1,233 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026 duagon Germany GmbH
> + *
> + * See MAINTAINERS file for support contact information.
> + */
> +
> +#include <linux/i2c.h>
> +#include <linux/pci.h>
> +#include <linux/bitops.h>
> +
> +#include "men_z87_main.h"
> +#include "men_z87_hw.h"
> +#include "men_z87_i2c.h"
> +
> +#define BRDID_EE_I2C_ADDR	0x57	/* CPU EEPROM I2C address */
> +#define BRDID_EE_NAME_OFFSET	9	/* board name offset in ID EEPROM */
> +#define BRDID_EE_MAC_OFFSET	0x90	/* begin of MAC(s) in Board ID EEPROM */
> +#define MAC_EE_MAGIC_NUM	0xB0	/* MAC EEPROM MAGIC number */
> +#define MAC_EE_BUF_SIZE		7	/* MAC EEPROM buffer size (6 + 1 for MAGIC Number) */
> +#define MAC_EE_I2C_ADDR		0x50	/* Device MAC EEPROM I2C address */
> +#define MAC_EE_ADDR_OFFSET	0x00	/* Device MAC EEPROM I2C address offset */
> +#define MAC_ADDR_SIZE		6	/* MAC address size (in bytes) */
> +#define ID_EE_NAME_LEN		6	/* length of name in ID EEPROM */
> +
> +#define SMB_REG_SCL		0x01
> +#define SMB_REG_SDA		0x02
> +#define MAC_EE_LEGACY_PARITY	0x00
> +
> +static void z87_set_sda(void *i2c_priv, int pinval)
> +{
> +	struct z87_i2c *i2c = i2c_priv;
> +	unsigned int tmp;
> +
> +	tmp = z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
> +
> +	if (pinval)
> +		tmp |= SMB_REG_SDA;
> +	else
> +		tmp &= ~SMB_REG_SDA;
> +
> +	z87_mmio_write32(i2c->base_addr, Z087_REG_SMBCTRL, tmp);
> +}
> +
> +static int z87_get_sda(void *i2c_priv)
> +{
> +	struct z87_i2c *i2c = i2c_priv;
> +	unsigned int tmp = 0;
> +
> +	/* Read SDA */
> +	tmp = z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
> +
> +	return (tmp & SMB_REG_SDA) ? 1 : 0;
> +}
> +
> +static void z87_set_scl(void *i2c_priv, int pinval)
> +{
> +	struct z87_i2c *i2c = i2c_priv;
> +	unsigned int tmp;
> +
> +	tmp = z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
> +
> +	if (pinval)
> +		tmp |= SMB_REG_SCL;
> +	else
> +		tmp &= ~SMB_REG_SCL;
> +
> +	z87_mmio_write32(i2c->base_addr, Z087_REG_SMBCTRL, tmp);
> +
> +	/**
> +	 * Seems to be a bug on certain hardware while trying to read
> +	 * the byte on i2c_inb() placed on i2c_algo_bit.c
> +	 *
> +	 * The solution found on other driver also works here and
> +	 * consists on moving SDA line to high after the transition
> +	 * of SCL from high to low immediately. This only happens during
> +	 * the bit reading cycle.
> +	 *
> +	 * The workaround:
> +	 * drivers/media/pci/pluto2/pluto2.c#L171
> +	 */
> +	if (pinval && i2c->i2c_bug == 0) {

[Severity: Medium]
Z087_REG_SMBCTRL is both the output latch and the input register here,
since z87_get_sda() and z87_get_scl() sample the pin state from it.
Can the read-modify-write in z87_set_scl() and z87_set_sda() latch a
level that the slave is driving into the host output?

For example, the EEPROM pulls SDA low for the ACK in i2c_outb() and for
every 0 bit in i2c_inb(). The setscl(1) issued while it does so reads
SMB_REG_SDA back as 0 and writes it out again, so the host now holds
SDA low as well. In the same way, z87_set_sda() can latch SCL low if it
runs while the slave is stretching the clock.

Is this what the i2c_bug workaround is really compensating for? Without
it, the first 0 bit read in i2c_inb() would leave SDA latched low and
every following bit would read as 0, which matches the symptom in the
comment. Keeping a shadow copy of the driven SCL and SDA bits in struct
z87_i2c instead of reading them back would avoid the problem at the
source.

As written, the workaround also fires far more often than the comment
says. It triggers on every SCL high to low transition that follows a
setscl(1), not only during the read cycle. That covers every bit sent
by i2c_outb(), acknak(), i2c_repstart(), and the i2c_start() of the
next transfer, since i2c_stop() ends with sclhi() and leaves i2c_bug
set to 1.

In each of those cases SDA is released on the MMIO write right after
SCL is cleared, before scllo() gets to its udelay(). With a slow
falling SCL edge, can this violate the data hold time, or let the
slave see SDA rise while SCL is still high, which is a STOP condition?

The state can also get out of step. When sclhi() times out, the
bailout path calls i2c_stop(), whose sclhi() is the second setscl(1)
in a row and resets i2c_bug to 0.

> +		i2c->i2c_bug = 1;
> +	} else {
> +		if (!pinval && i2c->i2c_bug == 1)
> +			z87_set_sda(i2c, 1);
> +
> +		i2c->i2c_bug = 0;
> +	}
> +}
> +
> +static int z87_get_scl(void *i2c_priv)
> +{
> +	struct z87_i2c *i2c = i2c_priv;
> +	unsigned int tmp = 0;
> +
> +	/* Read SCL */
> +	tmp = z87_mmio_read32(i2c->base_addr, Z087_REG_SMBCTRL);
> +
> +	return (tmp & SMB_REG_SCL) ? 1 : 0;
> +}
> +
> +static u8 z87_calc_mac_parity(u8 *ptr)
> +{
> +	u32 len = ETH_ALEN;
> +	u8 parity = 0xF;
> +
> +	while (len--) {
> +		parity ^= (*ptr >> 4);
> +		parity ^= (*ptr & 0xf);
> +		ptr++;
> +	}
> +
> +	return parity;
> +}
> +
> +struct z87_i2c *z87_i2c_alloc(struct device *dev, unsigned long addr)

[Severity: Low]
Should the MMIO base be passed around as void __iomem * rather than
unsigned long?

z87_i2c_alloc() takes the mapping as an unsigned long and stores it in
base_addr, and z87_mmio_read32() and z87_mmio_write32() cast it back to
void __iomem * on every access. The caller in men_z87_main.c casts the
devm_ioremap() result to unsigned long to get there.

This works at runtime, but it strips the __iomem annotation, so sparse
can no longer tell a mapped register base apart from a plain kernel
pointer or an unmapped resource address. Since the driver is new in
this series, could struct z87_i2c, the z87_mmio_*() helpers and this
prototype use void __iomem * directly?

> +{
> +	struct z87_i2c *i2c;
> +	int ret;
> +
> +	i2c = kzalloc_obj(struct z87_i2c);
> +
> +	if (!i2c)
> +		return ERR_PTR(-ENOMEM);
> +
> +	// Initialize z87_i2c stuff
> +	i2c->base_addr = addr;
> +	i2c->i2c_bug = 0;
> +
> +	// Prepare i2c adapter
> +	i2c->adapter.owner = THIS_MODULE;
> +	i2c->adapter.dev.parent = dev;
> +	i2c->adapter.algo_data = &i2c->algo_bit;
> +	snprintf(i2c->adapter.name, sizeof(i2c->adapter.name),
> +		 "I2C adapter at %s", dev_name(dev));
> +
> +	// Prepare i2c bit-banging functions, parameters and private data.
> +	i2c->algo_bit.setsda = z87_set_sda;
> +	i2c->algo_bit.setscl = z87_set_scl;
> +	i2c->algo_bit.getsda = z87_get_sda;
> +	i2c->algo_bit.getscl = z87_get_scl;
> +	i2c->algo_bit.udelay = 10; /* Recommended for SMBus */
> +	i2c->algo_bit.timeout = usecs_to_jiffies(1000);

[Severity: Medium]
Is usecs_to_jiffies(1000) the intended clock stretching timeout?

It rounds up to a single jiffy on HZ=100, 250 and 1000, so sclhi()
gives up with -ETIMEDOUT after 1 to 2 ms on HZ=1000 kernels but only
after 10 to 20 ms on HZ=100. The timeout varies tenfold with
CONFIG_HZ, and on HZ=1000 it is well below the 25 ms clock low
extension that SMBus allows a slave.

Other i2c-algo-bit users choose something like HZ / 10 (i2c-gpio) or
HZ (i2c-parport, i2c-simtec). Was msecs_to_jiffies() meant here? If a
slave stretches the clock past this limit, the EEPROM read in
z87_i2c_load_mac_from_eeprom() fails with -EIO and the stored MAC
address is not used.

> +	i2c->algo_bit.data = i2c;
> +
> +	i2c_set_adapdata(&i2c->adapter, i2c);
> +
> +	ret = i2c_bit_add_bus(&i2c->adapter);
> +	if (ret < 0) {
> +		dev_err(dev, "unable to create i2c adapter error: %d\n", ret);
> +		goto end_free;
> +	}
> +
> +	return i2c;
> +
> +end_free:
> +	kfree(i2c);
> +	return ERR_PTR(ret);
> +}
> +
> +void z87_i2c_free(struct z87_i2c *priv_data)
> +{
> +	struct z87_i2c *i2c = priv_data;
> +
> +	i2c_del_adapter(&i2c->adapter);
> +	kfree(i2c);
> +}
> +
> +int z87_i2c_load_mac_from_eeprom(struct z87_i2c *i2c, u8 *mac)
> +{
> +	u8 msgbuf[MAC_EE_BUF_SIZE] = {0};
> +	bool legacy_parity = false;
> +	struct i2c_msg i2cmes[2];
> +	u8 parity;
> +	int res;
> +
> +	if (!i2c || !mac)
> +		return -EINVAL;
> +
> +	msgbuf[0] = MAC_EE_ADDR_OFFSET;
> +
> +	// Write offset in the EEPROM
> +	i2cmes[0].addr = MAC_EE_I2C_ADDR;
> +	i2cmes[0].buf = msgbuf;
> +	i2cmes[0].flags = 0;
> +	i2cmes[0].len = 1;
> +
> +	// Read magic/parity + 6 Byte MAC
> +	i2cmes[1].addr = MAC_EE_I2C_ADDR;
> +	i2cmes[1].buf = msgbuf;
> +	i2cmes[1].flags = I2C_M_RD;
> +	i2cmes[1].len = MAC_EE_BUF_SIZE;
> +
> +	res = i2c_transfer(&i2c->adapter, i2cmes, ARRAY_SIZE(i2cmes));
> +	if (res != ARRAY_SIZE(i2cmes)) {
> +		dev_err(&i2c->adapter.dev,
> +			"unable to load MAC address from EEPROM. result: %d\n", res);
> +		return -EIO;
> +	}
> +
> +	dev_dbg(&i2c->adapter.dev,
> +		"Read from i2c. Magic [%02x] MAC [%02x:%02x:%02x:%02x:%02x:%02x]\n",
> +		msgbuf[0], msgbuf[1], msgbuf[2], msgbuf[3], msgbuf[4], msgbuf[5], msgbuf[6]);
> +
> +	/*
> +	 * Check the data read is actually the MAC.
> +	 * So check in offset = 0 the magic number.
> +	 */
> +	if ((msgbuf[0] & 0xF0) != MAC_EE_MAGIC_NUM) {
> +		dev_err(&i2c->adapter.dev,
> +			"Incorrect magic number. expected: 0x%02X found: 0x%02X",
> +			MAC_EE_MAGIC_NUM, msgbuf[0] & 0xF0);
> +		return -EINVAL;
> +	}
> +
> +	parity = z87_calc_mac_parity(((u8 *)msgbuf) + 1);
> +	if ((msgbuf[0] & 0x0F) != parity) {
> +		if ((msgbuf[0] & 0x0F) == MAC_EE_LEGACY_PARITY) {
> +			legacy_parity = true;
> +		} else {
> +			dev_err(&i2c->adapter.dev,
> +				"Incorrect MAC parity. expected: 0x%01x found: 0x%01x\n",
> +				parity, msgbuf[0] & 0x0F);
> +			return -EINVAL;
> +		}
> +	}
> +
> +	/* Accept legacy parity without rewriting EEPROM; the caller validates the MAC. */
> +	memcpy(mac, ((u8 *)msgbuf) + 1, MAC_ADDR_SIZE);
> +
> +	return 0;
> +}

[Severity: Low]
This isn't a bug, but the dev_err() for the magic number mismatch in
z87_i2c_load_mac_from_eeprom() lacks a trailing newline. Every other
message in this file ends with \n, and without it the record can get
merged with whatever is printed next.

[Severity: Low]
Should z87_i2c_alloc() drive both SMB_REG_SCL and SMB_REG_SDA high in
Z087_REG_SMBCTRL before calling i2c_bit_add_bus()?

__i2c_bit_add_bus() deliberately does not force the lines into an idle
state any more, and i2c_start() assumes that SCL and SDA are already
high. Nothing in the driver writes Z087_REG_SMBCTRL before the adapter
is registered, and z87_core_reset() does not touch it either.

If firmware, a warm reboot or kexec leaves either bit low, the first
START condition on the bus is malformed. With i2c_algo_bit.bit_test
enabled, test_bus() also fails the registration with -ENODEV, so
z87_i2c_alloc() returns an error.

pluto2.c, where the SCL workaround below comes from, sets both lines
high before adding its bus. What is the reset value of this register
on Z87?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214152855.68066-1-dev-josejavier.rodriguez%40duagon.com
