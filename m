Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352014;
	b=RF6jcVaAS+LygtgWtHONAc4aC/KgY5nTg7ZiUTzcw2L0f8brQx8f3M7xLRg/AAVE/wCs
	 XKCkktYpwJNX6IGwz4ckTTLQfydR1Yin5ouElLZnEehMCXpSGnQyd3k8Pmuxc3fUX4VTF
	 8L4/TJz9LRg9xoCnMBbkwB44UFZXxglWA/BrizrN6s1tHG7FAHCBhfH+eQEp95DdruW/Z
	 1OVe34K9h1bswCirYd2KZJvJ6BRywCnf+cMi/JAhdI7iKdj8zj37zAlGsCDcDvM9cuT1F
	 Nt2JddmFTRzXK9WOV29d2sl8r2GFJuJeRpptBqycEzm5mPiw4U5MbEPNS+CiQbibs7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352014;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=EY8AW2CKDNY6rhvWXG1fTZ96F1Te6D3SLP/rEqEM1Pw=;
	b=dr/GhJGbEx04Jmmv01gXy6+V7H9YzwCzUdna5BoBKLFgZ/JVxwykaZ/c/yDo5i/a1h80
	 f27SNcwT7u8C+IgtB9PPR7ZBwaYSCrHa+mIK0Zl/9MYlOvQbZ4Z8zV/j265fgkugylnTf
	 2E0HBEYerdNqZuzzmQu6nhfLZdh1lVFHrYbqhjSkkwan0ujZsl+hYRSvWMgO0qLtgNnrm
	 IK2tN761hFghAXZ9EUXc8NXAy0oD73dCk2+CbILDmm9d5zsz8si3+A2S+gVhT5Sge5Ekd
	 2e7KXtvTVVED1k0eUoELaJdfniUxGoHkvByHIYQ9I3eueHQyWNDTe+reBL5AeEo2R4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRQ+UKPy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABC0D606A322;
	Fri,  4 Dec 2026 02:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nRQ+UKPy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8700E1F00931;
	Fri,  4 Dec 2026 02:40:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352014;
	bh=EY8AW2CKDNY6rhvWXG1fTZ96F1Te6D3SLP/rEqEM1Pw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=nRQ+UKPyyprSBAwPONfrpX/lYIhDGQs5KLbJS12tA4DqGpM213BwaUokNy2QC0nXp
	 QknsFHD7yB8x55BNaWU5+9Oy2Arjx+hy83HgiQ3RlEpY/KevqJ16SJa+OkSPQ44K0o
	 vMPvi+oRpwDe31GaDLVrGw7Jv+xy20C+1wlOpKXsEkkXO2Utl4PdAdaPdtpcdIVFqA
	 1YVAirVcsktv+apN7iKsU4q2SwC5atNzXtGbO8e/5fnCEkIQI9sYy4dc9ZPCk8aiAS
	 qIKyFkyua8ClC5tgM4EfJU1R2yQ85gU06PRmeKcTL8o7kRjI9N1OkKXlMkzVhXoqnj
	 U0ozKvz4s83uQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7AC193924A6F;
	Fri,  4 Dec 2026 02:40:14 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: pse-pd: fix bogus budget evaluation
 strategy
 check in IRQ handler
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179635201314.779478.16186344922281357608.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 02:40:13 +0000
References: <20261126143012.1595919-1-kory.maincent@bootlin.com>
In-Reply-To: <20261126143012.1595919-1-kory.maincent@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: o.rempel@pengutronix.de, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 thomas.petazzoni@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 15:30:02 +0100 you wrote:
> pse_set_config_isr() wrongly tested the PSE event notification bitmask
> against PSE_BUDGET_EVAL_STRAT_DYNAMIC, a budget evaluation strategy
> constant that has nothing to do with event notifications.
> 
> The mistake went unnoticed because ETHTOOL_C33_PSE_EVENT_DETECTION and
> PSE_BUDGET_EVAL_STRAT_DYNAMIC are both BIT(2) and, when only the
> detection event is reported, the function performs no action anyway.
> The check does not prevent the TPS23881 from working properly, but when
> a controller reports the detection event together with other events,
> the whole notification handling is skipped instead of processed.
> 
> [...]

Here is the summary with links:
  - [net-next] net: pse-pd: fix bogus budget evaluation strategy check in IRQ handler
    https://git.kernel.org/netdev/net-next/c/07e32be19a74

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


