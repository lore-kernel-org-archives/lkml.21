Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795974010;
	b=DdSOu6dtM5KK9FwDvp5hmohRr5umwmvewJ6wgnyqLI1RkeZ3iXEFY9v7WnuuUu9frA6c
	 7TLDhFd/FTr0M7hwuNoBV6Gi4vsFOhfJCXpE39q7F0GlhnhoYXpRR2RR/jvFZoyVkJ/y5
	 1ASQ1m7qoNEu4f+ZiQ85zlgOGDjrBsd6XsxtBEL4RbZjPjoSLvX5uEd3Pr7kyfzLe5jm5
	 rxj4JDU0/Z9F4zIoT2cj6Nlmdb5q2zv6lOYmniXSmj68IFQwuvaGn+9UN1pDEHBkRt77j
	 0BJmw2kWJwEaRrTdBDBm64ykmFUZ5MvWfhPGgwZ6+nHaYJGoIO7Y3LnCF+v8iYTWq5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BNvWSO6K/QXkft6gSXe9fNo7PcWVHxXQVoBN+rrfndw=;
	b=4VbJJZeGNmvdIJ6SxdcEBRcvIbjPNNXDkxFX1HBgBmCHe8aksxK/W5p4M5EGOt1SBG1U
	 oNGMF2FD+cSP8YuCtvCe1oec9MERCp6lQVIc9oo2dacEhrr8JlKHBCy11c6rpdKyWoQVr
	 tb4YC8uCrnUsR93auilBtiplR5Bz4Rsd9MygTJAT//vZEAvMOGaWR0ELdmQPC0AlaVbwO
	 NSOayqAdKHJYEnsCK0nKoxxeXAmojsslJpPKYwnazvinHKMON3J2iL+eK/txGjBORw7g2
	 7AzmW7GeP4imUX2EbE2EA/0TMNwHWGjx/TbRCHdJ/ppx6BysZ3J/kuSPi9M24BN4VkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vabrah3x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A54606A31C;
	Sun, 29 Nov 2026 17:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vabrah3x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C2EA1F000C1;
	Sun, 29 Nov 2026 17:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795974009;
	bh=BNvWSO6K/QXkft6gSXe9fNo7PcWVHxXQVoBN+rrfndw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Vabrah3xgQ0aU82dsdw+CDoKMDfhaT2NOZVdHIhXojUOEoAZu1833900WGR+9ODrz
	 PrliecjU1hgjdUmVkoxa64ZQ7b8D9otMvW1Q86OFGhrs7laCAtlmc4eDfL96/AY52R
	 9f8tacf1gvlpFm2Z9leJksm09I6Mhw3/GZD4uzQE5uqUFPC9LOaAIWfcHWcq2guWu3
	 /SKe2vg4jZVWJKZ59Te8qp8MujAgsjcyX08jQkwxKY3zb/ug9cEsVtNGLozmHWPXF5
	 h3SIqBrR+S/brkbO4WprDWDR/pv2jEgPzE6hAKNP0deFXIm2kF90+zuKn9wn96wAcF
	 vknl1HvqOU+2g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 718B2392B1FE;
	Sun, 29 Nov 2026 17:40:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v8 0/8] tunnels: add core and gre drop reasons
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179597400825.2373400.14564296868387349938.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 17:40:08 +0000
References: <20261123104210.199916-1-littlesmilingcloud@gmail.com>
In-Reply-To: <20261123104210.199916-1-littlesmilingcloud@gmail.com>
To: Anton Danilov <littlesmilingcloud@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, dsahern@kernel.org,
 idosch@nvidia.com, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 13:42:02 +0300 you wrote:
> Several tunnel receive and transmit paths free packets from unrelated
> checks at a common drop site. For example, a missing GRE sequence
> number and an old sequence number both increment rx_fifo_errors.
> Reporting a reason through skb:kfree_skb and drop_monitor lets an
> operator distinguish a tunnel configuration mismatch from a reordered
> packet or a peer that restarted its sequence numbering.
> 
> [...]

Here is the summary with links:
  - [net-next,v8,1/8] ip_tunnel: add drop reasons to the generic RX path
    https://git.kernel.org/netdev/net-next/c/4e4b117f611e
  - [net-next,v8,2/8] ip6_tunnel: add drop reasons to the receive path
    https://git.kernel.org/netdev/net-next/c/6108a106f45e
  - [net-next,v8,3/8] gre: make gre_parse_header() report a drop reason
    https://git.kernel.org/netdev/net-next/c/04b73045eb0a
  - [net-next,v8,4/8] ip_gre: add drop reasons to the RX path
    https://git.kernel.org/netdev/net-next/c/c846763f917a
  - [net-next,v8,5/8] ip6_gre: add drop reasons to the RX path
    https://git.kernel.org/netdev/net-next/c/f4b270ca1328
  - [net-next,v8,6/8] ip_tunnel: make ip_tunnel_encap() return a drop reason
    https://git.kernel.org/netdev/net-next/c/f2cb26952e66
  - [net-next,v8,7/8] ip_tunnel: add drop reasons to the transmit path
    https://git.kernel.org/netdev/net-next/c/f91c6de9c66d
  - [net-next,v8,8/8] ip_gre: add drop reasons to the transmit path
    https://git.kernel.org/netdev/net-next/c/c755da88995e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


