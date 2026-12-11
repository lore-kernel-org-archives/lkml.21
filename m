Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027025;
	b=z8/BvN/jiaVukmR8OzbRsnR6DjYcuuU8YK5klRNnJ0HCzWZv7PhELnMOP836ydbm+unv
	 U2kczp1dibCGr1xz0ljYXkxrk7OC4vBwetDs/u2jDSAdOx2RuU8AVRZvGwjctNxqE8nge
	 DYKEdV7TT8TPJ6Y6vgJTF1OK1PLZLYUQYl/vzo+RLXx2XSQJ4ZXpqc7YFpCfIf5Hi09Q/
	 Hncta8yGFtOpXkGeNCgtZGh7uxDy3WdxNnDUHFyD3hdutJqegOYeAyNesd5Mo0E4uoM8R
	 dVS74ovAqhkECzxZz1mEAYMXQZhQNg7j5b+mal9BF6TFaE/Cp9bViiNvEP+bIQJ2Aow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027025;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=AtLxwEsQ/OFDRkUrVgHbbtdHMaEroFqNZv6v52UGrSw=;
	b=CaQ5rTj2+t1PRaS8x2IPLuLYAAy8humNOxLf4IxHOT/2C5pCuptiOj9Fq0WLSB7Bd2UI
	 Dx1ahepeGBwv9iytTZ4AWOn7WPf9lfbt7CYAJKo1TaPZOMmPB0mJv4CHAk9BMDqwbBNnM
	 rHk3Y9nQMg5dbRfoK0xwCPo1lQcgylJ1bT+syZD8KJMdEqTfDK/MwEEDRfa+vNAr0sih2
	 4XEGX0QEwxjaIuP67YZpvmhk4d5RGkd3IYrWeydCYlL6+FsFmO0lU/FZfSnFv8bTe5k94
	 dAK44HekYXDztIIiDMTo/p6JPb2GYJRpXw6l9+eAOQj4GpXsZ1A53JDgNHJx2uwfvCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajJtGzuf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AF7606A335;
	Fri, 11 Dec 2026 22:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajJtGzuf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 641091F0156A;
	Fri, 11 Dec 2026 22:10:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797027025;
	bh=AtLxwEsQ/OFDRkUrVgHbbtdHMaEroFqNZv6v52UGrSw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ajJtGzufszVsxBZPiB1XuWSbWlEvBaxQwqboNSlEPEUUiaX4TGiLCx2u2Ky63SY4D
	 q8t44f4BX0E1iuXwXXvbW3s0z0hcAU0QH8w41pv/XcKa7VZGxAOuyqLizyGsq9Mp78
	 U9OAHtLeCuZIHH/VmsW5eauPKIw/xBHNlDE99TfZYLq2evIsh0USDZiy3ggYSusbWN
	 H1dKy6Ouby0Sf0DLwuWUbkP2tuQ7YDDHSZLynDqQLDBjdeXZNXjEvofliXmDCE8hO7
	 EEUeLP3T6D05XU+A4aSIcGkkNMd0FO8MadzMLZmHfgH/iqlalkJ81br6wT2uM8+Qzp
	 ah8dOgl04v0wQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59B7B3808236;
	Fri, 11 Dec 2026 22:10:25 +0000 (UTC)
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
Subject: Re: [PATCH net-next v2] net: dsa: mv88e6xxx: Fix potential IRQ domain
 leak in polling setup
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179702702390.976783.3257307012836352872.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 22:10:23 +0000
References: <20261207072536.2457908-1-liguangshuo@mail.sdu.edu.cn>
In-Reply-To: <20261207072536.2457908-1-liguangshuo@mail.sdu.edu.cn>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 15:25:36 +0800 you wrote:
> Polling setup creates the common IRQ resources before starting its
> worker. If worker creation fails, probe skips the IRQ cleanup path.
> 
> Release the common IRQ resources before returning the worker error.
> 
> This issue was found by our static analysis tool under development.
> 
> [...]

Here is the summary with links:
  - [net-next,v2] net: dsa: mv88e6xxx: Fix potential IRQ domain leak in polling setup
    https://git.kernel.org/netdev/net-next/c/8e83fbacef4c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


