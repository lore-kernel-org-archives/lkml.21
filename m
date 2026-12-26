Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798329010;
	b=eMOD+qGWkxxCmsyD4UtjhWjfXqgt6FsOiwAp4icGtxMBBgXwui3PTxLSUmwqF22Fp3u7
	 4zUcY8BCl42RwWoPHaECOxYh+QQZBvvpfjeXl7I+x6mIG2peTFzjS51MrsLC83EFA4MIY
	 tsCKGaToNOP8tDVFpSIT+61Plv6ojCdbs01LxUqZv1xboFTzSgHESaYW08s27aj0nqWMW
	 V1mmGn55DDLnpzD/Ct1mF2986kfoI9hf+LttzLZTd6Tre/SeZJSE66gES+Lxze3QA49jk
	 dsFxA3bACzCI3hX0x1hur5pMmV0ogY5TBn19N1ajReESC5FQAEGU9pf0h0mudFxBXGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798329010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=dxEhH+LPZuym/mYmcqf3aTDXi8t0qLoYUQGI932JwF4=;
	b=ugtcK6lcyECg2D/23k7907fdk46PBc943yLdSmZS253Sy271BBqUEeGEKr15N8rr7hc1
	 wgfWgvGlmAgvtS3+ZP3eRRQ7yZDiIzb91Jd8x4SbDmSqgcxKLKxWSbnDGrDrbprnS6GRV
	 iMfGJXlluvthzvjAyLjRRnBrYS05tYROYSfGqMi2j1GRLf0TcmuTKjQbbpcKV2XbKr7PK
	 ucdrwWcqr4Uw9LwrV2V7seNEahuN9oKrW9NmOnFx5bDYVXj7r6nM50vryi2ObGr+TMEDk
	 zMOcvxhdw5QC2mDUXm/s4qWqnaqD6+8euy6FxWrtfHvtc4xy3d0RWK5mnRrO5dlw+aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h3NLrSLg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC595606A32D;
	Sat, 26 Dec 2026 23:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h3NLrSLg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980E91F000D9;
	Sat, 26 Dec 2026 23:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798329009;
	bh=dxEhH+LPZuym/mYmcqf3aTDXi8t0qLoYUQGI932JwF4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=h3NLrSLg6oNbDGNY0vkpxoEfw2lkuF8C6frwm2mJcEiE9As+inhKGA1J96KpF8cC/
	 VgUhubOAtDbPBsOtpkUhvKaD75jv0259tE702am1eRacoVVQc8ypSJf5m1wZkDW0Dh
	 Db84CyI5KaqOcZAvLsOBORZe2awF7lXY+/HlvfB0d2RcvNBV44jQSlUdmu+cDDvpVg
	 cp1994AFTNqch3ocHO3ZZ93ptk0qfLi5CJ5R7BNnSHeUxJEdZd+wlxKWejvOekg1ZQ
	 7jl3VyDfbCRglP37U5ekMJxUtXyWKUDVz2hP7Ozr9xGw5GGGPk06liLhrer2Fo+xFq
	 q0tcPmUR0JYww==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 8C293392653D;
	Sat, 26 Dec 2026 23:50:09 +0000 (UTC)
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
Subject: Re: [PATCH net] net: phy: microchip_rds_ptp: fix skb leak and
 unbalanced
 skb_push() on RX
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179832900829.1081085.558322270692804463.git-patchwork-notify@kernel.org>
Date: Sat, 26 Dec 2026 23:50:08 +0000
References: <20261218164744.59977-1-K.Prabhakarr84@gmail.com>
In-Reply-To: <20261218164744.59977-1-K.Prabhakarr84@gmail.com>
To: Prabhakar Reddy <k.prabhakarr84@gmail.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 divya.koppera@microchip.com, richardcochran@gmail.com,
 vadim.fedorenko@linux.dev, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, K.Prabhakarr84@gmail.com

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 22:17:44 +0530 you wrote:
> In mchp_rds_ptp_rxtstamp(), skb_defer_rx_timestamp() may pass a packet
> that ptp_classify_raw() classified as PTP, but for which
> ptp_parse_header() returns NULL (for example, a valid short Ethernet
> frame whose PTP header is truncated, as ptp_classify_raw() only inspects
> the initial PTP header bytes without checking sizeof(struct ptp_header)).
> 
> This triggers two coupled bugs on the RX error path:
> 
> [...]

Here is the summary with links:
  - [net] net: phy: microchip_rds_ptp: fix skb leak and unbalanced skb_push() on RX
    https://git.kernel.org/netdev/net/c/b0c0c34de87c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


