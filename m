Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720016;
	b=Pzlmed+zJvguLQL7ERJAVI2OgVe/BjrkYRkJRksn0V8bRZ6aPVEOFRQpLEtE4RMMn2gg
	 IAXShLof9utHq9Xa6AM7xWzZyEEaNRnZ6GYmYM2FodWKDBWjnHKmTfA2UBih1O4XN0C+S
	 idwt/qbf7u7zrulJ4WEJWU70QKWCfH1nvYM5/fD+tXpQAMaqQogzkoTrs9TPI6jhaoL+o
	 zESYATcEqpqDhW6WtM0wSGAaSapbuiLXQl05gy+9n/i6DZu9mpKzsyYcCjVahiXcy75ku
	 3o8N7PUZlZnBrAH+ozlg4/xtgI1gM22UWyAZuFY1BLo1DiRA7V7zKVzBMwX9DLS+Pow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720016;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=jvBczjE/9Z27k9cue0N1PwTNTeD8WqCtqKvcCIt48fw=;
	b=rjAI/D1zXefBA0AOXjhusqFCwOM3Kaj07J3uPWTK1CrzZ39xjFDX4WxfS3mJsNaRwFnI
	 fGd1Ys0rtr5Z/lMOFIXjVDuzixseVpPuFeciwyUP4/mBwqPNCxi/sBp1p/N61w7oRw+7Y
	 Zgbq3EyxyEFOhY+OFl/+ReC5020ZxLO/pbSXdXYMUxLgnUITb5FpU934Zd82BZczWku6C
	 rMDiphoxzdP0B4vgi/P3LGT5/vKdT6/13OH4NPZDKlJ3khjVKW3lx8Ognb6ykbhRa1BZl
	 yQC/iRhRcJ/4MGe0efB3owOBX+LLeeASc5xmLLhLxeJxQFyNaPEE1DRcpd9lhqojudQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwWTwc1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD22606A337;
	Sat, 19 Dec 2026 22:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kwWTwc1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8A91F000DA;
	Sat, 19 Dec 2026 22:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720016;
	bh=jvBczjE/9Z27k9cue0N1PwTNTeD8WqCtqKvcCIt48fw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=kwWTwc1EjN0nP9XdJsd9G2f2puCCembyMPim1ZqVTtGMeUW3ZXbQiWzIH1B4ovsj5
	 LGzPqD94dxzunEwnLZ8VLdibvSWIh0+JTN/p856j1Z+ix8T1b2cssghSpt73Nc+JJ4
	 1h42ecYqQcDAmfpt/BghVMS5cEF2yWYlcWNXkjqkV0SmmNdvwr8DSHcNDgguXemcuQ
	 kvhb/8UqoQmZvpJvQ5tcd7Gxxkb2UOGAckTL4ffQuLMHB7ZQSnqnt5r7BfQPNmKF5u
	 NvViC8MlaJX384ce8jf14TNQdt/TA52AyHz0q8p2j6K2VpZPLsBKGvsDkLUzk6vEZJ
	 CbJgty5cNT8Cg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB5839D237B;
	Sat, 19 Dec 2026 22:40:16 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/2] net: mctp: undo mctp_add_dev() when
 netdev
 registration fails
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179772001500.2503627.16054008472917167676.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 22:40:15 +0000
References: <20261214-net-mctp-core-v3-0-377c7b0b4c54@microsoft.com>
In-Reply-To: <20261214-net-mctp-core-v3-0-377c7b0b4c54@microsoft.com>
To: Felix Marti <felixmarti@microsoft.com>
Cc: jk@codeconstruct.com.au, matt@codeconstruct.com.au, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, bugs@stellman-greene.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 17:53:09 +0100 you wrote:
> If register_netdevice() fails before the NETDEV_REGISTER notifiers run,
> mctp_register_netdevice() leaves behind the mctp_dev and the netdev
> reference that mctp_add_dev() took. Patch 1 releases them. Patch 2 adds
> an mctp-device KUnit suite with a test that registers a duplicate name
> to trigger the failure.
> 
> The leak was found by an AI-assisted code audit (GitHub Copilot), which
> also drafted both patches. Sashiko had already reported the same leak
> while reviewing an unrelated patch; patch 1 links to that report.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/2] net: mctp: clean up mctp_dev when register_netdevice() fails
    https://git.kernel.org/netdev/net-next/c/f0b503f0a9b8
  - [net-next,v3,2/2] net: mctp: test: add KUnit test for mctp_register_netdevice() rollback
    https://git.kernel.org/netdev/net-next/c/5ba3dc47c095

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


