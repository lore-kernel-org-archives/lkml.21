Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798507208;
	b=CK+P10q1rhZoxw/kfnm8hP8XHLkqcJcji0pGBvJ5pK+PbekyVA58go6J51amF0lo0gCn
	 Mlv4l0qCY/Po+X6U+g1V1M0EcB/rBnPyEdfYOQtgDezvq+lRoE6utJh+uB+AO9fg2EO6/
	 5a7MDPeHG8JgC98Tu0+FkNov5CnvIZpvA5lrItVlia35lyuRqspvG+u/9WEPfeYr7SIrE
	 6ti9BHhaoBFPbBQ31zHP/mhQbizGK1bn1Zc1WKA8cLX1C7OiESGg/YsjeBNF+wmgIG8ng
	 eONq0qm1g4IXWVJHqpL4lkQxe9T8EDzGrgcFlJ8t0LpdTHEF/Nn8a33r6rnU8+XXcwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798507208;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JmatoMWaJ6LYAdyJWuhzTMQqgir7AgFSRG/vayLRQMY=;
	b=aV0R30g+7ndR/ttynwIND/OQBRYI1eJrk1S0JIMl3+/3+ciWc5q6OlrCoAmXFbXaKD4A
	 C8vfrMYvnwvFdtkfnAYhrmZkOO3lyqgcTT8PUN/C1MCpPzAOsRpVM23I5NPS6hm7dDllJ
	 +q5qpGuBYy5QLUuLcwcEg4ztKmIxCx2aHy/JNI8WZmro92Rvw13BHS6bFjMVqyyb2yN59
	 jGZvetzi4fN7TJN2BuTjteFKZ7mSrkSV+alFE054vBJ/8ynWZd1I35GDimobTtqVjDqId
	 aLNX3eTYfvrH/zoiYwXZYjioCPJcslUksm7llJlMxoH2nRw9mxl7d8jBZzGT1nq8uBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDK3UZkt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2D6606A335;
	Tue, 29 Dec 2026 01:20:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NDK3UZkt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090111F000D9;
	Tue, 29 Dec 2026 01:20:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798507208;
	bh=JmatoMWaJ6LYAdyJWuhzTMQqgir7AgFSRG/vayLRQMY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=NDK3UZktcrtvYutbnK2pPRYucZmfYafzgrJSh57Zvy9bPl0KLWcxaDy9DEbhjwT1a
	 3EZ23xEmnmGYGDp2VAPzo+C0osAMRheMJTeLOIj0hJEIpoeG5kWyu2Rp2J5ZReHWSW
	 +VjxjZ+Q5LWRgzjcPudE/pDfknC+xDJ7vys6IlB90rIeVTCN48oH5R2h5TEHL8XAuW
	 nu9tlA0BDCCrE573I7JJcA5mzxd2Fcts/pN21OdBbBdmph6MrLk3SyFtk9wkbjRvE2
	 7rR5F2Mp6pfNk7C76ACw2HDtUKfNi91UU5545W/2czRh9igj/WsScQuEimOTSA5Bbm
	 ZQbT2Moz1qd9w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3DA7393106A;
	Tue, 29 Dec 2026 01:20:07 +0000 (UTC)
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
Subject: Re: [PATCH net] net/sched: act_gate: check octet limit before
 updating
 counter
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850720654.2099459.15672602729187016926.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 01:20:06 +0000
References: <20261218130844.619751-1-jbt24@mails.tsinghua.edu.cn>
In-Reply-To: <20261218130844.619751-1-jbt24@mails.tsinghua.edu.cn>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 Po.Liu@nxp.com, horms@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 21:08:44 +0800 you wrote:
> When s32 current_max_octets >= 0, tcf_gate_act() adds qdisc_pkt_len(skb)
> (unsigned int) to u32 current_entry_octets before checking the limit
> without rolling it back on overlimit drops, allowing current_entry_octets
> to overflow u32. Within a single open interval, continued overlimit drops
> can wrap it modulo 2^32 back into [0, current_max_octets], allowing the
> wrapping packet (and, when current_max_octets > 0, subsequent packets) to
> bypass the limit.
> 
> [...]

Here is the summary with links:
  - [net] net/sched: act_gate: check octet limit before updating counter
    https://git.kernel.org/netdev/net/c/d31d8d23c352

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


