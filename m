Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.21.23.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445280;
	b=D+UAMiTzFhkk+rH22EtkZPcePXLnXj1yj45l4uyivS6JqQCGzcpQ6SegtOx2uxy7Wu9u
	 Kb4atQnfayNhmbusZiN01j/y+L7Vg0A33R3v+MNeAq+Ur6lDjbjlLnwZMxPQE76yXjMFF
	 4dizfqQGPkcMbKyaipN0GG8mKcsKXKLNFvStd0ulVUbAzNo6djf2zzQdq6pt7Bfk55aUe
	 1hLz96oYlsHiSZYRPO+kxbzgUMGCr8PvFSAWDFzMCVYjKgknjr9AwLQP881xuT7Fx8tmq
	 cZ2uMliha3G0ZOvu1gXhn2+Tn6FXtz1aJmkPdfbc5/v8G/FddjTpm6IZ/qDf8vJny2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445280;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 MIME-Version:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding;
	bh=QscDFNqg7brroZGW+QSUWXxrApq2QfcPfHT2jgxDCF4=;
	b=OqJGuNZKNca5ly5j5DBqJsMH7msjelPphWF3DkhgN9aG8MbiYjwlFQwtB1FF11iIXWSL
	 Y2QTOp2xh3wDbSpmh8Ss9b+ItxL+BZm5Yfua4HCBLpScWJ6MoT9GUNqX80DM9p7+lz31E
	 JQBp+toZbT5ZFTvU1d/LWiaCKJp2CA3AHkP8lBcOISFbPJPJprI5+oIUGwaQJ4iE5Xqv1
	 cKz7cUbY2WP3C9qZ+WGtWj+Zzr7AdzIu9Wox/O8EhZ9RkuuE3/dAc7i0UJBj7smsJJwW2
	 B6WEe7KTGGQXvsnzpZc9nvfBiTnjEScm49U5Uj46Cj6LKj4nB3YHdbi76y9OoWtZYsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=disroot.org;
	spf=pass smtp.mailfrom=disroot.org;
	dkim=pass header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=fRhBYoam;
	arc=none smtp.remote-ip=178.21.23.139
Received: from layka.disroot.org (layka.disroot.org [178.21.23.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDDA5606A326;
	Wed, 16 Dec 2026 18:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDDA5606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=disroot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=disroot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=disroot.org header.i=@disroot.org header.a=rsa-sha256 header.s=mail header.b=fRhBYoam
Received: from mail01.layka.lan (localhost [127.0.0.1])
	by disroot.org (Postfix) with ESMTP id 20E6280775;
	Wed, 16 Dec 2026 19:21:12 +0100 (CET)
X-Virus-Scanned: SPAM Filter at disroot.org
Received: from layka.disroot.org ([127.0.0.1])
 by localhost (disroot.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id p2EK5ffbOyvl; Wed, 16 Dec 2026 19:21:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=disroot.org; s=mail;
	t=1797445271; bh=Y4+w3BbtK+X0qJQs5rrU0ZeXs9pZfH3UhBz///RbdOM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=fRhBYoamPdK6+oC4/P3RmwtI29SehlT3VcYaODOnmsNFWD42XHSxUvm1jIOWcM6BI
	 c/hUtQFuQli3ZaBLNdAr5xKWFu3oDu4zjWRDFArx+NBu1Xq82HMO8cb4l9dopWb/Rs
	 Dd4rC8MmSUifEHix6HVy0rWxS7pfF+w1wx8dK3XQYZ6cja0ASKDfdbsg4c01jkIplO
	 zHg1yXGaO8g6Mp+l7mSpaB63e6wYz3szVE7UnmwFKO6cUbeSAXO5/FNyCjzU1AKnuc
	 K5WZDnnryrm6qrgSocHwTRzN/Vb0LERTWXFnz6+Wj04YdotNXcR2EvMwNphPuEPyG1
	 0qHGd1hVw/1aw==
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 18:21:10 +0000
From: Rustam Adilov <adilov@disroot.org>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Linus Walleij <linusw@kernel.org>, Luiz Angelo Daros de Luca
 <luizluca@gmail.com>, =?UTF-8?Q?Alvin_=C5=A0ipraga?=
 <alvin.sipraga@analog.com>, Vladimir Oltean <olteanv@gmail.com>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub
 Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Heiner Kallweit <hkallweit1@gmail.com>, Russell King
 <linux@armlinux.org.uk>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Taiga Ogawa <zectaiga@gmail.com>
Subject: Re: [RFC PATCH v2 net-next 1/6] net: dsa: tag_rtl8_4: add support for
 RTL9607C tag variant
In-Reply-To: <775b5c14-f21b-4cd2-ab52-17bad95bb8b7@lunn.ch>
References: <20261213174812.54542-1-adilov@disroot.org>
 <20261213174812.54542-2-adilov@disroot.org>
 <7482ab00-16ac-4335-990a-812f0c4cedb9@lunn.ch>
 <18f875f55868396d0849392ec30c5b47@disroot.org>
 <775b5c14-f21b-4cd2-ab52-17bad95bb8b7@lunn.ch>
Message-ID: <b1a1a009f688121ac4580c3a174bf3fd@disroot.org>
X-Sender: adilov@disroot.org
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On 2026-12-15 23:07, Andrew Lunn wrote:
>> Oh yes... i found about this soon after from sashiko review. Clearly i
>> shouldn't have blindly trusted myself to spot all build issues without
>> compile testing it first. I spent some time yesterday trying to make
>> backporting this patch series work on OpenWrt so i can actually build
>> instead going back and forth with local files like it was originally.
> 
> Ideally, you should be testing net-next. 

The upstream kernel doesn't support rtl9607c platform (yet) if that is an
acceptable answer. And also i have only ever compiled kernel from the OpenWrt
environment and no nothing about compiling kernel by itself if that is what
you mean.

> Are there other things
> missing from the kernel which stops you running OpenWrt with net-next?

It was just a painful semi backporting of stuff that this patch series
touches around, like dsa tags in include/net/dsa.h and net/dsa/realtek
and because um.. 6.18 kernel.

Or i guess if you meant the other way of running OpenWrt on 7.4-rX from
net-next tree, i am not sure how possible that is... for me at least.

The only clue i have is from the ongoing discussions [1] on poring to the
next LTS (either 7.3 or 7.4) and it is way over my head.

But do I hope it is fine with simply backporting this to a latest OpenWrt
and testing it like that. Next best thing i can is testing on 7.3 thanks to
Jonas Jelonek work in [2].
 
[1] https://github.com/openwrt/openwrt/issues/25693
[2] https://github.com/jonasjelonek/openwrt/tree/realtek/7.3

> 	Andrew

Best,
Rustam
