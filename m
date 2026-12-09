Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811007;
	b=zNXw24q/IKykzObczgU0mX3tjeXCJGVHyfbYzy4KQ1zbs+yJNAqqQPY9f1Cr8VYuhPUm
	 d2GB+uIZaS/rgKedcbMKMnjle6rHgLxM2EL38x0gTlN1v90Mugort4g3/stIqLFUKB9p/
	 LNe8zNWInKyTEP+BSIQU3TIIyRgflXV+4Z9lEBHXqbIcwuOwyScOMt1MI+6KOJGuZMG3w
	 gBdoleC+estt44ZRyuId4UHElk6GkOZ1+wRLu5Ipn3XP6yyAxRn8h/jY7YM69jH3bwX0M
	 WVvXtxqSySnusaU7/Io/qXdsaww/NAWNIk7W6XXePJ1Y2nHqzVzXrZo/1GYMWQy6JNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811007;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=irdFY5o9DVvcz8jfQUZozMeB1ne0oeG+kzbKnJ7lYYI=;
	b=nipBgiDhpY/s+TeNLCAbeHKwH7Du5dIlC12NzPYnL+Vz6K4wEijCl/6ativkyBbFRGeT
	 y1LAxkohf7sJzLxtlChV9nLl8OGEIGqZC2XmWizLHE+irrKvHmwZHEFaboyljsXHt7ziv
	 iwVRYIdGmSkABCGBfX+jri+IJ7Z7EHMv408KrMDIx+Y2xThN9KmxHAZ+el9QdbkdeGx2t
	 JhPixJD4s+LtS9OTedeGl1ngk6xcrR3ii4ogTRdF6iHADbi3jk8FzjJtebPBCBnqI/8EA
	 YC4q/SoW7Zf4t47pFbvLRr578FrzAoUihGSnsJihCxvSq5t3M77aEeR+o8A0RlktYrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXzVV7IQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D75606A32D;
	Wed,  9 Dec 2026 10:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MXzVV7IQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29E71F0092B;
	Wed,  9 Dec 2026 10:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796811006;
	bh=irdFY5o9DVvcz8jfQUZozMeB1ne0oeG+kzbKnJ7lYYI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=MXzVV7IQuu2kZA1a/TCkDxAVDVKiEYoQeVOx0jnZMSQD18o1CRVXNIz1gy6AQ0KmW
	 y577RuqyTWww/54vInf+GEWhv2pVh20RhxvC1bSWvBJ+2+Ofm/krwT/tN1CrYDQ/92
	 x+O2q2crmoWIw4X0TLPS6X5d+sdyl7QjkLykKbxz9B5fASgCZ5xhVSMIxqAbGV+GSF
	 F4jfguBbnE1RbwjQvTKyzZQe2YnriHLYrrRkQPDptb+czAQJQPo3zzObxyKvLkqAT4
	 bg5Maq172QJKcu4hfJr0epfGPgu7iDU0vdAn/+ZzFQNVvokpObLRFbvxoqzhgWK5mY
	 ++qm8bbETbl7g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96D4B3808236;
	Wed,  9 Dec 2026 10:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net v7 0/4] bnxt_en: Make RING FREE more robust
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179681100540.1773188.5657510075521576677.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 10:10:05 +0000
References: <20261202185628.847699-1-joe@dama.to>
In-Reply-To: <20261202185628.847699-1-joe@dama.to>
To: Joe Damato <joe@dama.to>
Cc: netdev@vger.kernel.org, michael.chan@broadcom.com,
 pavan.chebbi@broadcom.com, selvin.xavier@broadcom.com,
 kalesh-anakkur.purayil@broadcom.com, pabeni@redhat.com, kuba@kernel.org,
 edumazet@google.com, davem@davemloft.net, andrew+netdev@lunn.ch,
 horms@kernel.org, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 10:56:21 -0800 you wrote:
> Greetings:
> 
> On two production systems, I saw the following dmesg pattern:
> 
>   NETDEV WATCHDOG: transmit queue 0 timed out 6073 ms
>   Resp cmpl intr err msg: 0x51                  x20
>   hwrm_ring_free type 1 failed                  x12
>   hwrm_ring_free type 2 failed                  x8
>   AMD-Vi: IO_PAGE_FAULT  x3
> 
> [...]

Here is the summary with links:
  - [net,v7,1/4] bnxt_en: return the RING_FREE status to callers
    https://git.kernel.org/netdev/net/c/2588a4508ceb
  - [net,v7,2/4] bnxt_en: check HWRM response if completion never arrives
    https://git.kernel.org/netdev/net/c/bb47ec7f8e18
  - [net,v7,3/4] bnxt_en: stop DMA before releasing rings the firmware did not free
    https://git.kernel.org/netdev/net/c/a21be382802e
  - [net,v7,4/4] bnxt_en: refuse to open a device with stopped DMA
    https://git.kernel.org/netdev/net/c/1bea2c32f236

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


