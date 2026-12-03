Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296206;
	b=t0o1ocAH+VU+gxRp0DyydwsPGwvht9jncDQBBTB4vPDlJjtLplDCS9XZ1nSXUAt84RhX
	 +YXvX7k4suG/L/5d7dA6omLw2PNcmk9spwEIPEF9B3PaEssW83+VJ8WmRqMrapkLTpuBN
	 GDR0PNiRBDV41UdR09BsaVVtQObsZc90yie5NvVLoRlUYnZR6TvKTiqwinRQG6CnH/wq5
	 sfahvfYy46ri7pU8y2YGywbS7aQFzsUglopN0r29l37fxPALuKGO0NFjiXKAD+KC7d+Kj
	 gHnqFpyF5FlTV/Sx/GKEZG3fGYyb/3BilSXPHWS0Ot6+SJ1/y2puFt1jMzVXeqxLpag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=/DiIBnMkEV/JmgzZSn/lFKq1DFjHSqfBHqgaJGpylcY=;
	b=vOvUGezJL1v9mi4UPDmzMxxxJjUDkJPTKjMMlxx4/mTt5lLWy/n4vSj4uib81kLSqnZ9
	 DA49UpZmQ1bq6jHSCjsap4/O4WafuUtIdNvfr0/NN3WfeNDi+dylBDxa7L3h9Orik1fpU
	 waIMBo2hhWOqIQ1S9CGWnn0tph6INP1wzviVfzKqWI5fqSqviCZUQpsqzYtC0oSqA87aL
	 O2xw0DK8IbdyE0Zq3mlm3W3W9tMdpVtT0wUMW23JHSdDD9yHIWL7uhAUV1ipTqh1zrOxR
	 pkHMU83iSMnMPGhAElsijxRLe9hFDUHsayCTeo22Jr78Ae5pDIDEhpunaO8XxcdDV4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVqj7BkV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A69A4606A32C;
	Thu,  3 Dec 2026 11:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aVqj7BkV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E2B31F00893;
	Thu,  3 Dec 2026 11:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296206;
	bh=/DiIBnMkEV/JmgzZSn/lFKq1DFjHSqfBHqgaJGpylcY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=aVqj7BkVqIhE9tcQri4Lc26QosUibZOV6MT7ZaypEN1YgZAc9seisSVviPW5y7AGm
	 9pW5HI0FSJBIYs3aeqxj6YN2rbtPETTqp0ILiObRh8afmwQZW4hxnRE2G92ACB4Rtb
	 0uqrsbYN739WWR9AXYfhEL8vXiqXHquIP3lLnFwmo1bmUdlVCwFxPCMCf4oqdTDXt5
	 ggbyZ2IQ4OYiv/M7XE3Yuy/To7iwgEb30rg+eIAqcj040jpJxzf8GbN9XSLW8hVGXY
	 4FDof7VMvjWvf8Ba40kQpcMc4aF8Gm4xGOLm4WLjURvUaSRo/5FHf8biS+pxAHzQQr
	 SoqhLiMTDgo/w==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 347A93806925;
	Thu,  3 Dec 2026 11:10:06 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp_metrics: fix zero snd_cwnd_clamp from a half
 updated
 entry
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179629620500.2537164.5346016893983903992.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 11:10:05 +0000
References: <20261127045059.142247-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261127045059.142247-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: netdev@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Fri, 27 Nov 2026 12:50:58 +0800 you wrote:
> tcp_init_metrics() takes snd_cwnd_clamp from the cached TCP_METRIC_CWND
> when that metric is locked, i.e. the route has "cwnd lock N".
> 
> tcpm_suck_dst() refreshes a cached entry in place. It writes tcpm_lock
> first and only then updates TCP_METRIC_CWND from
> dst_metric_raw(dst, RTAX_CWND). Readers only hold rcu_read_lock(), so
> when an entry that had no cwnd metric (value 0) is refreshed from a
> route with a locked cwnd we can have:
> 
> [...]

Here is the summary with links:
  - [net] tcp_metrics: fix zero snd_cwnd_clamp from a half updated entry
    https://git.kernel.org/netdev/net/c/fe72539089a5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


