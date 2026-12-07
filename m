Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644806;
	b=tAvku1qs2/lZK1K1eDLw83jQLe1vUtD/duTI9pogdd9vEsXP696+48oPqmCJgKG/OoEP
	 +qAyW0hx4XvUpvw39cUIonbEWVNhoK2Bgsb6A+vB6QN3y9YoxV3FeNZfvifctRQCRstg7
	 oukaXAbFOrxRl+zC2iOqG9seiYfY3iERON34PA0io2y5BoO6qD7v+mB8JbGDpSh9+42Lg
	 SXXV+i6Fey6lYbnhYcvYTUPHRzFreIdAxTldbj0xfxVPu4XkMmqHpT4+X+nCEI4wBAWGQ
	 91Y0XM/qsoIDFos03jj8OfIapaccAlPSpcsMF5lBJOrQ2StqVqxNHVIUsmdtP2Jd0dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644806;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=p4dmyV/Ysvbf5O0m2ILH6CqVGAjT+/8WY1veQiGSiyQ=;
	b=iBo/lqHcLDJwduQ6UUdoS60ECzJHq+ajlk3YIaaXluQ5sUio+c8v4QP21YQyuDbjVGON
	 55BfN9aC4fRWkNu6k08ZTENaXSIxuowSyb6YQxnx4FVUhDuZae6LcOyDOHNvvikLrloGa
	 sZdm69V9Jy4gb01tP8iJilmOoGXVjQLo1R+r3ZmQ8d/9Edsi1dvkTAMWOsjMwQvr+ENTL
	 A1iq7f9G656ZE1VGUsjtUSd+Eg5aQb+W+U6I5dIiWJuJqck0cB5yUxX/nT2WntKPyQzpR
	 1I6v6eeFUXmVthO3v/L5d9l/cwU9dDy6jfahs686ZVwvxv2At/sHg7sofcSrDay1tgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5qQYCbP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E290606D99C;
	Mon,  7 Dec 2026 12:00:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5qQYCbP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD65F1F0093B;
	Mon,  7 Dec 2026 12:00:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644805;
	bh=p4dmyV/Ysvbf5O0m2ILH6CqVGAjT+/8WY1veQiGSiyQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=n5qQYCbPe3NJzyJ2crUcVRZ053jJGKmmCsTA4IKrL8Upul6wj37YeNxmL0Ijs+aI7
	 K1qa8Ix6I5vgBojlWiB5C6bl0lfDLg4MbDmOgZRyF3MDKytY5ewYs6mRHukTDSDhKQ
	 VdnA2dthRVN+ltYpClnw+Yhc9YFAgueotuz3bkhE0K2cR3Fu9hgQhuqGDbQMdY6SvI
	 rTnLvWzuYdGLhDVxt2GpVU5Ixuw1yQTec0LFkFaF/rVw9UK8duvtW5Z/f7V9r7wXam
	 qgzE72kDneNJAKveJjqdP/z14PU1vJmY9dJhqSV6pW1N9eNkQ85LIST5X+iJF3ByP3
	 mr3kQ7IpUtQpA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B00DB3808236;
	Mon,  7 Dec 2026 12:00:05 +0000 (UTC)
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
Subject: Re: [PATCH net] net: ethernet: mtk_eth_soc: reset dma_addr for every
 RX
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179664480440.3607172.4068995503520904431.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 12:00:04 +0000
References: <patch-d7f0fb2678768cc97f1e9fb7ff0a27b5@loljews.com>
In-Reply-To: <patch-d7f0fb2678768cc97f1e9fb7ff0a27b5@loljews.com>
To: Sandeep Haemoon <sandeeph@loljews.com>
Cc: netdev@vger.kernel.org, nbd@nbd.name, lorenzo@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 daniel@makrotopia.org, eugene@fiftyone-percent.net,
 linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue, 01 Dec 2026 01:16:10 +0200 you wrote:
> mtk_poll_rx() keeps one dma_addr_t across the whole poll loop and only
> refreshes it when a replacement buffer was mapped for the descriptor
> being processed.  The paths that jump straight to release_desc (no
> netdev for the source port, MTK_RESETTING set, or a refill allocation
> failure) re-arm the descriptor with the buffer it still holds.  The
> address written back must therefore come from the descriptor's own
> rxd2, and the release path relies on dma_addr being DMA_MAPPING_ERROR
> to select those bits.
> 
> [...]

Here is the summary with links:
  - [net] net: ethernet: mtk_eth_soc: reset dma_addr for every RX
    https://git.kernel.org/netdev/net/c/62a62abea315

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


