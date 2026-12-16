Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385213;
	b=VbHIssnsugKdcIoqnxKJ921b9yA20BqPRyltjBFMQhw5RT7fYCDdJpA/cw9PUriGoarj
	 x53D6gHdxPMenKbfIqPs89/Gty2MpiWneW2PUU7VTkacXsYkZsG2hgjvwCr5nsZwqVRgN
	 M7EzV1mCJ3AbI6fOSDq0CtKLr+bHmKyFUYeeyHMfGTkNb+FlRh1+QmIShlLgcM5uKNUpT
	 tIZDUOPYMofCP8y4wrJxj0iy3jwmv7gsF7fcsn7FumK5j6UDcQRFFacNZFGhkW+bC+Bnz
	 jORZvtJOpNKNT9ElbHDW8y1KBs9ujV919CsZtESUdp7hITREDYc+OsgXR96poHyaTcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=2yhorF1D7x49jc6OG7GYlOJoOgGlaGbA39/E0N/Wzng=;
	b=b83jxn964WcxctDZ/DIQkH/N6cHSGPd50DZZcI3/gsiw2Qfzw/YeBP6mc1ZtN11cCWbC
	 o+XU5HU2AIDt0hkXJmFhB7h/vyr/J+ESE4KRYhyTKQGiMKsBCyePQBAhILV2y+5i7dxOC
	 hGfqRDxJrqE0uP68KLbbOIE1t1buCpXm/tsQh9iKVB+aQ1lETEMui9qFenlKOyNhSu+GU
	 YcuaDA3ucZzOIfYJeWZ7NftC0R/AOj9YNfaSWBgfAim/+ch2JwLuEsPHnCfsEXQhY0I+2
	 aWr2ywkxLmB6mwsNqMRnGbLqti5c2UIAJtqMCUsdE0ONeo43M+Z5LPxlcJ/9mpuBGVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXZ4Zi4f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C244B606A31F;
	Wed, 16 Dec 2026 01:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXZ4Zi4f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 617A41F01562;
	Wed, 16 Dec 2026 01:40:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385213;
	bh=2yhorF1D7x49jc6OG7GYlOJoOgGlaGbA39/E0N/Wzng=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kXZ4Zi4fc5aeVuvdbkj0wwiY5nggfUFXX1kMYGvySfECEIleU3XeKk3ZTkHZ7QK6C
	 XJ1MZ/lpTOBWYuXk7/2yW2RhB1qW8K9XSyhudril65Yb8s6cfuyDzU9cyFU0fFLUpS
	 yH/dwvjpx9SeC/RDXT3H+hNiCI4u42VyedciMTgBEbW4RDshVvhNwil+iABCtyWi4C
	 HEazqz5u8tWKQc8D7TNKzwdKJ8+9VeJX6LioxW+cWNj9S1QP97vXdYrPxX9/eUWQRB
	 khUEwZCmxqgrzIC8I17pEN850m3UZENjw80EtWcrP86qMXPl1S/1TCr28EGmEAsOYh
	 YMC5rXu3ptVOA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A65392ED32;
	Wed, 16 Dec 2026 01:40:13 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net-next v2 0/2] net: bcm4908_enet: fix filling the RX
 ring in
 open()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179738521189.786282.10653067446693034763.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 01:40:11 +0000
References: <20261210205822.701768-1-kudzo51@gmail.com>
In-Reply-To: <20261210205822.701768-1-kudzo51@gmail.com>
To: Kordian Chmielewski <kudzo51@gmail.com>
Cc: netdev@vger.kernel.org, f.fainelli@gmail.com,
 florian.fainelli@broadcom.com, rafal@milecki.pl,
 bcm-kernel-feedback-list@broadcom.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 10 Dec 2026 21:58:20 +0100 you wrote:
> Two fixes for open() that the cover letter of the RX buffer series, now
> in net-next, said would follow [1].
> 
> That series went to net-next, so these are sent there as well. Both
> bugs are old: the first goes back to when the driver was added, the
> second to its switch to build_skb(). The Sashiko AI review of v2 of my
> earlier series "net: bcm4908_enet: TX ring and DMA fixes" reported
> both, and I then checked them against the code. I have not seen either
> of them happen in practice, and neither bug was reproduced.
> 
> [...]

Here is the summary with links:
  - [net-next,v2,1/2] net: bcm4908_enet: fail open() when the RX ring cannot be filled
    https://git.kernel.org/netdev/net-next/c/5d9c4667ff53
  - [net-next,v2,2/2] net: bcm4908_enet: use netdev_alloc_frag() when open() fills the RX ring
    https://git.kernel.org/netdev/net-next/c/74bda58cc883

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


