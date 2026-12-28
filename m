Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501809;
	b=I/eLJ9AKe+YMHnEIODNC4TBHlkUUUWMJo7tXxVSKEjdz3jq98bP1k88Fi6LxCn2xJ8NK
	 yKzs3VLRYY89jHrhhMpRq+fJs3zXDdOThdFEmJnSse3s4kDZT2cAb3z47lABcypnKJ81w
	 zgmSpKFUwRJJQyp+YtX0+dWzog2+PZQbLpyBlciluuZyqB7RXJk+fr8nTRKxL/bKOWhHE
	 xJ+KnHKDmhaeZJoUJhPiomWZZqBHILdBhY5jOr2Id3BJMByYRizRDqttAiogdq3srBk6h
	 Z2f9jKtArnSAHg04oirkE0dv06u/PYV5DScG1fEL3onRBJE6Fi1SIazngp0QubAqBmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=rLp5qRCM0wlnZEF8We1r+k4zHmtEF36TCjrlp2mJGxw=;
	b=fyTs6PK298eCszzecWiQQBdRiA3T824B1qs/OBzA+JkXZQQdPW1SrvSjenWIE6QPjlSr
	 U7T1N+2bHfSrVs9AZh/Vp9xCWbNf3+hOAPz+ZqA/76PimIOYh56NwgROGoAUMLH4awOPF
	 7QGcdH7BMzZFSjDq+dM4JiAlHsdaPMswhBE+vQ56pDY3ZvBeIWL1EBHm3LV4CVDQxvcWB
	 zhM96cjVsyvmoPoHWih/3bb88pvxXes+cNYP7D2NdzdoG42ezLZnPwLwSfPeUBu+HEKbX
	 EGM2K27sMksA0wgq5y3NnZtuiCpOK4YrUhwwI5y03306TUeg2JF4btQymdO7hUxDpmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fReaXNzL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690D7606A693;
	Mon, 28 Dec 2026 23:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fReaXNzL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09B841F000D9;
	Mon, 28 Dec 2026 23:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798501809;
	bh=rLp5qRCM0wlnZEF8We1r+k4zHmtEF36TCjrlp2mJGxw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fReaXNzLh600ZMUwf/RtjQjddKDugwFMphV5XL0yacMClx/1UQBVHIfdp8MhMDWiA
	 k4w1UqIT2/0t3IO/VoZCAJ8WFs0rNf3ZgxHKLB/mdVz2ZTL4NmDl7pXgLkbTHcgDSz
	 5n2c1pKB7ZJGyKBWt0QfGflLVAeBk8xPSiNVDTV8H+f3Ez94GRw8WZ3GMcSR/qVzMB
	 E4vzBdGWsOjQC2JIRfWLUpvKa/W4WJczFBa+IDdQHgMsGKRG8Zm2sDmBqYaJM3ttv0
	 /wlzwi7oEYf48dfgU3Cm6IK1W2PCzOFHN2IOVA8KouH72sTZMnU5eYMFWPposEpp0/
	 VLNx44iIcAhxw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D61393106A;
	Mon, 28 Dec 2026 23:50:08 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: phy: micrel: protect rx_ts_list cleanup with
 rx_ts_lock
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179850180753.2068650.4751264185308728331.git-patchwork-notify@kernel.org>
Date: Mon, 28 Dec 2026 23:50:07 +0000
References: <20261220081221.21385-1-junlin_0118@163.com>
In-Reply-To: <20261220081221.21385-1-junlin_0118@163.com>
To: Junlin Li <junlin_0118@163.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 20 Dec 2026 16:12:21 +0800 you wrote:
> lan8814_hwtstamp_set() traverses and frees entries from
> ptp_priv->rx_ts_list without holding ptp_priv->rx_ts_lock, whereas
> lan8814_match_rx_skb() and lan8814_match_rx_ts() access the list under
> that lock. Concurrent RX timestamp matching or insertion can corrupt the
> list or cause a double-free.
> 
> Hold ptp_priv->rx_ts_lock across the list cleanup loop in
> lan8814_hwtstamp_set().
> 
> [...]

Here is the summary with links:
  - [net,v2] net: phy: micrel: protect rx_ts_list cleanup with rx_ts_lock
    https://git.kernel.org/netdev/net/c/ece4b51cd54e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


