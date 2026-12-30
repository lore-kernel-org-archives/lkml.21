Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651213;
	b=h3DVTB+MbOPSRm0BIbetgayrVQLdeHT8xTuQe8oPf2Z+iKNNp1hlBiJq/q/32J6cctBQ
	 mTjxNXkz7mFXeSdX+U8la5W04XmixzFZsFeqlDC+qfcS9UdEZ6Z3V/nXYEwA0UBYwevjP
	 dtMAg9AVk7kzgRQfeqWRNhqRTXpSFuWUWWMzCKQ3RrqZKLewzbraQY2TrfXMGHBfaUIXQ
	 /+b8K6s3prrrOsunV4BYLBgVs++YSGcmbBr2ecuSHBjNEQu/5ExjwGQ7YbBetxq8sRZ7v
	 1EVioJkfUV9eptMUHaa4+O3cgrprKhZpxPDuvoAqcExoHcBe4vqdg4Nl0BWuUxpNCBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651213;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=NBfOxUDL7kry7oaCQfPCQw8PY4NE3wi0mGeUy76ZjJQ=;
	b=oQDfq/EXiGgvDOeag5Qo3+UmCEjYS70n/2bWJA2oEWM7kEO90vD4zmQiNGqDWHrdJKCe
	 Nk12Ntngg1j0AHaMDnbe9rLdnKX5PsbBPacpXRDesaY966OhWYK4lm+MzTEAczGa5XqIq
	 STYKp24QoD5nDPspiRq3PZ8+BtNPSwt0JrJMylWAjHjc/s0O91CVkmfGEF9lJxqEDXsY7
	 YpNF23/xbU7UUaXiu7cKDuupCCsMvqhW46ozQs8uMUQ1Z92ksZH0oafmmqsbJ0otXcCVz
	 CO/Lv8dGuu6QZFMJExa/Wvsw1rPBun7EHM2s32w6QDpk5QeQJCLYA8EjwfN43disjxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEphR3fD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7132C606A683;
	Wed, 30 Dec 2026 17:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEphR3fD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2BA1F00937;
	Wed, 30 Dec 2026 17:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798651213;
	bh=NBfOxUDL7kry7oaCQfPCQw8PY4NE3wi0mGeUy76ZjJQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UEphR3fDN1xXbS6WEzTatZHlcBuoAMyLpvwPtAbfy4VCV+MKxtkfjGxa1Y31kv0tk
	 zGa8h5nad9lTwujxn5pBdMfRqLfsQcBcTRG2A/xjJMeIUnJFiMkWFc4o4l6bYrZDg8
	 oJzK7SnYpB8dtLV7uPEhziOWERVM8ZbqFZ+pH4fzvlCVgO/gnEIsP9vvSvXBsd57fE
	 zNx1wPWeASpEVhaBhWaqscFXDS0tHhuwIyORlhXaav1TDZjAtDlCgi/8QC10OHpaag
	 ztgKMwMgAwW88uxOb+LdIdj5PdKr00HEnhYiggkz2xUSb7Zm+NvcerCHI9n456vytd
	 mCmaM0GAEY1UA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D70380820F;
	Wed, 30 Dec 2026 17:20:12 +0000 (UTC)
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
Subject: Re: [PATCH net] net: stmmac: dwmac4: don't try to dump extended
 descriptors
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865121153.3595695.9457116167443893122.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 17:20:11 +0000
References: <20261223153712.1605730-1-maxime.chevallier@bootlin.com>
In-Reply-To: <20261223153712.1605730-1-maxime.chevallier@bootlin.com>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: andrew+netdev@lunn.ch, kuba@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, willemb@google.com, pabeni@redhat.com, horms@kernel.org,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 linux@armlinux.org.uk, lorenzo.bianconi@oss.qualcomm.com, nb@tipi-net.de,
 thomas.petazzoni@bootlin.com, alexis.lothore@bootlin.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed, 23 Dec 2026 16:37:11 +0100 you wrote:
> When enabling the log messages with ethtool -s eth1 msglvl 0x7fff on
> imx8mp, we get a crash upon setting the interface admin up:
> 
> [ 1461.081953]  TX Queue 1 rings
> [ 1461.081958] TX descriptor ring:
> [ 1461.081961] 000 [0x00000000fe210000]: 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0
> [ 1461.081971] 001 [0x00000000fe210020]: 0x0 0x0 0x0 0x0 0x0 0x0 0x0 0x0
> 
> [...]

Here is the summary with links:
  - [net] net: stmmac: dwmac4: don't try to dump extended descriptors
    https://git.kernel.org/netdev/net/c/0524f1131c58

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


