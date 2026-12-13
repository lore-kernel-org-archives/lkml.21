Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797136810;
	b=Ls44U8RPnnB3YSGFFFeEmcISWYZle6ftgqSp24tNtZT0KaSHqa4fs62dQX5KDYLWrAKv
	 n80MZ2RlUqEu9l8cmGrmM4tbifZDyV5TRtAYJsKcJV0Bfh43hKyRK6cuaOy9q1B4AoFW/
	 c7Z9JsOIxFoPCc3BctleFc+R89rqKWNA3MIecy8PkIa4Y6btnklFb0+Sls0nLBYDamknz
	 Hisiklx5dx09VB49k8+7XImbLaId8NrkTOGj0kuiGP4doW7FP4KmNnfN31r9ibc+dT0wU
	 EaXsCrO1KJxbSYknx9K2h05BKjzq8rQ4K+FDtw2c6Vr+K63V1/YNZD3Q0CVwlyqD0SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797136810;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=PPWe0PT+GPzrloAKWwU3B3VR/SofbdSS2LGJe+W9ou0=;
	b=pHDdA5+Pxw3lE2r8SImgSF6ZpWqE+fz4CDgMP2Nq5Q0RwIOIVpzVoIxxP68D+UKPWq15
	 8qHbVQb2MfJrbNebkIAClTWGaDiMDvRhdlHUS5TBt3W6Qr/iIzqZD/GsQHbbJRdq5AFpJ
	 HVbPkNbHw60C0o92d5sAspMz4Isn7qOZmKJb0e2Vq7WD2kf1NN1r+uJ/xoAGFsLDqfJaL
	 74gG7sDadZBnXeGu1nbLTIZsWlCC1fiFd5Ud3tZUaFXFmc5t354aeNP/X0EyKBQocV/xF
	 2x0Vs0oBofkVr8znblHIsjXFcoQzQmLLlX42V4jpDoe7giz6KlU3v1cCfHkB0Pkv6Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpqT5hz3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D94606A336;
	Sun, 13 Dec 2026 04:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SpqT5hz3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 264C41F01562;
	Sun, 13 Dec 2026 04:40:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797136810;
	bh=PPWe0PT+GPzrloAKWwU3B3VR/SofbdSS2LGJe+W9ou0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SpqT5hz3Mq4+2LTw/eU+2m1bOMPKLKREcIVWxxsCMCSMZCdzU2TdjuGLN01o4l+nT
	 nPlNs+tfLHwIUuvqzWbedakPcGpG4T5DS+KAcyp0buYAH9W9Z84OyEit1XxBqBe3gx
	 fx+Nx4UKRhaEXyII4ObbM0rMfAFHLCzLCfPfFsGs66Xkg5ATY7lSMOOK70X1qxGtZE
	 /nyARB3NoSM68Y4GaueDiDYrN6XiZUAj+aiRJEsIJKGCXgqBOTiTdcah6Jx/1kbFh0
	 FkpcRollmEcBvSanmLKWPnOD29DgDGS/jV7FqGYLqSJBVGjW/PTmLbTAFPeLpcQIAr
	 4/dm0/z3fGGcA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1C9F03808236;
	Sun, 13 Dec 2026 04:40:10 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3] igmp: use copy-on-write RCU updates in
 ip_mc_source()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179713680864.1630761.2128088965068259297.git-patchwork-notify@kernel.org>
Date: Sun, 13 Dec 2026 04:40:08 +0000
References: <20261209032822.457660-1-18983559317@163.com>
In-Reply-To: <20261209032822.457660-1-18983559317@163.com>
To: Binbin Deng <18983559317@163.com>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, linux-kernel@vger.kernel.org, netdev@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 11:28:22 +0800 you wrote:
> ip_mc_sf_allow() reads pmc->sflist under rcu_read_lock() when filtering
> incoming multicast packets. However, ip_mc_source() modifies the source
> addresses and count in place while holding RTNL and the socket lock,
> neither of which excludes these readers. When growing the list, it also
> publishes the replacement before adding the new source.
> 
> A reader can therefore observe a partially updated source list and accept
> or drop a packet contrary to the configured filter. This can happen when
> source membership updates run concurrently with multicast reception.
> 
> [...]

Here is the summary with links:
  - [net-next,v3] igmp: use copy-on-write RCU updates in ip_mc_source()
    https://git.kernel.org/netdev/net-next/c/0376f17f2bfe

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


