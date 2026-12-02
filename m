Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181012;
	b=aV3SJOIvYKsREz8MV+tUmXaOJFEGV4GkhKZvE5X1BBdTcz8Ib7Al5gOGOHNll8gtozAE
	 LcHnni6UUcgqHs6WgMI21/HjuWhnrAW347BYJg302PqIYNqn6Ixk3C45565wDjgnsa6Rg
	 VC21h0Zi8pQjF3uHcGl59XiiT5MsRqjZfSZg+77CWRe9YOswRrpLv4U+CeGLgU0szy5ha
	 0Y53lO2XASzT10ofKB5d5Hr6PQwj6u4KwXFTY/XjVjEmUYtbSkjbzEwEEpJ4lWN7TqljQ
	 nj3ydqeQWJPM2CVAKl3ZdO4L6zd4ug/sO2neA/RODa+xl3b+D4qCrH8ODAxB7w2ziOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181012;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ojyHxVeVIIIbBRSrFR5FtTAYep4i4Z/8hPsbaHS41gw=;
	b=xAhkmTQR8JfynfqMrfiMtCEQyyD0IlUk1h9YZ9W2LIQCMfVnc/zDNPnUBgc5JWOchoAz
	 Jihzz0aK/L3ORUe87UkExs4C0DmLgpzu56Wfj1KwtlGr0zO2Q8iygqMq6Z1Mk0UoyQ/V4
	 6z7mJ7cO1Irw4j5xSQwxRMdBQnXJvxsuLZpaEUTHNlthmcR3cICv3FYzJtnnOdZLRdXdh
	 wJVFTLEk7nR9i4dnvTOVweZpwQW1B21C8Eskn5EN8PLIhPz99UAduCeLBRfjc3/PsM6Hy
	 eG+ORb8P9bBHtoN7aOuMFQHQwmrwlgI0KUQKWuMzwaUJOhbFepe1UMaI9bVlTe7rW+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUyS2nXQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A122E606A682;
	Wed,  2 Dec 2026 03:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DUyS2nXQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CCB31F00896;
	Wed,  2 Dec 2026 03:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181012;
	bh=ojyHxVeVIIIbBRSrFR5FtTAYep4i4Z/8hPsbaHS41gw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DUyS2nXQHPTAxu+fkPCBa9MC6oZNoWa2OdjyngtUVfDZU/KQIl0I4XsasiueHAWkB
	 qpSCWOyg5DwNX2TvIjfu2rXj+DmCbS8PP5uxibSvnqcEJ8UclK5TxhrMjF4D4fWjyW
	 8nbTN30llfdQREYoVF2ZpK1VdQWG1NkXnCbVKFUJBw4i4plCfFB68cDKvQex8+6Tcc
	 Y6Ev7tHaHI1YXwxTs3K+4HaGCG1BWxtC+Ud+FO6kpenblCg40iXVnRB/EAKS998fM4
	 9pExWnK7vll669CTXto9kz8TswHWhQ/1nOPxpcL4oXpNnKMenfNLEeAVIKQmpv23jO
	 fYZgmIYWVLfkQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 71729380821E;
	Wed,  2 Dec 2026 03:10:12 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/5] net/mlx4: TX helpers and deferred
 doorbell
 fix
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618101099.1147029.8833630390542993217.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 03:10:10 +0000
References: <20261125180021.1804204-1-joe@dama.to>
In-Reply-To: <20261125180021.1804204-1-joe@dama.to>
To: Joe Damato <joe@dama.to>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-kernel@vger.kernel.org, daniel.machon@microchip.com, mbloch@nvidia.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 10:00:13 -0800 you wrote:
> Greetings:
> 
> I am working on adding support for SW USO to mlx4 and the branch I have with
> those changes locally is becoming a bit long, so I thought I'd try to break it
> up to make it easier to review and merge by first sending this prep series.
> 
> FWIW: I plan to include more detailed data in my SW USO series, but I'm
> working on SW USO because it significantly improves performance on hosts with
> an IOMMU and an mlx4 NIC. I have a lot of hosts like that in production that
> would benefit.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/5] net/mlx4: factor VLAN parsing into mlx4_en_prep_vlan()
    https://git.kernel.org/netdev/net-next/c/0ef7de9323e4
  - [net-next,v3,2/5] net/mlx4: factor csum flags into mlx4_en_csum_flags()
    https://git.kernel.org/netdev/net-next/c/436d733d2535
  - [net-next,v3,3/5] net/mlx4: factor HW loopback DMAC into mlx4_en_set_loopback_dmac()
    https://git.kernel.org/netdev/net-next/c/8b465fd09e68
  - [net-next,v3,4/5] net/mlx4: track whether a TX doorbell is pending
    https://git.kernel.org/netdev/net-next/c/3375532812a5
  - [net-next,v3,5/5] net/mlx4: flush pending doorbell when dropping a TX skb
    https://git.kernel.org/netdev/net-next/c/8e4017d5dca2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


