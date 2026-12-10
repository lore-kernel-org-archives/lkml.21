Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913020;
	b=VbTsgBT00EwYcXrAPqju6gFQxzQYIHbIyQi/Z2Z+WU1hWXZOnI/M8/9pqSe0J+LAMBDK
	 q/2BkVuxflIRWwoHAhjS6n1bh+WyxmDeVkUo2u7GlNG3C4jdBSEopn4Y2h2lP7ZOyVd54
	 iOR08ss14bFMmv7xHpwTZU2TVfCIJHWonjmddGHX6a09Y6RZaVxqr4XlptwYBiS5yRUS3
	 4gTPp+ufFTDOXz1Mr2VCvR0fIRo/Gi7dnjSJgaVOsmLLtO6+aKcX90P5uXBImAzkMjbqG
	 DKeepwDrKthwwVP1kjmXJf+dZDJqZiDO2iv9kjAq7tvQRzyrK5d2dHbRgjMrM0g7xWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913020;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TpV8xv4iBB41slMxubaI5xcsrAP+DAeiKuuiBgLnGUc=;
	b=L3+PKmy7LWlwwPI6u+lu9TTnotV8OSo0ukaikgALuFor9UYvVlCq24on9n8zNbsFJhtL
	 fAh7RxznzlHvRk2iJtaK602EoZl9HtRZi33xE/2cLajd59Mf+5yQpKQLnJ16OIjiGR/P5
	 F7CeLhPrLXzCv/NWuxe/S3nuTb53zeTW43YxEHa9Z8yMQZTzGL3j3Bol2Fm1XeBiePzVa
	 th+dC9rpumAId2AAFz/0D4+gP/Sh/fiHZ5PqJnwKqqb5G0vnPOzqHd8tK50XiVD/iB4tj
	 4Um6cstzrDOUElunAd8Q65xd7h0p5BrJDht0iPsbuFF39MO/78Jqwd6Qq/BBy4us6Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjmkEUbf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FFB6606A325;
	Thu, 10 Dec 2026 14:30:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjmkEUbf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE9661F0092B;
	Thu, 10 Dec 2026 14:30:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913019;
	bh=TpV8xv4iBB41slMxubaI5xcsrAP+DAeiKuuiBgLnGUc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DjmkEUbf8mCCuiRPfvS5o9JqnIr44gdZ4QllWlPKKrMbFxPX1YpsU++6PraXZyErY
	 m8mlf7DFRiaEYwKM4ddq1gzhAk2JzEQE3Jn7Hh5sZ4K3NET8aa8D7Te9/ahjQXfO+m
	 QjrJnJ+oRPFRS1KNztH0LNXwjQiNTFp7lTvp5suzj7q0W3uPTjgF3hvjwj8EC5qDlq
	 AggyFAP4AIBal7vPmkSXb1tQQQ2zEAZGNgQgMWaZL+n243nhCxubLXWMUFCA6DjROP
	 L2S0RrGDyFcnxdUDDk6k55UU0LL3y2YCOdf65eJWlNLOhyQNC+j6JdNfZe3UnDOdgh
	 Qaem62JziuzDw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C1B3808236;
	Thu, 10 Dec 2026 14:30:19 +0000 (UTC)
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
Subject: Re: [PATCH net] mctp i2c: initialise read bytes when no netdev is
 selected
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179691301845.3157572.7569470567390268144.git-patchwork-notify@kernel.org>
Date: Thu, 10 Dec 2026 14:30:18 +0000
References: <20261204024210.3013397-1-ericyunlinchiang@gmail.com>
In-Reply-To: <20261204024210.3013397-1-ericyunlinchiang@gmail.com>
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri,  4 Dec 2026 10:42:10 +0800 you wrote:
> Commit 2a14e91b6d76 ("mctp i2c: initialise event handler read bytes")
> made reads of an mctp-i2c address return 0xff, but only once a netdev
> has been selected. Before that, mctp_i2c_slave_cb() returns early and
> leaves *val unset, so the bus driver sends whatever it holds (an
> uninitialised stack byte on i2c-aspeed and i2c-npcm7xx).
> 
> The slave is registered before any netdev is added. Two in-tree aspeed
> device trees set mctp-controller only on mux child busses; there the
> netdevs appear only once the mux has probed, and not at all if that
> fails.
> 
> [...]

Here is the summary with links:
  - [net] mctp i2c: initialise read bytes when no netdev is selected
    https://git.kernel.org/netdev/net-next/c/71a58f7ebc7c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


