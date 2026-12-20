Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784760;
	b=0SB3wAdl77ivit0/0sCTHJjZ2p56Q5sjDZ9jl5BEHrSSZtwCGU9RwCrHgyghRgasff88
	 fCPzfRm12E7l//RapOKY55k0hFuFzReqVSV98/bgyaKwjlUwORDZ8Jt+T8s6I1ERRyayB
	 4x1J/wTz/v1fJE0PzUYYZZYRhQIXcES6J9hXd5f5bXbAIPqsPU3WhtREC8EQwIclXR6vK
	 g48DMKKTlL9+xiImZRf/eBWdfagW+yKq/PyKdp8084eE7RsuF6SnQ6Oi6LhjXL2wX7KT1
	 JQA+lzlP4brVlyQeFanyT25Je4yR8HbhlYIgLhK7MeNsjFZ4N9uFeWSRrn/p+R9nlAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784760;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=erWFhU1TxXOmV6+aoxuC9qc1z6HFqCd2B20XiZVsAdA=;
	b=wtcZJUQ6sZ5Ww9408s9tptFaErxNF4OaIuPZklgPjyL+Xgjro2ZBe5l/1bCyzobmHeRT
	 Lebes9+tmkFyQp75eiFEpD03nmitIAd78oMzo3+cLu2R41XBqLE9IUcw/YmX3x/J3t4CD
	 /cISRDuE/JYT1YcMnCQwOY0G+fGYn3G2fs+RSJj6YKPuIgtSha6oSAgF6W0k4AdAGVDQ7
	 YAlrIoSrvncNc6C79B75pV6nSfauzsdDOqhxZhspL67wnl2jmMs3YVHpaSISW6eyaPyor
	 3JvAlLg5iyTud3Ixfv00/+qYyEDligHa7dluSGUBeYWaxZt8vJK880GdJ9jSPXbnnCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7ZAlYQL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55951606A325;
	Sun, 20 Dec 2026 16:39:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7ZAlYQL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 444911F000D9;
	Sun, 20 Dec 2026 16:39:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797784759;
	bh=erWFhU1TxXOmV6+aoxuC9qc1z6HFqCd2B20XiZVsAdA=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=m7ZAlYQLnMZRa6xzCjUbY2ndvbxJqOEkMjHIeBaw1H6wG4CMeWJHphySOhFRwYH4i
	 N3gcwele39B+V6Rt8QKpkgWmOH4R+VEn0N9teHbbHpvjh1eKpwmFa099p58iuz6UsR
	 p0ebkcjVLciESey9DcfwS9WvRghPVmcP4NIT4C6B+ZstHo76sK9A/cto5k7TWT7hNv
	 lxoHsC9qmFBa9MldvstXawuARNIJsNceq/RqpEm99jgXj6RkTKDPYijFlwej+QwRGY
	 F/yOAUIkjF/Nl/HnZ8oAQEzrpj9oK4xCL+30i/YhT+ML61QAk5Vad2mInY9gDso25B
	 qidvR6XLaacvQ==
Date: Sun, 20 Dec 2026 08:39:18 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Wadim Mueller <wafgo01@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>, "David S .
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Florian Fainelli
 <florian.fainelli@broadcom.com>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jie
 Feng <hjf3108@gmail.com>, Rajashekar Hudumula
 <rajashekar.hudumula@broadcom.com>, William Zhang
 <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, Kursad
 Oney <kursad.oney@broadcom.com>, =?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=
 <rafal@milecki.pl>, Russell King <linux@armlinux.org.uk>,
 bcm-kernel-feedback-list@broadcom.com, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v5 0/2] Add Broadcom BCMBCA SYSTEMPORT driver
Message-ID: <20261220083918.409c8d44@kernel.org>
In-Reply-To: <20261216214012.273316-1-wafgo01@gmail.com>
References: <20261216214012.273316-1-wafgo01@gmail.com>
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

On Wed, 16 Dec 2026 22:40:10 +0100 Wadim Mueller wrote:
> This is a driver for the SYSTEMPORT Ethernet controller in BCM47622
> (BCM6755 on ASUS RT-AX56U). UniMAC is like in bcmsysport, but the DMA
> engine is different, so it is a new driver.

We're wrapping up the 7.5 PR and this series didn't make it (other than
the AI feedback it'd be great to get Florian's ack). Please try again
after net-next reopens
-- 
pw-bot: defer
