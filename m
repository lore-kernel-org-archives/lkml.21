Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476409;
	b=IjSeXYwRCpHwrX8L6wwY7dFpdjO2mRBAMrAaETCmV6KNhA/gkG0Gvozazoxjbak/eQ28
	 a0N2ggs7y3PzMURflMspURgSUmrL8T59X3PCoeFC7UARfhGTRwnptjtJke+VdM4hhqSua
	 U+bxipooC/UBh8Po2lCrJlqLQI2EdYzvnuwbMMdCo1E63cei2BmtU5i4BrNMpuEFCjN49
	 /pe5VOPx3E4p1QQ3366eBzxODVUreTUjZ3MVUiTEVt9uJRKBnyI8L39/LeTjjDnLPaEdJ
	 gMNXgDIxf4ZzHIeSTVGwvWTn6ZLEhoia00bFANS5xECbAi12hYLrLVuTY0H6fDAeg9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476409;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=PEWz42gTxEZc6vz41ay1a+vWt4HtwXp/TuLsE+Q1ROg=;
	b=MU92E1mtadCjmUwtk0rolYm7QKRbmy3hL2VSQU26IKqN5RTZl6KVIhLs7C4sKwqdrSvo
	 RiQqnWAlDkdBwgjZDFlv3f4EhgBysrGH+jHTDG2mgIhku1PhfD5OFs/2GK3y/8KRITDux
	 y6w1YsfbaKIKFRnlRbjxvOM1bSbLLmRDW4O672UFEDlfKKlBqJ1/m083JK7OFQ0mBUkyO
	 olAxskAdYUpNZnYsxMM10dHpS1gxg4I02Hshu+7Dj45HwUG4ydkb7plyf7QsWUPpm3EGK
	 EovP3nI1SEj6vlA6BIG+/v7nqg3nvOG3DvgY7VheIEF5dcQu1VIlCIOgsDZn2UTiZjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qe15zCU6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7729606A32F;
	Thu, 17 Dec 2026 03:00:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qe15zCU6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6593F1F01566;
	Thu, 17 Dec 2026 03:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797476409;
	bh=PEWz42gTxEZc6vz41ay1a+vWt4HtwXp/TuLsE+Q1ROg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Qe15zCU62nb/e7U8DUiTGJ6D37PJHH98JLRN2Shc6NuzQldICEJ4DTfeXjlgBVa5w
	 Gn1ZNVVa71zP8MWFvOBRfMhIENyetCJjWOEqj0LqztZSmNKWrmTCSVd5M+ZlIq4v6h
	 VDH8y7fn89S93ZTx60z/qk3hiSSYIyVuBCdsF8qecY14PNdGTZm0Zkg/l8LLw8wKac
	 y93YynWBeQNPStNtAy0BgfES4cDqbBCvUf7wZOOuSorNDOabhX/LW+x8eC4oY4jyYz
	 H7FnoMBkVDWuURIOpaM5BlO3n/sd5P7tJlEc4HO68hY+k1HXPL6axZFirRmvuv/5+O
	 p3A9Gt0vnWobQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 5A05B3808236;
	Thu, 17 Dec 2026 03:00:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/4] ipv6: move superseded pcpu dsts to the
 uncached list
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179747640789.2081116.15414046863848170820.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 03:00:07 +0000
References: <cover.1796977900.git.ralf@mandelbit.com>
In-Reply-To: <cover.1796977900.git.ralf@mandelbit.com>
To: Ralf Lici <ralf@mandelbit.com>
Cc: netdev@vger.kernel.org, dsahern@kernel.org, idosch@nvidia.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, linux-kernel@vger.kernel.org,
 antonio@mandelbit.com, dahern@nvidia.com, andrea.mayer@uniroma2.it

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 11 Dec 2026 10:37:40 +0100 you wrote:
> Hi,
> 
> When rt6_get_pcpu_route finds that the per-CPU dst of a route using a
> nexthop object is stale, it calls dst_dev_put on it, so the packets of
> holders that have not checked it again yet are dropped. IPv4 fixed the
> same problem by putting such routes on the uncached list in commits
> 5018c59607a5 ("ipv4: fix race condition between route lookup and
> invalidation") and ae89f2724db1 ("ipv4: route: don't blackhole in-use
> routes when retiring fnhe routes").
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/4] ipv6: base dst ownership on RT6_LOOKUP_F_DST_NOREF only
    https://git.kernel.org/netdev/net-next/c/e50043972887
  - [net-next,v3,2/4] ipv6: check nexthop-object dsts under RCU and require their route
    https://git.kernel.org/netdev/net-next/c/bc499d790618
  - [net-next,v3,3/4] net: dst: release a bundle's route child after a grace period
    https://git.kernel.org/netdev/net-next/c/f74c11a5edc9
  - [net-next,v3,4/4] ipv6: keep a superseded pcpu dst working until its holders notice
    https://git.kernel.org/netdev/net-next/c/cb691acd0e13

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


