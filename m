Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530816;
	b=k+nzD/1NREcdoWBcPAs9MSz9q09CEJZCCe78ARIDguvYHo/c/bhxkr0OkAPNeGJKKuVA
	 z93wNGhtTkJ4SC9NC8zl9IIPr9a2L/EJ0sjgCTgj9C+QHwJJzrqTU39hMGYYufIr/uqZe
	 MXPoyTwjqhfcbeGQGpNtJk+jeD1bUMyew9NJjo/ZzAzr9jAxq0PT79gjET8FPt+YlkvmF
	 imz7gdxaPVczkQkkjCr0B3ddv8vZTcPnJuoox3b0AeYx/iVlgrZAdA5TvU3H3Q8hqTBI+
	 hgh5Mo+31Y/sVBgQPV0QV4TNTGpp0BXqFitPdBJLXflw15g4qvTB5rzNmEA5R6BBlUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530816;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=vvjp+2hOmF/a+noppERTuGL8AjZX1HKaUyfw70GhGls=;
	b=yVJMvsgfSy+ttKYhWFMsTqk7OViMuPxODcjPNEXMjvsnRLxfqoGKVcvQHJe01MvgCZc2
	 hHKntX1wgk+yXQYLCFJLR7grlQlC9jQ2Wh2oW4gE0fQQ1GDhZQf/z7Yq6KMbEQpmZO+AG
	 KZhQkAErid/P0aTDiDGvVYM7k5dvi/nVCoNnEnmzc/4tjD+HH92rxNUNbLN4aHGVRpgO2
	 ykGT/R6LaP7/p+jRS9k0R4GQ/WrP9vlo5y0F9JO+qcmEO0+uASZcTjBDPTTq0PWpUc4x3
	 ppapXvLn6YHcPDLJKb82YX812/1FglzdOTJsZwKcummGyaN40qs8EMRSd7jEEIHToAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dhs87T14;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536A7606A68A;
	Sun,  6 Dec 2026 04:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dhs87T14
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE2051F00A20;
	Sun,  6 Dec 2026 04:20:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796530815;
	bh=vvjp+2hOmF/a+noppERTuGL8AjZX1HKaUyfw70GhGls=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Dhs87T14KbRlygSsxaRP3euga3bOXCLyxWDGds9LcY0p7rmODPM9Yxa4bRvJfwQsN
	 mnvEvizkOMrwth+hS09USWMmehhEcn2Oe0uiFo+DwSLLjk/YZMx0ANEoUKmuRz4omG
	 XKoQTNl00Uf7ARZ3kxGkJGVi6W2veDuy6oMiWXDDrdZ8MHdIBTAlNZupOpE61GOGol
	 zihqaFGjVLDnBKi/5oTI2g+BP/S6Kg6tvT14+Ds1bHShQUjX2MFdXPp+F9p+rDCJyT
	 zAZYsWdccH9ZfDDQ+CDz0TLCUar939ZkE2zlewapOXrxf7XWcGAxCrfENd30RMgxHk
	 cZqZeQ9D5Wf+g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BD03808236;
	Sun,  6 Dec 2026 04:20:15 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/2] net: stmmac: dwmac-motorcomm: shutdown
 hook
 and Wake-on-LAN from S5
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179653081439.2477196.13316243298222188132.git-patchwork-notify@kernel.org>
Date: Sun, 06 Dec 2026 04:20:14 +0000
References: <20261130101700.1715598-1-magnusleatti@kernelriot.com>
In-Reply-To: <20261130101700.1715598-1-magnusleatti@kernelriot.com>
To: Magnus Leatti <magnusleatti@kernelriot.com>
Cc: me@ziyao.cc, maxime.chevallier@bootlin.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 saikrishnag@marvell.com, g.nespolino@gmail.com, netdev@vger.kernel.org,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 07:16:58 -0300 you wrote:
> YT6801 accepts "ethtool -s eth0 wol g" today, but ignores magic packets.
> This series makes S5 Wake-on-LAN work. My patches here touches only the
> glue.
> 
> v1 called stmmac_suspend() from .shutdown and Yao rejected that [1].
> This is the design proposed by Yao, remove the device at shutdown, reset
> the chip and let it arm itself.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/2] net: stmmac: dwmac-motorcomm: remove the device at shutdown
    https://git.kernel.org/netdev/net-next/c/3f8cb720740a
  - [net-next,v3,2/2] net: stmmac: dwmac-motorcomm: support Wake-on-LAN from S5
    https://git.kernel.org/netdev/net-next/c/4cc65f8c010b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


