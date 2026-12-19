Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698445;
	b=CJkyeBZpAxlfcrLKNZVhJzVjH4PnQnrIWDJeVYMXuUrSOT+qytpb42zE2t8WNwZWRTYl
	 Q2EgUxt6TZD4TyJdZWvuXpVuO+Omeumh/JhW7zhoTUek5FkRrybsBc7EfKunCskEYIat/
	 hBV1eGCVwsTRFCSkwNQoTOUJKl94OLYlxxBxt9IIt1lNmLOkpktTZ0156wRTom2tOiteb
	 1C31C9uOb4daynVFfLtk9jYYYguxWhY9M4mYFQgkp8M8yHXYmvK/fGpmPuL3vYTAp14uJ
	 a08Gt1bwXokZIIiyWKp/Z/ggobAS8XbuK+fN7yIgQc+oMziIQoAMo9pmwnZ6dbZI4zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698445;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=SiD0x0c3mtxx7aQYPbZA3aEkrW4nLN43/6EFcbLkhmc=;
	b=4wi42XPUMqNjlGfQk4HV96JDfZabS6Pqi410dyp7NObZgQvkQ7mwOET07Bax9LGk8Wj/
	 0tulhAFeof/Ou57VAjaJHTq81aqEWCZ/lUo9yKA1mVN/gMRNWwYoON49gBHyzMifOvbQH
	 MuN7OR3//d+RMSCajzsmok/j4+pCSLvQpFlGJKucRuNIZSUKu8+bPfdLn3blOM6GmeBZP
	 YHwfkjPQnzYYyrxv7ETObYGvikU8UWin1GfjRISOYX4wuZHpmpWEK6Ioqcg5cKpWV8uDl
	 exlYkzwWmKtfNH1u6DyPXZ5ip2e2xCcKViTd31KvUFIDQjo9moTNDLtxOC2f1VwHhIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LS7QVoPX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D1B606A687;
	Sat, 19 Dec 2026 16:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LS7QVoPX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2BD31F000DE;
	Sat, 19 Dec 2026 16:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797698445;
	bh=SiD0x0c3mtxx7aQYPbZA3aEkrW4nLN43/6EFcbLkhmc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=LS7QVoPX+FJWafyI9InBlTjyzGQJ+XERgPIudEG65zh4wY9Wh7A+60V0dB7Df4N7o
	 WsIB1bS7Hn8FHJc53KpIPhB0Tamro4a7wmAub925+YTN5qMDTgtf04cwzA7D6kZBmL
	 3dpoaaB2ISenLyn67qRKE3kdMj+qfspPNNHAeUo6jmqGBdNjavlr14cbOXCTVHI5oY
	 4b6nyVpEnTHp4q3bUHq8YgnSFyGcELijUD4YESBzHPrFPdn86oKNHVsQKL7Yg3K4Kl
	 qFwdSBEX+Rm3Gkxt5Qzl2SOkbvb2QW2/5mtYADXI7tFB34z3maz2f6Jd0lqCvB5y6c
	 4qLwZCJQFuZYw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C6339D0C2D;
	Sat, 19 Dec 2026 16:40:44 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/3] net: mctp: i3c: fix bus removal and
 driver
 unbind races
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179769844339.2390732.6189941665168970593.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 16:40:43 +0000
References: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
In-Reply-To: <20261214-net-mctp-i3c-v3-0-1a2e037c7a35@microsoft.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, samagazaryan@google.com, Frank.Li@nxp.com,
 alexandre.belloni@bootlin.com, linux-i3c@lists.infradead.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 22:56:20 +0100 you wrote:
> Three fixes for mctp-i3c device and bus removal, on top of Sam
> Agazaryan's 9e50f59f80d8 ("net: mctp: i3c: fix deadlock on device
> removal") and Guangshuo Li's 5a3f240e32b2 ("mctp: i3c: Fix potential
> thread leak on registration failure") in net-next.
> 
> Patch 1 reads the i3c drvdata in mctp_i3c_remove() under busdevs_lock,
> so a concurrent bus remove notify cannot free mi between the check and
> its use.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/3] net: mctp: i3c: read drvdata under busdevs_lock in mctp_i3c_remove()
    https://git.kernel.org/netdev/net-next/c/3282dbe6cac4
  - [net-next,v3,2/3] net: mctp: i3c: don't deadlock bus removal against a pending TX
    https://git.kernel.org/netdev/net-next/c/e28d07dad861
  - [net-next,v3,3/3] net: mctp: i3c: don't free mi while the TX thread is still unlocking it
    https://git.kernel.org/netdev/net-next/c/3843051fbfc0

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


