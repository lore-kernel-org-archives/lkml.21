Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797129016;
	b=dfx29dliR0/0EsADskRicN9G8+JnUBSAIY2l7J6Odk18lIgeCb5ddu5O7YUL1kQ12W5u
	 9CAvnDaVPo/njA1lPEqlnSITRNn0DObVhOBsbL0oql3Spyl3k2O02a0n0Iwhg6ioIujue
	 Ko8Nt1BbFXFfs5AGbN3sNFLmNylI/kTW/MlhUYYAQenypR3x/7tLvaR8xaI+qRnTOl6gi
	 ZAJT2Oz8lxv9KQdysLLfHnBWVNk49f5S1PTSoafNj1srNFtQfgRsPUwQm6Jr127VqI7O1
	 sf/Hf4g/TMqErMkxrWkq0Iej7D4pfGea7xFIB/4aOUF0FdNz/tNoTJN6DE4rl5HG1qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797129016;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NuwdC0NdAJq4WTv/hoNAU2vupuo0U65Nipkv09CQdQY=;
	b=fWJ1TnhZzjc3FwWMqzjNyVktNfMpT2dOGtFyk1PL2ose33DT1BkWnimbciuBFJkhXkaW
	 zXBaWEs7BPBJzL7VbLnF2s32Eirk2iDYGmrAywJgzVKWUGgsgRF2OKsVHtBHwt1Kw7Az4
	 bc7S2svMPm2zlqAXrxHk4SqygJjT2huccbcgFNXka0tGTMPw2LspWtjFMGCcbUqvjrJAV
	 WSZSAQAvCZMd7Rd8m7RpTl3/bwxvAGNF1emLhq3FOz2HnF1W04KhqCt4h+HV+3QZh0vzh
	 cXWlfrkB4tAPTEYN2qbQZz95JPD2/qptofnjm7PtmmhsxXmWtjUpWQay2H2QAUtL3gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhR8d8bp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D290E606A693;
	Sun, 13 Dec 2026 02:30:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DhR8d8bp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6389E1F01567;
	Sun, 13 Dec 2026 02:30:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797129016;
	bh=NuwdC0NdAJq4WTv/hoNAU2vupuo0U65Nipkv09CQdQY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DhR8d8bpJuSaSf++6CaxTPlyW668DBZxGDbESvGSvYC0Cih9t6z+Nm7AWsbxDziSX
	 icZiUiu9ZKvZqUGn8l6nUEjydCE0GzwHybNq5jjm8+Ubd3wPKiP+0nEW+kzDcTgul1
	 1XneQvilaIigxo4v7JpSISscvMqbvJ4L7p0rGWqJyoNgMP3z8TYkd430/FolPGNdbu
	 n/0O3CEAl/Rcn1yYC8YfrKPmxWk/BPAy2elC/6lRpnfj/LbeSh2k1lBlLnUFVpuuEX
	 Zz4y0QMBnIfJFfsPYO7BBtJ7Ia2CpHPBPutxSPuwhxa2o8xs1xJk2AF/yf4IxkzWIz
	 1QBtja3id+BLA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A5B3808236;
	Sun, 13 Dec 2026 02:30:16 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/sched: sch_choke: fix skb leak on packet ring
 wrap
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179712901490.1592911.7324897117881163022.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 02:30:14 +0000
References: <20261205035232.2243251-1-graypanda.inzag@gmail.com>
In-Reply-To: <20261205035232.2243251-1-graypanda.inzag@gmail.com>
To: Junyoung Jang <graypanda.inzag@gmail.com>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, gwanhyunlee@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat,  5 Dec 2026 12:52:31 +0900 you wrote:
> CHOKe represents an empty ring with q->head == q->tail. When
> choke_drop_by_idx() removes a matched packet from an interior slot,
> it clears q->tab[idx] and decrements sch->q.qlen without reducing
> choke_len(q).
> 
> Repeated interior drops can bring choke_len(q) to q->tab_mask while
> sch->q.qlen is still below q->limit. The next admitted packet moves
> q->tail onto q->head while live skbs remain in q->tab.
> 
> [...]

Here is the summary with links:
  - [net,v2] net/sched: sch_choke: fix skb leak on packet ring wrap
    https://git.kernel.org/netdev/net-next/c/e6e7752ec141

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


