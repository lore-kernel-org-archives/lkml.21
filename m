Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797753030;
	b=R90Kf+ynrSABcywJUbXwnUJ0+9G8QPI0CVYsAtsoRug4siStCk6AFS5WtW8WxnTqSsAi
	 YGB44J4oB1bpXGxzfY+XYYX36fQ5zuvqScXHIoqDzN4ghspwxaBfUSxzB0kReSpf7x0v8
	 NB0WPhKrLeVKwUUgg4CKzxYwqwscZNrIJjr/SYmVOvV+CYHhO7pcQfL2RbFyL1ItJlBjU
	 I1IJAIxQ2vtS/5IHf5mblzfkxO5HDZUeQVXEoDuTeKAGFfsfoHtOgKg3F+cemlAJMk4Nd
	 j9am/84g/Bq4+mjsoBnvjEzImWJXktXfL+pLpAy/hxevQV+SFMdsn7LPn8E4qKhT9iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797753030;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=4dleJIn54SBurLNVIkRd0WtD3giVA5T+EGOavZmwZPY=;
	b=vEkdm2gh7fxZTfWqlbozeofuxIoOi78NWi9XEneO+zjGWg7iNTEoZ7hzkMVvyJcbpDmq
	 o0dY321i1IO9Evlglz+j44+zHYwtzM7X/btTnDW3vf82roTY5SPvud4ExXBPQz02h8AYX
	 chdbNpmeUKrYEv0prsRbSOuDuTOpBjrHZY3rVxRKyRbTTOt4I2RAIfN9KPlGXynTWslHb
	 NOGUwYuEXPdbXnRdCPXAwCUgRsZq2h4HCT3YEV4YJhfta0dAgJ/s5dxfMesjhtMR36ZCL
	 8iISwX+xSxFdUYw4jDG62EWMeQm6K40QvGTFAEOcVTMi7uTz+kSU14kb8knlgDYovhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnR6wxUu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 444F5606A335;
	Sun, 20 Dec 2026 07:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnR6wxUu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739D91F000D9;
	Sun, 20 Dec 2026 07:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797753029;
	bh=4dleJIn54SBurLNVIkRd0WtD3giVA5T+EGOavZmwZPY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CnR6wxUu2DD71YpUXIIJV2hF+LtHQ+FpgwTFf/uUo3UYConIodcrVXZteZ1FeFEnL
	 U3OliXJA1h6GQBLLof2UuDOQ8OgQybnZPZZvvUSKdkoaeQAwYphkU06yRNU6fEruni
	 Rt27YISvm87fo25haRMOLnL20TzOlmPNpk8uGB3OOmDoCBRRtVi9wvv7DTn5yOjgW6
	 My93yfcB3nTyQwwaZbUl7x7FI6lFdQ+vm4fVV645+yOUMn4BZwojX80vPbeAa1Tfhh
	 kNsE343dNq8RcADfU5wK+ywUNMI/KV6Ne2rF0zBT0G4nwg4RSP9secDtaFw6mK5zk0
	 KXY4lTW5mFHqg==
Subject:
 Re: [PATCH net-next v8 3/7] net: phy: add additional helper for PHY package
From: netdev-bot+sashiko@kernel.org
To: ansuelsmth@gmail.com
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, hkallweit1@gmail.com,
 linux@armlinux.org.uk, daniel@makrotopia.org, dqfext@gmail.com,
 SkyLake.Huang@mediatek.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, joey@tinyisr.com, naseefkm@gmail.com,
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Date: Sun, 20 Dec 2026 07:50:28 +0000
Message-ID: <179775302801.3147.6367461134075663313@kernel.org>
In-Reply-To: <20261216065812.1788737-4-ansuelsmth@gmail.com>
References: <20261216065812.1788737-4-ansuelsmth@gmail.com>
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

- [Low] The kernel-doc for the new __phy_package_read_mmd_poll_timeout()
  macro in drivers/net/phy/phylib.h says "Returns: 0 on success and…
- [Low] The new exported helper phy_package_offset() in
  drivers/net/phy/phy_package.c computes `phydev->mdio.addr -…
- [Low] net: phy: unused addr and redundant checks in
  __phy_package_modify_mmd()

--

net: phy: add additional helper for PHY package

This commit adds PHY package MMD helpers for modify, set_bits, clear_bits
and poll_timeout. They follow the existing per-PHY helpers. It also adds
phy_package_offset(), which returns a PHY's offset from the package base
address.

> diff --git a/drivers/net/phy/phy_package.c b/drivers/net/phy/phy_package.c
> index 735806c5bea88..d97e636ee85f6 100644
> --- a/drivers/net/phy/phy_package.c
> +++ b/drivers/net/phy/phy_package.c
> @@ -75,6 +75,21 @@ void phy_package_unlock(struct phy_device *phydev)
>  }
>  EXPORT_SYMBOL_GPL(phy_package_unlock);
>  
> +/**
> + * phy_package_offset - get the PHY offset relative to PHY package base addr
> + * @phydev: PHY device that has joined the package
> + *
> + * Return: PHY offset relative to the PHY package base address.
> + */
> +u8 phy_package_offset(struct phy_device *phydev)
> +{
> +	struct phy_package_shared *shared = phydev->shared;
> +	u8 base_addr = shared->base_addr;
> +
> +	return phydev->mdio.addr - base_addr;
> +}

[Severity: Low]
What should this return when phydev->mdio.addr is below
shared->base_addr?

phy_package_join() only checks that base_addr is in the range
0..PHY_MAX_ADDR-1. of_phy_package_join() reads base_addr from the
package node's "reg" property and never compares it to the child PHY's
address.

With base 9 and addr 8 the subtraction wraps and the helper returns 255.
The u8 return type gives no way to report an error.

If that value goes back into the __phy_package_*() accessors,
phy_package_address() rejects it with -EIO. Drivers are likely to use
the value as a port index, though. The later patch in this series, "net:
phy: mediatek: add calibration logic for AN7581", does that in
airoha-ge-soc.c:

  - airoha_phy_probe() joins the package with a hardcoded
    AIROHA_DEFAULT_PORT0_ADDR (0x9) base.
  - It never checks that mdio.addr is in the range 9..12.
  - The offset is then used directly to index shared->transformer_type[4]
    and (*tx_amp_table)[...][phy_offset].

For comparison, mtk-ge-soc.c rejects phydev->mdio.addr > 3 before it
indexes, and rtl8224_get_base_addr() in the realtek driver checks the
range.

Could phy_package_offset() check the range and return an int error code
instead? Otherwise, should the kernel-doc say that callers must check
the result?

> +EXPORT_SYMBOL_GPL(phy_package_offset);

[ ... ]

> diff --git a/drivers/net/phy/phylib.h b/drivers/net/phy/phylib.h
> index c6e26ac6b28f0..73c28183003fe 100644
> --- a/drivers/net/phy/phylib.h
> +++ b/drivers/net/phy/phylib.h

[ ... ]

> +/**
> + * __phy_package_read_mmd_poll_timeout - Periodically poll a PHY register relative
> + *                                       to PHY package until a condition is met
> + *                                       or a timeout occurs
> + *

[ ... ]

> + * @sleep_before_read: if it is true, sleep @sleep_us before read.
> + *
> + * Returns: 0 on success and -ETIMEDOUT upon a timeout. In either
> + * case, the last read value at @args is stored in @val. Must not
> + * be called from atomic context if sleep_us or timeout_us are used.
> + */
> +#define __phy_package_read_mmd_poll_timeout(phydev, addr_offset, devaddr, regnum, val, \
> +					    cond, sleep_us, timeout_us, sleep_before_read) \
> +({ \
> +	int __ret, __val; \
> +	__ret = read_poll_timeout(__val = __phy_package_read_mmd, val, \
> +				  __val < 0 || (cond), \
> +				  sleep_us, timeout_us, sleep_before_read, \
> +				  phydev, addr_offset, devaddr, regnum); \
> +	if (__val < 0) \
> +		__ret = __val; \

[Severity: Low]
This isn't a bug, but the Returns: section doesn't match what the macro
does.

The loop stops on __val < 0, and the macro then returns __val. That
means it can also return any negative errno from
__phy_package_read_mmd():

  - -EIO from phy_package_address() when
    addr_offset >= PHY_MAX_ADDR - base_addr
  - -EINVAL when regnum > 0xffff or devad > 32
  - any error returned by mmd_phy_read()

The text also refers to @args, which is not a parameter of this macro.
It looks like the wording was copied from phy_read_mmd_poll_timeout()
in include/linux/phy.h.

The other new __ helpers point to the __phy_modify_mmd() or
__phy_package_modify_mmd() calling rules. This one doesn't say that the
caller must hold the MDIO bus lock.

Could the kernel-doc list the read errors, drop @args, and mention the
locking requirement?

> +	if (__ret) \
> +		phydev_err(phydev, "%s failed: %d\n", __func__, __ret); \
> +	__ret; \
> +})

[ ... ]

> @@ -179,6 +194,52 @@ int __phy_package_write_mmd(struct phy_device *phydev,
>  }
>  EXPORT_SYMBOL(__phy_package_write_mmd);
>  
> +/**
> + * __phy_package_modify_mmd - modify MMD reg relative to PHY package base addr
> + * @phydev: The phy_device struct
> + * @addr_offset: The offset to be added to PHY package base_addr
> + * @devad: The MMD to write to
> + * @regnum: The register on the MMD to write
> + * @mask: bit mask of bits to clear
> + * @set: new value of bits set in mask to write to @regnum
> + *
> + * Convenience helper for modifying a register of an MMD on a given PHY
> + * using the PHY package base address. The base address is added to
> + * the addr_offset value.
> + *
> + * Same calling rules as for __phy_modify_mmd();
> + *
> + * NOTE: It's assumed that the entire PHY package is either C22 or C45.
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int __phy_package_modify_mmd(struct phy_device *phydev,
> +			     unsigned int addr_offset, int devad,
> +			     u32 regnum, u16 mask, u16 set)
> +{
> +	int addr = phy_package_address(phydev, addr_offset);
> +	int new, ret;
> +
> +	if (addr < 0)
> +		return addr;
> +
> +	if (regnum > (u16)~0 || devad > 32)
> +		return -EINVAL;
> +
> +	ret = __phy_package_read_mmd(phydev, addr_offset, devad, regnum);
> +	if (ret < 0)
> +		return ret;
> +
> +	new = (ret & ~mask) | set;
> +	if (new == ret)
> +		return 0;
> +
> +	ret = __phy_package_write_mmd(phydev, addr_offset, devad, regnum, new);
> +
> +	return ret < 0 ? ret : 0;
> +}
> +EXPORT_SYMBOL(__phy_package_modify_mmd);
> +
>  static bool __phy_package_set_once(struct phy_device *phydev, unsigned int b)
>  {
>  	struct phy_package_shared *shared = phydev->shared;

[Severity: Low]
This isn't a bug, but addr is computed and checked here and then never
used.

__phy_package_read_mmd() and __phy_package_write_mmd() each call
phy_package_address() again. Each also repeats the regnum > (u16)~0
and devad > 32 checks. So the address lookup and range checks run up
to three times per __phy_package_modify_mmd() call. The local addr
exists only to be checked and thrown away.

The commit message says these helpers follow the normal PHY helper.
__phy_modify_mmd_changed() in drivers/net/phy/phy-core.c just calls
__phy_read_mmd() and __phy_write_mmd() and lets them validate the
arguments. It doesn't duplicate the checks up front.

Could this either drop addr and the duplicated checks and rely on
__phy_package_read_mmd() / __phy_package_write_mmd(), or keep the
upfront validation and call mmd_phy_read() / mmd_phy_write() directly
with addr?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216065812.1788737-1-ansuelsmth%40gmail.com
