Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116206;
	b=UbGOe8hxITV1l3piDYAYDwBXFHkM/av9t1LGvdToXIUc4Q3ejE9MkBLsz3zfCSrPa3G6
	 ypC1w66Rx7vVeba86HwCjST+RjPoN1x0vJA5BGVp9Zr1t7fYbzubiQTQjuMIZ3kIHi43G
	 DMmxZLV0Saz6/7M1Pbx8MuMRqhRspFSTu+rMDenTSDNwLhRB7iclnPkXs9WXytvKo0Onf
	 SqTv8acd1EN9ObHJkW7xt9xZyxOYaf8kqqIoHszzgs8/ShUPFEIS5r102rN3OZe4m9SKy
	 sBN4zcwPtN8qg7C9fCHhiZVpl7oRinUcb3XzD4HyhjYFPKHHqHyMJntXG5h6DYp1BoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LrYnkFkKhmyJQ+asJG2el+BwgquRze5wGPo4pOIG8wE=;
	b=4gQYnfKQkNVfVOK4Y+/oKIoMss1JOcGH0Uw3BYEZ4CKjaJ1Ao6f3gHfmP2ftilbTpsFJ
	 NUfBTcExb06QjwUGCuSPn7qjoNykj3LdFZQMCiDDpXsd3DIdFLYhJbTgAcVhrGmykrBfU
	 qH9Gzp7ciY0CIWynpaETHqsbjRuQQTQCHUVKeWPCdxRXQtXEbG/Bn4CsfWM5yqs+hHsR3
	 V4bCChE+u20XIFp/UmGh7X/3SMYWGoYhdYWJH63fDQQKHrWi8jambcVVg6Eq67bYsqpMA
	 FquXhPdXaW3nW0YGXJJfMLdWQHJcCAT7zkr2hrMs1QA1a44kej14085TBt+zC9u8GzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3T+pm0U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EFAD606A31A;
	Tue,  1 Dec 2026 09:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b3T+pm0U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033DC1F00893;
	Tue,  1 Dec 2026 09:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796116206;
	bh=LrYnkFkKhmyJQ+asJG2el+BwgquRze5wGPo4pOIG8wE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=b3T+pm0U85rg6zbCB7IfnQwib77dbDDSsmd2LzUcuHNmZrodsQzsVVKkU/nrvcBod
	 ZXx8oZvJwmwSH51nzFgcUMURdp0R3prqAibY2IAQZEUskYQlJVeSEPTbQystQUHd6z
	 QvYBt19BTrqNbsNVNyI8MFjFqmO/RYzw5wu9gg1LnivpAINLZO5OxVDTkbflELPDer
	 VjUW5vCs0BLg42JW4BRx36ZXVQYQ9Tk4G/sYROtPOPHl971X00h/ceOoaFB6+R6+DI
	 sBwtDVVawkIv6f9sx40tFoemlrPoFdYjIjB6qnolLLj1eJDcu0iYrdV13i+0BAxsRc
	 kR2SjER5sRWXw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB97338068C0;
	Tue,  1 Dec 2026 09:10:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next 1/2] dt-bindings: net: dsa: nxp,sja1105: Properly
 apply ports up to 11th port
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179611620475.128433.13077092628742204551.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 09:10:04 +0000
References: <20261122160907.200727-3-krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261122160907.200727-3-krzysztof.kozlowski@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Cc: hauke@hauke-m.de, andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, woojung.huh@microchip.com,
 UNGLinuxDriver@microchip.com, jensemil.schulzostergaard@microchip.com,
 ansuelsmth@gmail.com, arinc.unal@arinc9.com, Landen.Chao@mediatek.com,
 dqfext@gmail.com, sean.wang@mediatek.com, daniel@makrotopia.org,
 marex@denx.de, john@phrozen.org, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Sun, 22 Nov 2026 17:09:08 +0100 you wrote:
> nxp,sja1110 devices have up to 11 ports in DTS (highest port@a), so the
> pattern was missing applying schema to the last one.  Fix this by
> dropping the unit address from the pattern completely and adding proper
> constrain on the 'reg' property, so child nodes beyond port@a will be
> properly flagged as incorrect.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> 
> [...]

Here is the summary with links:
  - [net-next,1/2] dt-bindings: net: dsa: nxp,sja1105: Properly apply ports up to 11th port
    https://git.kernel.org/netdev/net-next/c/82ad65aa0a66
  - [net-next,2/2] dt-bindings: net: dsa: Flag unexpected ethernet ports
    https://git.kernel.org/netdev/net-next/c/2164c096a98e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


