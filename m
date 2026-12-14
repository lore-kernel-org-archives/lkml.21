Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250207;
	b=VpOK0WJTvbAba/9vGifoqOiXB3QVQyhCoIzqe97rzhbBDVbLbsp/BBgE1SCFiyZnDebP
	 s6HfvRMbO3r1hPeqrbn87k7fntvbFrDB3hbekpJ3gMApF/exPRKble/S/oQ/vdNPCXuQf
	 t8ED4utr5xNE7Oubw6lkoihwzkrGpfo43GOdknobOWHdIt5EptOVIDYXGl4VX0izD27TM
	 VvdHt3TC2uJ2twGhS9hgiBC25VeEJ/EPQFULmqlfWVKox3XO1t9qaXrkKaZ45sn8CUaXr
	 n0Xcr5ljSuaRznBbHfdDn0vKazRSPn2WcLw6QD6272xwWzwrJA4h+HSKilzmWBJqtnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ULm2BcXoUp6mcGaLc4pOkGogm/pQKD19hndBubjcgoM=;
	b=nk3dNHSjA50EBKIBQYsg5ZOKtBDYhta527hDm/rYLpWbXrb+MQ/xY7ns6E9zycQEPUPg
	 1IGpMIVbpJzx0lAZwxCG3w5IbZfXZu2/liCBkEnPwdPSJvKl0Re2zuHyc2pYuW+cSOVPt
	 XW3unDNMl1o7m61ncD2Cgu0PyXf70Xa2dEfBPqUasxu5F7vNXgp/NzyoOSyhpv6KWLcoJ
	 FYfV8c7p9AD5DX2Mya8norNJVILEOQTrVQbJooXbECLdd18Qxs7XpHJt/PWzUJKIiMaaV
	 uunTEtKHgjEvgI98caUbZ8gGe/COVII9hc+p5txOnulp2gOlr/C0B1qrm8DWsKgxhYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="U3I/NvRS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50363606A31D;
	Mon, 14 Dec 2026 12:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3I/NvRS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD8E1F01564;
	Mon, 14 Dec 2026 12:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250206;
	bh=ULm2BcXoUp6mcGaLc4pOkGogm/pQKD19hndBubjcgoM=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=U3I/NvRShHYxdHVppKrJANiECut6xjO6VX7zLQ0e/Ehgh5qAlWDyXsyV4WoDGrLJz
	 QGJuvyIbbxity6HyxmprGWaqjP93jv6c3kF8tnmFznl68kBcAn/vB86EuvimAJnZMd
	 FfB5Nb+V3PY8bcHFTJSAdgTaYiTjKswPuCqrZ8TPpmwwA6bl4RZAexyTRZ/ts0AXJR
	 akG7iaAxKNzyYhJMhVHMXUne+LXuPTwUZPETSuCPpu9cFBgqCjJkxpvogS2h7XHATD
	 uKftOc7KT6FmtKFxRwY6m3VZCYnWy++JNKl9+c/JDl/cNyHooR5pnhA5uPAQxnFLmN
	 oKa49/vLIRxHg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C923808236;
	Mon, 14 Dec 2026 12:10:06 +0000 (UTC)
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
Subject: Re: [PATCH] net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179725020565.2879122.770790337072756343.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 12:10:05 +0000
References: <20261206174843.34371-1-tomasz.figa@gmail.com>
In-Reply-To: <20261206174843.34371-1-tomasz.figa@gmail.com>
To: Tomasz Figa <tomasz.figa@gmail.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 ansuelsmth@gmail.com, andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon,  7 Dec 2026 02:48:41 +0900 you wrote:
> QCA8K_REG_EEE_CTRL_LPI_EN() is used as a bitmask in qca8k_set_mac_eee(),
> but was defined as a bit shift index instead of BIT(). Wrap it in BIT()
> so LPI enable bits are set and cleared properly per port.
> 
> While at it, move out the fixed offset of 2 bits, making _i alone
> wrapped in parentheses to address a checkpatch warning.
> 
> [...]

Here is the summary with links:
  - net: dsa: qca8k: Fix EEE_CTRL_LPI_EN bit definition
    https://git.kernel.org/netdev/net-next/c/5522001ea087

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


