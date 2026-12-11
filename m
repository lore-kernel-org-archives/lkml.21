Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981405;
	b=ufcVFvUVfi6/B+K2nVI0Hu2BmWuZQ5X71wU6cV/xwk+fpuaDbV9DX5whfPbh/m+xsU9x
	 EnD8q7HaRuuE+qDwKThHk0cWZX6Qfd+lNyfUzEWkYO35uY6xC4tmsEM0rmay1oM+s6L8F
	 8oSyI3s7RXUZmyb1dPFAIqTL5N/UO40hyVcu60HgzoW3fzuz4O1JN6yz6Tskn4d6HHToK
	 /5yUDL0bBXcIp79+JYCg0VAFbzALCR8xCcSx+6u6BIQLxQeeUDHIs95/gqNq/1QhesFTB
	 ecazx+YaOc1Yo4YeuI12XPrxXQzqUlpvc+z9PPyp+rxVfgxhV7QAZmBvK5/I3JhF97A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981405;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=mtrP0rcaAodGD8OqpgVKGdLrNgrMIbiKDJS33due+Go=;
	b=pWQ8+KmNG20mFxclTOP1orFFbWuPFzA6pROu6+R4UEtrg+Z3eczXD6fOSIph8bcCN4qb
	 yBdxGx05ESjrO8evID98sPq7dwGLBahr3SHcFZBSAiRCA0QwNmbKJ92ABZCRCVNCZmGNX
	 /6PJcATHSJkJOsUh/W4mCw5zZnIUZCzc57iuuYk2/54egUqc7ztPyp4h9skfpEh7+w8rS
	 7waAK1xfUfR8k9bj92Ml+PIWfmtbFyNIHUFasItmYnV2u+ZT+2vNtNhz0qRMGai5PwksK
	 zcLr6LXsMIvney6b0u6OrQpk9gmMgeyRI6NGBLN9dMFZQmalLcxMfoJu9SgiwGPZMNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltEGweFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD87A606A32F;
	Fri, 11 Dec 2026 09:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltEGweFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45F1F1F00A12;
	Fri, 11 Dec 2026 09:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796981405;
	bh=mtrP0rcaAodGD8OqpgVKGdLrNgrMIbiKDJS33due+Go=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ltEGweFYn6wqgJwZJOgqP0qKAGjtJGo2PBtKsDEu5QdPEhis0VrSEnSnHg+wcCXKr
	 4YbN7Qah/U5QPTLQFz8FrTa0iY0z7ShOMtg+EQSVp6W2+RYcRrutOE/6Et2Qz2OfLW
	 VR2STrvg+RpIFbcPkZ1FsfSEzhiEEJulQMcpb3hxNqfcONp7q7s1CNihWH/+l4ruCW
	 mp0Lm42QW+obMkx9zuc7Z7htA5LzPNH6IU9VaSNizXKEWpnIqwqPfFTR6u5EsrxZnM
	 I4sb0iVM/iinZVCa5MGp3EggHe6wI+JDLXCkMoxuopwg1OvakPkw8oNFJtmyhgnT9E
	 887P9NqO5wwOg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1F2973809A90;
	Fri, 11 Dec 2026 09:30:05 +0000 (UTC)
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
Subject: Re: [PATCH ipsec 0/2] xfrm: iptfs: charge shared fragments to the
 inner
 packet's truesize
From: patchwork-bot+ipsec@kernel.org
Message-Id: 
 <179698140358.24203.9107844784801225244.git-patchwork-notify@kernel.org>
Date: Fri, 11 Dec 2026 09:30:03 +0000
References: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
In-Reply-To: <11df3eb5-b410-41bb-9198-b6c64654d029@mid.andrii.net>
To: Andrii Tereshchenko <opensource@andrii.net>
Cc: steffen.klassert@secunet.com, herbert@gondor.apana.org.au,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemdebruijn.kernel@gmail.com, horms@kernel.org, chopps@labn.net,
 netdev@vger.kernel.org, ipsec@lists.linux.dev, linux-kernel@vger.kernel.org

Hello:

This series was applied to klassert/ipsec.git (master)
by Steffen Klassert <steffen.klassert@secunet.com>:

On Sat, 28 Nov 2026 19:00:42 -0700 you wrote:
> 1/2 makes the inner packets that share the outer packet's page fragments
> pay for them in truesize. Without it, any sender whose large packets
> cross the tunnel can trip a WARN in skb_try_coalesce() on the receiver,
> and receive queues hold more than they are charged for. 2/2 adds a
> selftest.
> 
> Andrii Tereshchenko (2):
>   xfrm: iptfs: charge shared fragments to the inner packet's truesize
>   selftests: net: test the truesize of IP-TFS inner packets
> 
> [...]

Here is the summary with links:
  - [1/2] xfrm: iptfs: charge shared fragments to the inner packet's truesize
    https://git.kernel.org/klassert/ipsec/c/bc8667776337
  - [2/2] selftests: net: test the truesize of IP-TFS inner packets
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


