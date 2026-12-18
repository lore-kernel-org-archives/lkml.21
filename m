Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555139;
	b=ZKfjZbt6vwoh5NwCX4Vvf3BxQxj+Bk7rlR4VkeQ6Ql+1kMlY9h3dmGU02FdVzZQnvTGh
	 RgiHjHqR8erMmK00cIWkIOBwyTXE2I9vJbe6tQLrqeee8Sb17x7EqcivtNf+hfCd45Ide
	 hcDhhz5yrFhmCV5OTX87lxPcI0TT9U0iXL7kO1Syn3tySdEKjDCkW1W7lkf98DpLuubT4
	 UUyWJ5MJOZlEGswEiWkLrKRRfyJbmE7vfiQS+5cvQwQnFJSNeGl5N7ZMbcq9gPyH8nwCk
	 oFvHZ2I2xERjoQDaBXtuADf42RzP8gDdYsXaoHIcexnrLXTVBObvPlJbxISJrYJIDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555139;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QLhbYh+qBt5dlmEvh9eY99c/+dewmLCAQUaDW07iq3Y=;
	b=xk6U/xiceWYfViHS+0oT309t7QoQiqOkS4FGdz2Usj/aKC3YgfrrOUM99Zg461WrvSsR
	 6bU4dJDJtVfj0QV6sBcWD0AGPwuhtFsEhCe0Zo6pd5kpdINtpCxzFZmDc8Du3kXWOmoCw
	 FTqcQNBLnd3yzhWY6TAi3/B9d5DYDoLNsEvH7m5kdjzDOnPTsmLT/msYzw71kpcVHecMx
	 N+fHqGxMLkMKIC+caDqZWo02vbQHn4d7PTqNvU3QNrcfYnluu8fpgS4oWX7Xb0iW26+eA
	 AVBJr9EDFGAbGkzcuJrdXjgqVZYx4kbdaejC8pU2cHa8qqF6YLRe3kyQITmHiWA60GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T93jRfmR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D387606A31D;
	Fri, 18 Dec 2026 00:52:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T93jRfmR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79B821F000D9;
	Fri, 18 Dec 2026 00:52:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797555138;
	bh=QLhbYh+qBt5dlmEvh9eY99c/+dewmLCAQUaDW07iq3Y=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=T93jRfmRQkmoJ76Pd6AhLBeGb0vQuCreRxrapByVYoVGTqFT9GiIMJlI0GoVCbPQZ
	 08IWgHVaca8eudXlULzbK+UY+EneHjWrg66H/XeB61l5T6+CShBKLkNeQVuSvuH4Wk
	 AUK/sRiZVIwyuvVh7dgITfdQzFeNGud800Srxk/vk4jLV4b94Z8qf7IeoDdOxRAS4/
	 Yes48VqDR4tx38Uzn5WLQrf1kA82kHspaWGfFWtaeh69QlbcQxykL2tXndcQ82UsqM
	 dISQeFQrPZkFOPaa3D+lS717UCtiI64bYTB3lwrld6BK98jrZ9X9rpuQH2liF57meQ
	 TlgdQ4VNeyMSQ==
Date: Thu, 17 Dec 2026 16:52:17 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, rosenp@gmail.com, =?UTF-8?B?UmFmYcWCIE1pxYJl?=
 =?UTF-8?B?Y2tp?= <rafal@milecki.pl>, Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 linux-kernel@vger.kernel.org (open list)
Subject: Re: [PATCH net] net: bgmac: unregister the fixed PHY on probe
 failure and removal
Message-ID: <20261217165217.2ae7b91b@kernel.org>
In-Reply-To: <20261120003044.2366432-1-florian.fainelli@broadcom.com>
References: <20261120003044.2366432-1-florian.fainelli@broadcom.com>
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

On Thu, 19 Nov 2026 16:30:44 -0800 Florian Fainelli wrote:
> bgmac registers a fixed PHY, either for a chip without a PHY with
> bgmac_phy_connect_direct(), or through a fixed-link device tree node with
> of_phy_get_and_connect(). The error path of bgmac_enet_probe() and
> bgmac_enet_remove() only call phy_disconnect(), and
> bgmac_phy_connect_direct() does not release the PHY when connecting to
> it fails. The phy_device is leaked, along with one of the limited number of
> fixed PHY ids, which can make a later probe fail after repeated rebinds.
> 
> Unregister the fixed PHY after disconnecting from it, in the same way
> as other drivers do, and when connecting to the PHY fails.

Looks like this fell between the cracks.
Applied now, sorry/thanks!
