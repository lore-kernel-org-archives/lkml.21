Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607438;
	b=zW23rVFmuZGHUNYXPDEuUtzxDA8i9vwNTsquZpHOyxEJVDqJGGiZGpGN+44iuoCCMVMV
	 zcKIG0oJyxOfD00i4/I1BMlaYk0+H6Xj5rmn17BwYCHFqI/iLjHgbQ80WpYHuV9zVAk97
	 xze6ceduX/vSNuwVflPiDwHHmupcCQ6bHueMwkeZ9QI4Z5K8as+IyENHjCDEygrZPcnv2
	 LwzMnZ1ouQbZLuhZJbla/sBhffJLObbGipPo7eoTnRptSmwxQqf2jJ1z3Uzc2KxuS7apn
	 NtEffJS3sqtVqtqKrTh5+8/TYSqFMqHl47FXJpZLtVFslIoAQtw5tCn2/RzxwkuryYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607438;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding;
	bh=aV0mQ9OhjjkU2336IV3mf0WQf0gkxZyHFzgjNuGQ+OE=;
	b=dwmb1v0bLtkxg358qigRjBDXS58SSDwyCOvI+C/q9MmTXM0/tjI0mnUv2o1XcvY080+v
	 976GHAjWCLRZAL3b9c0HsRcnhhF9+T8SUZYl+3u2abk5kruPOOX5LSpYKbqLbGtno02Bu
	 dfebwVj0ABVBW2MkzWQ8Coqt4OpNWw3k0DNyp5OTbFupxEHKv+sDPlgGB2r60hvPjfSsy
	 5VGQ5JDqmvX0qp7oYxwcO5ZxLSAG5wNhO7Y3RFFTuTbEWJRhI6416jc0kr+1CEyIw3ney
	 PFD8u5bDp7HI1waQvVvZ7Q6xdqNciNwssOeek0QBS8M8j4LlfkOjX8zFHQVGjPtwUEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b="Ne/ewGj+";
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B7FA606A695;
	Fri, 18 Dec 2026 15:23:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B7FA606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=Ne/ewGj+
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 3AD07806EC;
	Fri, 18 Dec 2026 16:23:48 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OB2K4VXM6ewV; Fri, 18 Dec 2026 16:23:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797607427; bh=mn6OTP52tvkxoiwg1he6cnYsX5pmRBcVLu073m3lb54=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Ne/ewGj+ugbpVTM6ZkxdZcc8E2q7L9pZ3i55z5p6yac5mDYehnrM+uVzLkYfwM7xj
	 WZpILjm99EFv0Ky+alcFv2DTgeMolZdY+VzPES3oY3/+7zcp2tM2vJz0FHHqA3l+0j
	 mGvl/8d8g2sQL7iC7Sihapmf3xlwe/JeJcUNovt1yDuY+mr0l+3OvG2S9pt3KMsUA5
	 B3qoBnQ1lRO+4qF7Lh8Ow394suvbNIXRi5soe/HHcb2BFTtIDqFbI6AKDdTgyHzb+0
	 wOCAw+iy1w3jcm73MTm3dwA+hOIUXcYMz8o6zPMlAKSTVZB/+i7z+SDEk9G6HGr60N
	 KsjI3nX5V+RVg==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 15:23:47 +0000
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
In-Reply-To: <CAD++jLm0ce9NRVY1DnaA4BhsoKZJSV_xNUsBFQiMKjJiQJE8Lg@mail.gmail.com>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-3-adilov@disroot.org>
 <CAD++jLnOAKZ4mk+RDXfDjDbZNvhVeOufY53vt48adRA7Q779DA@mail.gmail.com>
 <db2a003998b317a5cf13a330cd13899f@disroot.org>
 <CAD++jLm0ce9NRVY1DnaA4BhsoKZJSV_xNUsBFQiMKjJiQJE8Lg@mail.gmail.com>
Message-ID: <5a7decf6d032342af3dbf15336cf6aff@disroot.org>
X-Sender: adilov@disroot.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 2026-12-17 09:46, Linus Walleij wrote:
> On Wed, Dec 16, 2026 at 3:36 PM Rustam Adilov <adilov@disroot.org> wrote:
> 
>> >> Add a new interface driver for MMIO connected realtek switches.
>> >> That is platform driver just like realtek-smi but uses the syscon
>> >> to get its regmap.
>> >>
>> >> Signed-off-by: Rustam Adilov <adilov@disroot.org>
>> >
>> > It's really a syscon connection in Linux terms.
>> >
>> > The fact that the syscon is actually MMIO-mapped is an
>> > implementation detail so keep it out of these files.
>>
>> Oh i see. I was under the assumption that since syscon is MMIO-mapped
>> under the hood, the mmio would be more correct and also kind of matching
>> with mt7530-mmio. Though really syscon is there just for convenient regmap
>> initialization and we could just as well use the regmap_config rc (with
>> some modifications obviously). But i am fine with renaming.
> 
> I'm fine with renaming all *mmio* to *regmap* as well if you prefer
> that, the point is that the abstraction is all the driver sees, regmap
> can be pretty much any kind of bus apart from MMIO.

Yeah.. i still prefer syscon prefix as its more descriptive than regmap.

Best,
Rustam
