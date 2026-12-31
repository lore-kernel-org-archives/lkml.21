Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798745416;
	b=mR78bMBmFKN+Z+5rHMcYKRE/xhAsIRREb7qVLMF/bPIqFhOzGYKft6EIFP4VnyNEGNZw
	 U5kj0PUn6HY2dPeavYvxEDxEob5nnGUyag8ejOy5NTU9ZMi5uWMimzs7ikrxUeJpDvKtd
	 jI7Jg9MnuvrQd0Tqk0ep6Rk6NGuX9FOQJE/aWyZvxsHDHe1x/ZGIYomyTTnvJVv/E9u3H
	 /eeAnYZ3iZLPpnSVTHHOZFIc8K7fp0aL543yV77jXbO1W/MtKyzD1nT7Y2kaufKH6RKAr
	 z+YEosthMn0Fc3l5qlMG09G7ol+u4lbmpx8asxV+d4mf7x2ZwJzAAYbJdl38QaMa1BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798745416;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=sd9PwJIq0SWtL8wR9Q3hLqrsOYoGD0L2mWMMTfHXDHM=;
	b=A2zkEBThT6vVKWlgSHQD08jEEoLlZ243h+CzDJbFq4uQ2Hsg8GkT/wsGdvFSD28D8btF
	 VtdAk3ntGt7Gc+5YlPGV3luBfHj9ayoWuOVS1Fs01v2QDs9DkfZ8PMjbJ6HM1QiwVg+OB
	 +jopdUvQJxdvoyytGZpVlpW3knmniYz0jGzH2WCQIXqGCBwb2eColxPBedqEwrnJZaCyk
	 qabcQe2Bqa9E5frjMCKbVgvolNfHNBeaL1D71TuQfl53ju1h2cJraX32LbiAjFk0ffSn7
	 u0ndSBdnLZUiVEllcCE99xIl0s9LwpGvGxKtTL7Goo0DInvG9aXybGXxTkdp7p89dbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auk63pIN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9682F606A695;
	Thu, 31 Dec 2026 19:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auk63pIN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 448CC1F000C4;
	Thu, 31 Dec 2026 19:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798745416;
	bh=sd9PwJIq0SWtL8wR9Q3hLqrsOYoGD0L2mWMMTfHXDHM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=auk63pIN3O0JTaxD1JBgUVc/spbmiAnlLX0xFvHoGKlhhVjdbmMR9xoqD3KzUC1Uv
	 UAyb7ASJPPXvZysOE9q4Z/lwi+T4WEgg6++dx1Wjm0lGB9uvjPwzn4tdyARp7w9w6v
	 rCekKY90ffvbrJhz+NITnll7liBhY9RiAiZAktm6HLiI9zJxyezOQfaUry/eiJWE1F
	 QSS3bNXZP6dsJRYVlmLeRzZ8v6h7bRH7eg5a6GhPZDKsCS4XOCZ/lf7MIutm40nDAO
	 SUjVPc7nSrrxYgnq+X+adkmqY71PBckqhsEao9nrvW3LTulxRWMN5c/NvPOPkDaZOo
	 kzb9xuR+EtlZA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CE50380820F;
	Thu, 31 Dec 2026 19:30:16 +0000 (UTC)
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
Subject: Re: [PATCH net] net: use a bounce buffer for copying SO_RXQ_OVFL
 dropcount
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179874541477.4157065.1313858791837502819.git-patchwork-notify@kernel.org>
Date: Thu, 31 Dec 2026 19:30:14 +0000
References: <20261226142601.2162702-1-i@rainchan.win>
In-Reply-To: <20261226142601.2162702-1-i@rainchan.win>
To: Guoping Luo <i@rainchan.win>
Cc: edumazet@kernel.org, kuniyu@google.com, pabeni@redhat.com,
 willemb@google.com, davem@davemloft.net, kuba@kernel.org, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sat, 26 Dec 2026 14:26:01 +0000 you wrote:
> skbuff_fclone_cache is created via kmem_cache_create() without a
> usercopy whitelist, unlike skbuff_head_cache which whitelists the cb[]
> field in commit 79a8a642bf05 ("net: Whitelist the skbuff_head_cache
> "cb" field").
> 
> When an skb allocated from skbuff_fclone_cache (for example, a fast-
> cloned TCP skb encapsulated into UDP over a virtual interface) is
> queued onto a UDP socket with SO_RXQ_OVFL enabled and a non-zero
> dropcount, sock_recv_drops() passes &SOCK_SKB_CB(skb)->dropcount
> directly to put_cmsg().  Under CONFIG_HARDENED_USERCOPY=y this fails
> __check_heap_object() and triggers usercopy_abort() / BUG():
> 
> [...]

Here is the summary with links:
  - [net] net: use a bounce buffer for copying SO_RXQ_OVFL dropcount
    https://git.kernel.org/netdev/net/c/2f45c0174c40

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


