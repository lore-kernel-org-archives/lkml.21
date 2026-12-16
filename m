Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431808;
	b=4BJQRMkRoIIRLcAuKMS5ZubZCvTRHhMUvgoqpGfJjBaZyM00uQX7MAUWSV244PeubtGe
	 jXp23/WhCt0TJQhrcN7MtCyEwLnmkP5XxT0FP/kjYkqAdcEQzqnZ1/u/IRUE9j3qsltAQ
	 ucj1UdyAsDBdum9KN+sxOY7EQyigzZhjxK+4W0PzV2NR2j4Xm0gFGC8gFL0xu1FESv5XW
	 TvGEBIytTIIeWl8RZtxqteNaF514xdM9uOeRR1+gSdWiztbJjaWfD7o+dFYfODoUx602K
	 rbN8OL/EECOxkx++zF7IPgXVPp6lgMDsRQazuN4nZhPzP4KodpM7hoP9SU0myHtZxTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431808;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding;
	bh=V4SNfgBdZwzA9lgLZhvdoWPJESLHf1qKwHenhFD40vc=;
	b=FrQ5P1OQajjkoOJU4Ixo6jlklhGJjE4ZAbkG0cY5z4XNVUyafKSyrRHFze7j/E8ja+BF
	 ZxliGEuuidHkltZVZmE2JEB09995M3l1FMl19ZiM8S48//+Xe3zrBiPy/fWnmyzo4F2zY
	 bt84Vapy10GUvgYVEDzPcjVobIWxerF5C8S52Yj37FghOcGH28QjldxFAHbmM1qWjW0KQ
	 zQyu+M95rTBnwtUtJRguKnSdgEZIXdRkIITDXXCYobQRFR+yDGK7Mr9moMN7MYMU2YK2U
	 A1sw6TWs6jyOvcAjxY5dirTFvO62Qx+Zr79SscGXr6DgdLJWUWFmw58ifiE/TRcGWQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=GbaLNX1U;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A3F606A31D;
	Wed, 16 Dec 2026 14:36:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A3F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=GbaLNX1U
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id D442182EFC;
	Wed, 16 Dec 2026 15:36:44 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LddQ9fo9F4y0; Wed, 16 Dec 2026 15:36:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797431804; bh=pgFAIojiTwKZiJ8IzOPkhrEHNcefRrQIyaGPF9R+buo=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=GbaLNX1UtsapIR9rJ3EaxXYtQQofqlVmR6vj7Y2etSJmbtzc2eam1I276Xce9rfjq
	 AwtzFSBzJF2jz7NuI4/w3ftObRQ9FlsCsJojGfbEkicslThTW5ap9x0mu8jU2HibDF
	 bo436xWsnba6spi+WrcT+AyKVwROHE6IrMkPcsopWYzSdt1p8ARBNOsGHlQSpT5/Rd
	 Eu6+iOVr8iqIdX5DO0Y4IJS0Mtzx1Rh2un4/2hBDUrgQMrWYKayzGSd4x9o9zY+W2+
	 UPAIG+A3MDj0BeyP8sTDtFbAcip24WJnk08T4tGgjgU7zWUnbn3/5ETyiUSjyyit14
	 gwswcgerBRZuQ==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 14:36:43 +0000
From: Rustam Adilov <adilov@disroot.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Luiz Angelo Daros de Luca <luizluca@gmail.com>, =?UTF-8?Q?Alvin_?=
 =?UTF-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>, Andrew Lunn
 <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
 <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 net-next 2/6] net: dsa: realtek: add new mmio
 interface for drivers
In-Reply-To: <CAD++jLnOAKZ4mk+RDXfDjDbZNvhVeOufY53vt48adRA7Q779DA@mail.gmail.com>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-3-adilov@disroot.org>
 <CAD++jLnOAKZ4mk+RDXfDjDbZNvhVeOufY53vt48adRA7Q779DA@mail.gmail.com>
Message-ID: <db2a003998b317a5cf13a330cd13899f@disroot.org>
X-Sender: adilov@disroot.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026-12-16 08:19, Linus Walleij wrote:
> Hi Rustam,
> 
> thanks for your patch!
> 
> On Sun, Dec 13, 2026 at 6:48 PM Rustam Adilov <adilov@disroot.org> wrote:
> 
>> Add a new interface driver for MMIO connected realtek switches.
>> That is platform driver just like realtek-smi but uses the syscon
>> to get its regmap.
>>
>> Signed-off-by: Rustam Adilov <adilov@disroot.org>
> 
> It's really a syscon connection in Linux terms.
> 
> The fact that the syscon is actually MMIO-mapped is an
> implementation detail so keep it out of these files.

Oh i see. I was under the assumption that since syscon is MMIO-mapped
under the hood, the mmio would be more correct and also kind of matching
with mt7530-mmio. Though really syscon is there just for convenient regmap
initialization and we could just as well use the regmap_config rc (with
some modifications obviously). But i am fine with renaming.

>>  drivers/net/dsa/realtek/realtek-mmio.c | 84 ++++++++++++++++++++++++++
>>  drivers/net/dsa/realtek/realtek-mmio.h | 29 +++++++++
> 
> Rename these to realtek-syscon.*
>
>> +config NET_DSA_REALTEK_MMIO
> 
> NET_DSA_REALTEK_SYSCON
> 
>> +       bool "Realtek MMIO interface support"
>> +       depends on MFD_SYSCON
>> +       help
>> +         Select to enable support for registering switches connected
>> +         through MMIO.
> 
> through a syscon.
> 
>> +realtek_dsa-$(CONFIG_NET_DSA_REALTEK_MMIO)     += realtek-mmio.o
> 
> Dito.
> 
>> +#include "realtek.h"
>> +#include "realtek-mmio.h"
> 
> Dito.
> 
>> +/**
>> + * realtek_mmio_probe() - Probe a platform device for an MMIO-connected switch
>> + * @pdev: platform_device to probe on.
>> + *
>> + * This function should be used as the .probe in a platform_driver. After
>> + * calling the common probe function for both interfaces, it calls a common
>> + * function to register the DSA switch.
>> + *
>> + * Context: Can sleep. Takes and releases priv->map_lock.
>> + * Return: Returns 0 on success, a negative error on failure.
>> + */
>> +int realtek_mmio_probe(struct platform_device *pdev)
> 
> realtek_syscon_probe() etc.

Acked to all these.

> Also look into Sashiko's ramblings.

Yup. Already looked a them and fixed a few things. Some need a reply that
it is not the case and some i still can't understand like dt-bindings
which i may need some help with.

> Other than that it looks fine!
> 
> Yours,
> Linus Walleij

Best,
Rustam
