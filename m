Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796377556;
	b=VtnlcHcEZXaAECwdA+mlTMEVXAO9CmCdjpcEKSMaTAFpQ5vYLdA+BPEsRqorssqxCpd1
	 UlzEX4Io+AfSNlFjXFm6lwmVrz9YRP38uuy94A1vEXJt04q/iHv9FcjMgG6OWXpEuH492
	 B2diAqB6ZE62QYxur3FkEp1nqDKfaeb03j3DK1q6V4t8qgGMYu84A3/B0J0k/jANKt0i+
	 Rjx1uZ/5WO83eXGEaJNIJcSFzG1BPOIxd/IKoI+2t0LJVMyv+nyoO4LccZ8sFPENi+rvk
	 FdiYs1Ol9nKpFn202d3ruA509CucYHAjeGL4Yzq/LCCbl9QgaUEQzXfInccyaVPvm0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796377556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uvMCy8wGMtNKdz1YFf2E+Hkxaq1SGVEQlHKSK/0T/W4=;
	b=Bwcm7AYOp4cB9E+rR/9UE8UVsYuHdVV3B58HBM7WwnssnL0iYXa/ZakPSEn/d3A1yzBs
	 DhEcLaW/Rh9did3f2lpkeGLoIK1CdPdBWYUmE4FIF9RXPMuTqySUHL5UlQeQnRPmlVuPr
	 8rrnlfRfjSFasAVUjeESX65FjFaNDDJV+eHUsRD4EE9Xw6ckKA77pBmBZwQnFLiY2hPQ5
	 iUXAme0r8nCMGaVF+5Zfq33II2Z+NabUP3SrW6k3CvqRFf+YoU4K7wBMbgYvwBYGAg5GC
	 4TPlwVRFIG2mqsOI5/8Di+4sVYSPlbCk8j3qg/hiiF6/EHUjZOST9+F3OYawevhZqAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVbPpJ7W;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A4F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:45:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A4F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kVbPpJ7W
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so6047365e9.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796377554; x=1796982354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uvMCy8wGMtNKdz1YFf2E+Hkxaq1SGVEQlHKSK/0T/W4=;
        b=kVbPpJ7WuB9L2Et6XtQW9mmlUBaxt3YGWPSdAxv6U0CjVm4nuEDTYCWlLXQDES3J0h
         gza/S5v6A/9nDs05JjbyNcSgRLb1S080Rny93Gbz26YgsqxHG5u6zq9/B8WNlZFmEi9O
         t6MOKyVhJifbkMwVELS5X0Wckem9YuigYJLHGCYODKMJIiJ64VohIBlOzMrNGWpF6Il6
         LA0ZQlavftUQmXwvrlGbaOjCK4YPMuBPxJyaLIJitxgRBSjosvtKt63ciBAvPjG91CHE
         atY3SpQZ5WJfL5nHqxDmln819+HgxtkdtnRTMlK8w7N0J0VkQ6fji4p3fB+vvULZBD5l
         p+0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796377554; x=1796982354;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvMCy8wGMtNKdz1YFf2E+Hkxaq1SGVEQlHKSK/0T/W4=;
        b=VaYFlbFY6/CWvCmIH7KkuFdaZxPXya8yENUp2hw0zyta7yN2ch0uEwDu+aiyoiy5b/
         NWSDjMZqi+Ts7UK59s1yZCUIofcyzcE+y9pEmUxfXpsy9mesHpRv2jT7L2AWnNWu6G5Q
         sqrU3qkSFJeifsTEa2qnIAn0evZ3ockI445CYsTdDMgDcMiyOqfEtOCCSFWLQ5ZohSpu
         1ow8WDJ3DWcMCml3Yw9LQXvQYqGmd2aeDF3KAo2um5D7EXxGfoF2H8oXCFH6gxHZBZUG
         dOPsu8xHn+9uDrKTZOomGLuoQgdLHhg/HRWUzOO6tPQ6zNLNSdctZ/0T6eDAbNBbSBPG
         J3JQ==
X-Forwarded-Encrypted: i=1; AL+hErHpIGVU2nkneI+ZGuD3u8/X6UJ3KBRzbOBtKAaQd0hV8zkznLOHaDBp1+42y8DC/Sa6ixx5sOCoNM/95x4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cqGLo7rnkSMzEPO/T+pmLH+l05AIEguRX7cDe+dZ9EST2Z8O9
	glUXfYdTTjATp1MpgcaFgjzHs1bf+M5qw/XzKxwuEa/3rCOiE91ZKvuA
X-Gm-Gg: AZFdTZcf7Uyh7L8BJjDEQgx09gbbdJOxjP4nDC2NdBpQnL3Y9ZZKvWyN2FEcxHScZYN
	tApAKyQqU8TQAtPhlNF7DhHGoJ2adPFy1K5x1778JGtiYrkcDh60v9USWT7i4PDvzkAwnYf1ES4
	9oMcAyzbBg5RFLRxWwj5wW1zwl/ti70735PktPF9KXAZnGK3SWfKMkr05zDCaF7JIavgwJFQYGZ
	DUsykJ4TqNfUBQfmTh2mVpotdUInq5gHE8By7ZF0ekY5CE79BcIO8evyIlCuS34LSCF8qeKfhKh
	CTtk9N/8fN/Cwm+v+h5Z9mFbA7wWDxZJp9sshF3ALyO9QL7VD/Zc7JVLHLRfK6ma704Ont5B4Sp
	mxfHLphPgX2EJcNeKienWSKZgos39tB16PWuwfqbbP2GEvLN+qAFBFjugfGtRcfUol0F5us8oHo
	SZzJu7MLloSpKzho4c58tl/eMdBEYfr1keixMk5gxoMNEDf0naeNyCAfpjm4aDaaRTKCLPmDZH2
	X3RZ9NH5gzzGjDdIqMdkGnmgAMVq7sjNu9pVnnWDs0m3Uct7I7W1h1TGXXCfHUbQvYEs1jdA9sJ
	OXooBsnmOww+Jp6tzh0UA0hJhf6rzzZhlllBbTjUib7K7oj+sjoBi5DLm0UWojGC
X-Received: by 2002:a05:600c:354f:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bbeb8d0d7fmr24380395e9.34.1796377553701;
        Fri, 04 Dec 2026 01:45:53 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea25ce51sm42637355e9.5.2026.12.04.01.45.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 01:45:53 -0800 (PST)
Date: Fri, 4 Dec 2026 09:45:52 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Alexey Charkov <alchark@flipper.net>
Cc: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, =?UTF-8?B?UmFm?=
 =?UTF-8?B?YcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit
 <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Ryan Leung
 <untilscour@protonmail.com>, Ricardo Pardini <ricardo@pardini.net>,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/5] net: of_net: Derive MAC addresses from a unique
 device ID
Message-ID: <20261204094552.62ffd53b@pumpkin>
In-Reply-To: <20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net>
References: <20261125-rk3576-otp-cpuid-mac-v5-0-b3125c9a5fc8@flipper.net>
	<20261125-rk3576-otp-cpuid-mac-v5-3-b3125c9a5fc8@flipper.net>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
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

On Wed, 25 Nov 2026 23:36:40 +0400
Alexey Charkov <alchark@flipper.net> wrote:

> Bootloaders on several platforms derive a stable MAC address from an
> identifier unique to the chip, such as a SoC serial number in OTP
> memory, so that boards without dedicated storage for an address still
> get a persistent one. They patch the result into the device tree they
> pass on, which leaves kernels started any other way, e.g. straight from
> the SPL in Falcon mode, with a random address changing on every boot.
> 
> Derive the address in of_get_mac_address() instead, as the last resort
> after any stored one, from a "unique-id" NVMEM cell. Doing it here
> rather than in individual drivers lets any controller with a device tree
> node use it, including PCIe ones. Pick the derivation by the compatible
> of the referenced cell, as the algorithms differ between vendors, and
> index the addresses by the device's "ethernetN" alias, which is how the
> bootloaders assign them to interfaces.
> 
> Start with Rockchip, whose bootloaders hash the CPU ID as a lowercase
> hex string with SHA-256 and XOR the index into the last octet. Follow
> U-Boot's rockchip_setup_macaddr() exactly, so that both yield the same
> addresses.
> 
> Suggested-by: Andrew Lunn <andrew@lunn.ch>
> Signed-off-by: Alexey Charkov <alchark@flipper.net>
> ---
>  net/core/of_net.c | 105 ++++++++++++++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 103 insertions(+), 2 deletions(-)
> 
> diff --git a/net/core/of_net.c b/net/core/of_net.c
> index 93ea425b9248..1f9858d2d444 100644
> --- a/net/core/of_net.c
> +++ b/net/core/of_net.c
> @@ -4,7 +4,9 @@
>   *
>   * Initially copied out of arch/powerpc/kernel/prom_parse.c
>   */
> +#include <crypto/sha2.h>
>  #include <linux/etherdevice.h>
> +#include <linux/hex.h>
>  #include <linux/kernel.h>
>  #include <linux/of_net.h>
>  #include <linux/of_platform.h>
> @@ -97,6 +99,99 @@ int of_get_mac_address_nvmem(struct device_node *np, u8 *addr)
>  }
>  EXPORT_SYMBOL(of_get_mac_address_nvmem);
>  
> +#define ROCKCHIP_CPUID_LEN	16
> +
> +/*
> + * Rockchip bootloaders hash the CPU ID as a lowercase hex string with SHA-256
> + * and XOR the index into the last octet, see rockchip_setup_macaddr() in
> + * U-Boot's arch/arm/mach-rockchip/board.c.
> + */
> +static int of_mac_from_rockchip_cpuid(const u8 *id, size_t len, int index,
> +				      u8 *addr)
> +{
> +	char hex[ROCKCHIP_CPUID_LEN * 2];
> +	u8 digest[SHA256_DIGEST_SIZE];
> +
> +	if (len != ROCKCHIP_CPUID_LEN || index > U8_MAX)
> +		return -EINVAL;
> +
> +	bin2hex(hex, id, ROCKCHIP_CPUID_LEN);
> +	sha256(hex, sizeof(hex), digest);

If you are going to use sha256() (or pretty much and other hash
function for that matter) you might just as well hash the ascii string.
sha256() does seem a little excessive, jhash() would do even though it
only returns 32 bits.

> +
> +	memcpy(addr, digest, ETH_ALEN);
> +	addr[0] &= 0xfe;	/* clear the multicast bit */
> +	addr[0] |= 0x02;	/* set the locally administered bit */
> +	addr[5] ^= index;

That doesn't look that good to me.
Setting the 'locally administered' bit doesn't really help with uniqueness.
There certainly used to be plenty of physical ethernet cards that had
'locally administered' MAC addresses burnt into their EEPROMs.

It would be better to use the same OUI (first 24 bits) that Linux uses
for 'random' MAC addresses - just with a random number that is fixed
for the specific hardware.

IIRC 'locally administered' addresses mostly exist for DecNet where the
MAC address was set by the local network administrator and was used to
allocate a 32bit value that identified the machine (cf an IP address).

David

> +
> +	return 0;
> +}
> +
> +struct of_mac_unique_id {
> +	const char *compatible;
> +	int (*derive)(const u8 *id, size_t len, int index, u8 *addr);
> +};
> +
> +/* Derivations by the compatible of the unique ID cell */
> +static const struct of_mac_unique_id of_mac_unique_ids[] = {
> +	{ "rockchip,cpuid", of_mac_from_rockchip_cpuid },
> +};
> +
> +/*
> + * Derive a MAC address from a "unique-id" NVMEM cell the way the cell's
> + * binding defines it, indexed by the "ethernetN" alias of the device, as that
> + * is how bootloaders assign the derived addresses to interfaces.
> + */
> +static int of_get_mac_address_unique_id(struct device_node *np, u8 *addr)
> +{
> +	const struct of_mac_unique_id *entry = NULL;
> +	struct of_phandle_args cell_spec;
> +	struct nvmem_cell *cell;
> +	int index, alias, ret, i;
> +	size_t len;
> +	u8 *id;
> +
> +	index = of_property_match_string(np, "nvmem-cell-names", "unique-id");
> +	if (index < 0)
> +		return -ENOENT;
> +
> +	ret = of_parse_phandle_with_optional_args(np, "nvmem-cells",
> +						  "#nvmem-cell-cells",
> +						  index, &cell_spec);
> +	if (ret)
> +		return ret;
> +
> +	for (i = 0; i < ARRAY_SIZE(of_mac_unique_ids); i++) {
> +		if (of_device_is_compatible(cell_spec.np,
> +					    of_mac_unique_ids[i].compatible)) {
> +			entry = &of_mac_unique_ids[i];
> +			break;
> +		}
> +	}
> +	of_node_put(cell_spec.np);
> +	if (!entry)
> +		return -EOPNOTSUPP;
> +
> +	alias = of_alias_get_id(np, "ethernet");
> +	if (alias < 0)
> +		return alias;
> +
> +	cell = of_nvmem_cell_get(np, "unique-id");
> +	if (IS_ERR(cell))
> +		return PTR_ERR(cell);
> +
> +	id = nvmem_cell_read(cell, &len);
> +	nvmem_cell_put(cell);
> +	if (IS_ERR(id))
> +		return PTR_ERR(id);
> +
> +	ret = entry->derive(id, len, alias, addr);
> +	kfree(id);
> +	if (ret)
> +		return ret;
> +
> +	return is_valid_ether_addr(addr) ? 0 : -EINVAL;
> +}
> +
>  /**
>   * of_get_mac_address()
>   * @np:		Caller's Device Node
> @@ -108,7 +203,9 @@ EXPORT_SYMBOL(of_get_mac_address_nvmem);
>   * because that is the default address. If that isn't set, then the obsolete
>   * 'address' is checked, just in case we're using an old device tree. If any
>   * of the above isn't set, then try to get MAC address from nvmem cell named
> - * 'mac-address'.
> + * 'mac-address'. As the last resort, derive one from an identifier unique to
> + * the device in an nvmem cell named 'unique-id', if the way to do so is known
> + * for that cell.
>   *
>   * Note that the 'address' property is supposed to contain a virtual address of
>   * the register set, but some DTS files have redefined that property to be the
> @@ -142,7 +239,11 @@ int of_get_mac_address(struct device_node *np, u8 *addr)
>  	if (!ret)
>  		return 0;
>  
> -	return of_get_mac_address_nvmem(np, addr);
> +	ret = of_get_mac_address_nvmem(np, addr);
> +	if (!ret || ret == -EPROBE_DEFER)
> +		return ret;
> +
> +	return of_get_mac_address_unique_id(np, addr);
>  }
>  EXPORT_SYMBOL(of_get_mac_address);
>  
> 

