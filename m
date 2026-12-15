Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295206;
	b=w3/GqNn/TYJXL7VWX9E+PniwH5Tq6ZHVJrbs3HWTFK2jy5KMUAT1IXj6LY/fm2fGIUzn
	 QQ6xrLYQkTFxyMtZsCOMLZRR4NWhxFTQkXvl6E4a29r/8i8rh8iVj6vGWANOlRH97nN5y
	 X51pAaf8lnYzlF5TtKNkISlwpth8/qy6T1hoLEM0uBAoT5PE9SXhEpZy2b81rkdjieB/v
	 Y2Fhc6xYKbt48PsgWZKlxXCYT+q9tv4J+a+SVvEu4O3KEYbtge5PAoT58B9zegTyWYq5q
	 QyFdE7bobNh9oyk1mf+bc9CIOfSVb+c4RwQu68Q68GLR++Q+vzx2oGsApowS8vEuy4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Aq0DvezvYJNhpG3vkIY7/XmmjVRcAusDnjHZ4wahsIM=;
	b=Y0ZFzaqgrE8Qmu9aitTG3dsGUILwWVyqtBoaaEBhp2mDKSzmvzYRJXL+ofPwBfsqIUJq
	 vwR4s1QD2NEVWQ/7nBMYNjNbdhfqWI8wvVV7+AWLhFs1KmSSSj6NK0vyGWJsnFLmqMTFU
	 JrjSz8P9pQKX3YewBXK8wOZ65jBRDk2IlbgVKLX1qOXflyOR8pGPIUwcjbv0WIafIjyu5
	 OpnU6XSCJVgH601Oj8p/phHHqLmo0OaJ29BdqQmnZebaYPFt16MLnH+/Dq2+FQtJ4pM2M
	 nlkafYI6hz2hrgAAwplBpDwHeqwO5axH02qf4ulffb5CYo9GwHOcL+IbLF4BQtjRA4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjScWF5r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5557C606A321;
	Tue, 15 Dec 2026 00:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjScWF5r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF30C1F00936;
	Tue, 15 Dec 2026 00:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295205;
	bh=Aq0DvezvYJNhpG3vkIY7/XmmjVRcAusDnjHZ4wahsIM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IjScWF5rIgqKs53uZ/gh0rtvKYd9nCM9+sbXddgjV+hnQQQA424PXHUGjg7dL338a
	 LDMjPZOmd7/756V3pVAPHS4035pcscgKBo7LNr36pwCuRwK5zs2V5pm6X/GELhWWqv
	 7jn2f/DuER0pcgsRQvNqjCU3JSQH6SdOU2IJllO80WZiPPmaXfQRviJB3rWQt3qKiU
	 2kROYo/a05mauLSySd0smCFVeEufEkXqb2RnIKi+KqvmXKWsHcINg2W/2QyOdK/Avj
	 ulll9N6cBb4jGK3a7nW1V9/gSgJG6Jb2hs3RC1epckWyhDX1kvSCcRX1wEvQK2NDpV
	 +UTwyNUIIMVzg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C5D3805DAD;
	Tue, 15 Dec 2026 00:40:05 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: macb: subtract TX ring DMA base when
 computing
 TBQP index
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179729520465.3760603.9002213358085496668.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 00:40:04 +0000
References: <20261208160357.61923-1-idleassetsd@gmail.com>
In-Reply-To: <20261208160357.61923-1-idleassetsd@gmail.com>
To: Harry Bit <idleassetsd@gmail.com>
Cc: theo.lebrun@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 conor.dooley@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 00:03:57 +0800 you wrote:
> In macb_tx_restart(), TBQP holds the lower 32 bits of the current TX
> descriptor DMA address, not a ring offset. Dividing it directly by the
> descriptor size gives the wrong index unless the ring base is aligned
> to the ring byte size.
> 
> For example, with ring_dma = 0x4000, slot = 8, desc_size = 24, and
> tx_ring_size = 512:
>   queue_readl(queue, TBQP) = 0x4000 + 8 * 24 = 0x40c0
>   tbqp = 0x40c0 / 24 = 690
>   macb_tx_ring_wrap(ctx, 690) = 178 (expected 8)
> 
> [...]

Here is the summary with links:
  - [net,v2] net: macb: subtract TX ring DMA base when computing TBQP index
    https://git.kernel.org/netdev/net/c/09240c68b47a

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


