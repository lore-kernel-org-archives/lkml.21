Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797712287;
	b=ck8oSgnDhwBOlRotboQtXWwCUW6Mn6NDhKHaTsdJ7WUBg/+KtrHrYrVLRvDzfXnbcR4j
	 v9AB1T+dy5oZPxF6NfKk0PInuk9ht45jhs7XArKZLGM4X/kvaak9BaSArD+gE0bIsaafl
	 G/BEPt8u42pNdUBsKj4Q2N0QAlq8wMSpL++vzqrF38T7Ja+wAjkkMcTcbiDi7R9XYE1sA
	 B5j/TNCjgB1JkhqrcVTcd3H9v1CNRfeI0F5iOl9NuV3nWGZZO5oOoSaqYS/VmFeAHScaU
	 HQU6nnFtvlvKIyxN+V4qTwNRv1nJkEyWzC1lZUgce8BtU6dwWz3gIGYVaQUkfOAe6Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797712287;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=eoXx+72J7CF4MJl8N0z8bCOUutHvpcEATzX4CKNYHcA=;
	b=omLgvgqL/oqfJ6jypd3nxpV/yZZJ/jVhOfDL7S4a1ngQFIP3kTsBoFWSd8PiMGDQA8ms
	 dX/lSw0YrHVkpxO9qMjbVOTW40IxdZBOwhuf/I8m3SZVvruBkBAFejuTDo0Ca4xfjP08Q
	 XcduYiVWcyeKqXO795/J2Ii82vs/c9H7TQ/RFbl4rNHclqOhTD1Zdja8zD3fTnNgpX/ZE
	 wIFnMGN8/wSna3BvViUlUMBC1Z0/I0/0cTaozgpXK4koY65lEXI056R67FwzugjELxbY8
	 EfdIuK3yycoSOq9UY141bb1nmN5FbIYNClGY4WTM1yUdjfioS+6Z17CLr+0qfTyJMzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DqCnVA/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F08B606A336;
	Sat, 19 Dec 2026 20:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqCnVA/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7933B1F000D9;
	Sat, 19 Dec 2026 20:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797712287;
	bh=eoXx+72J7CF4MJl8N0z8bCOUutHvpcEATzX4CKNYHcA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DqCnVA/TmhdedAwxkmFOf64hrH/rnx9D1S8YyVjo3Xuml1sqrZPCUlRJ7Iq3VfVdE
	 +AtWln4L40TxvJv1tV56kWk5rMmXets6xkfpI+I3PupiHcTVh7fqMKKDAiN5fvm98L
	 N/PWnGgeluCtcEy2q6GpZquAC+2/B4hrZ3KhhLt7HxSaSwK0OvtYowwHb8iPIJJsZt
	 A6EiKbvvv5U5gdV/RC0DDo29JJkoPNj+sVpFrhKl5wE+AYJNpGpY6dIOhduUEULxqR
	 fc38U4L9IUXWpCVo3F2AlNW2NvIm+EhQkL63Hu3oU6VFk1UpnQxVbwkZS1dQ17fwN8
	 +1WylJ46DqkXg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB8039D0C9C;
	Sat, 19 Dec 2026 20:31:27 +0000 (UTC)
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
Subject: Re: [PATCH net] net: hip04: unregister the netdev before freeing the
 rings
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179771228609.2465126.9430529910316539011.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 20:31:26 +0000
References: <20261212092817.2752866-1-haojiang@stu.pku.edu.cn>
In-Reply-To: <20261212092817.2752866-1-haojiang@stu.pku.edu.cn>
To: Hao Jiang <haojiang@stu.pku.edu.cn>
Cc: shenjian15@huawei.com, shaojijie@huawei.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 yuanfuxie@stu.pku.edu.cn, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 12 Dec 2026 17:28:17 +0800 you wrote:
> hip04_remove() frees the transmit ring before it unregisters the net device.
> It calls hip04_free_ring() first (hip04_eth.c:1039), which releases the
> pending transmit skbs and dma_free_coherent()s priv->tx_desc, and only then
> calls unregister_netdev() (:1040).  The close path that unregister_netdev()
> runs reaches hip04_tx_reclaim() through ndo_stop() and through pending NAPI,
> and hip04_tx_reclaim() reads desc->send_addr out of priv->tx_desc (:461-462),
> so a transmit that is still pending at unbind time gets reclaimed from a ring
> that has already been freed.
> 
> [...]

Here is the summary with links:
  - [net] net: hip04: unregister the netdev before freeing the rings
    https://git.kernel.org/netdev/net-next/c/f25ef9fb481c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


