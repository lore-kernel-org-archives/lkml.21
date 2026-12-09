Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811609;
	b=06PhobiXzVYPbyikOXGi81Tf5o4c8dHlDbwYeI4PUgAXVUhg2S47XQL/QesC9Ha9a/0Q
	 Lf1SwkEXyL3S6B7tGReWXAYP75TR7rWJs2ltOQM4G6YsPrJASn3ejEhiA7EWJ2IQkaTIV
	 y+KAW+cAtreK+jjjByEUJAH8RC32ZmIyegD1HI0Ol9KY8m2FmeMPtyNoKXnTzdYlvQKgv
	 U8vdde33hff/+G2p6kNdTehOLfpwnyjUVjW6qEwBJAd8dYlHFPqKsQa0VRnj6GrgWe+rm
	 motsAiV0xF7ZUAcahYNTfbBfBoVWNc4rECaMcb3xq2GsbmyR0BhmDsKOPSeaOGGECcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=7P4fq2MXqQJ8H1R/wQuQQznFsFF0oeG/wMWLGQBUNz4=;
	b=IrOjHPXQ2gCgoOpLKFz6riYtLpX61Es/pMVP2P7+Krl4O6LkEt90zwp9RofZySyVtto2
	 waCQr1XWoIZRU9D5gfFr9ukmHtaETEJ1Iz2E7STvq1qIRJyshUEfj5oNtLN5rqBT608KX
	 Nb9HzfzByC4DlNmcz4gCbjO8TBXm1ISbg5IrTzJYdo8Zf7jD23o/+iwCtrfGzjrcbO9q7
	 YlES9zEZWSw9VCuZjH9VcAO0J4ieGVvmk1mMaKFnDd+uZ/1cD5rEO5TqCPVRT94bFoWma
	 ZuXBvDDwbGxB3S+LE3QcVUAO5GAYzpECr260JM7wOKAZScxRn3c62UFXvbSeSN8GREw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8z8DUEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1019D606A31D;
	Wed,  9 Dec 2026 10:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8z8DUEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A087A1F0092B;
	Wed,  9 Dec 2026 10:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811608;
	bh=7P4fq2MXqQJ8H1R/wQuQQznFsFF0oeG/wMWLGQBUNz4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=S8z8DUEYMhd/LsV965qY6zpolX3VN9W/GCXPai4kiCpJZag8sNXVeojeBqgNwLi10
	 ZyZKYpCTDxhf1oufMuqVl2nM3CXp4xeO+NO031eXJzoQE5DW5MWhrTFizqklQwDbrZ
	 qUKzJvye2djFEnHzhDqWv4ujLj7Uh0u5+y5R950RXq6Eg2MqEqwgaOhQGRERkTBHvN
	 5cvHVUnzfdNK1veajXhZZzHwVz9xboKGUFlxRqxQmlZaYPXj37h0MlAQXmUo9p2D3b
	 g9U9AoHtJ99g7V9/O8msUjw4q4Yl+XK6eEzjI+ejwQFsWybV9ffvl1HfSb2rOcdmw3
	 AHKdNJ2RhP2CA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C303808236;
	Wed,  9 Dec 2026 10:20:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next v12 00/10] add features to bnge
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179681160740.1778971.13769549333857202932.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 10:20:07 +0000
References: <20261201132011.2705569-1-vikas.gupta@broadcom.com>
In-Reply-To: <20261201132011.2705569-1-vikas.gupta@broadcom.com>
To: Vikas Gupta <vikas.gupta@broadcom.com>
Cc: davem@davemloft.net, edumazet@google.com, kuba@kernel.org,
 pabeni@redhat.com, andrew+netdev@lunn.ch, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 bhargava.marreddy@broadcom.com, rahul-rg.gupta@broadcom.com,
 vsrama-krishna.nemani@broadcom.com, rajashekar.hudumula@broadcom.com,
 dharmender.garg@broadcom.com, ajit.khaparde@broadcom.com

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Tue,  1 Dec 2026 18:50:01 +0530 you wrote:
> Hi,
> 
> This series adds ntuple filter, RSS context, and flow steering
> support to bnge driver.
> Patch 1 is a pure refactor (no functional change) that relocates the
> filter and VNIC related code into the appropriate files. Patch 7 drops
> the refcount usage from L2 filters, also with no functional change.
> The subsequent patches then add the ethtool commands for configuring
> ntuple flows and RSS contexts.
> 
> [...]

Here is the summary with links:
  - [net-next,v12,01/10] bnge: restructure VNIC and filter code
    https://git.kernel.org/netdev/net-next/c/e0ad7990c672
  - [net-next,v12,02/10] bnge: add NTUPLE/ARFS VNIC
    https://git.kernel.org/netdev/net-next/c/b2ec86527f69
  - [net-next,v12,03/10] bnge: add helper functions for multi RSS contexts
    https://git.kernel.org/netdev/net-next/c/e6b94e8ffe63
  - [net-next,v12,04/10] bnge: add RXFH ethtool support
    https://git.kernel.org/netdev/net-next/c/c8ef76c70e8c
  - [net-next,v12,05/10] bnge: add ethtool support to manage RSS contexts
    https://git.kernel.org/netdev/net-next/c/9d73f8f487e9
  - [net-next,v12,06/10] bnge: remove refcount from L2 filter
    https://git.kernel.org/netdev/net-next/c/96a6c7cb148f
  - [net-next,v12,07/10] bnge: add NTUPLE filter infrastructure
    https://git.kernel.org/netdev/net-next/c/6c22e72fbb77
  - [net-next,v12,08/10] bnge: add NTUPLE filter support in ethtool
    https://git.kernel.org/netdev/net-next/c/8207f936291d
  - [net-next,v12,09/10] bnge: add aRFS flow steering ndo support
    https://git.kernel.org/netdev/net-next/c/dc7ff0b0795a
  - [net-next,v12,10/10] bnge: add cpu_rmap support for IRQ affinity
    https://git.kernel.org/netdev/net-next/c/b3d95b5bd008

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


