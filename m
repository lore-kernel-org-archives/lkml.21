Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797389408;
	b=4IOYvS4TgMoDiLEqh0LDcb6ESgSWeEWEbCGGyME4ElQtpFsFyvIuF40eRjxSj6LNXcVl
	 EcPIq7AHBHQGF1TxGG8iUrDiSa1mOzOc8VpPw3u0MQ4lgkbhwvBAJNQ1lzHlJd67LUc/u
	 F4s3fX2g1hyFXsD61X0ujpESTjgJUn6gjIlXt+oShr+bjy/F883QLW0F7+H0Pi6ldIwOg
	 BX75WuscQJ0V+XdlnJ+YVe7p/p9oEHB/NjhPbykBkkJJ3KdmF2U/lWvpoE7CBLS1OGAec
	 vThNijRUNMBZ4Ek1s1NGuWUgjHTQcvxUfsygZM7qZ8zdS6YQ3FZ6gRLScdGshZxoBrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797389408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=eOaUUpOAyvLo/8PAdm8aKc4l7///eTzXeOS7aikkQY4=;
	b=Usm7DN2CTDqjhAGXyQS4CEyy8eKUND6vW+zkXAEa3o6TUIMqluDP/BwsIeufIDK/t7MZ
	 opmBOwFOiOQ3q+QIsej9AHcZKPIkrdUiILF3XkOhZtbiCmAXDhClI5XlgwTP+iecHJ7tb
	 qqkK9iyyOQdYNtockFcVyWCjc7DMubgXRBop7WMAC0aD7GNUB3Hwjce8NcTmxWdsxOR4/
	 8EDyBzyaxL6KQTRwUz5hT9Y3exsXbX/38aKQdhU4qFNHU7k3yOVp8vUcBV8JotmLFaNi7
	 cuWALSNz2j1sBkSNnaHBAjMTdkgmJI/48kCiJ+xJIBG/Sm5FUGan8KiDOy34v6/juSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amJfFRfJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F26606A31F;
	Wed, 16 Dec 2026 02:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amJfFRfJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FF661F01565;
	Wed, 16 Dec 2026 02:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797389407;
	bh=eOaUUpOAyvLo/8PAdm8aKc4l7///eTzXeOS7aikkQY4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=amJfFRfJzRboKajz0mBTWvNhFoFT0bcUmzqmBgEGcGVKE1IiYR4OVJWpx9euqZqIA
	 D7OGwEJiAX7xHWv8s6YfLTp1HjWClgajgU7LJApxoZykrCNrb7g8F9cJZkv77pMTQm
	 Lf28IHRGLq53S2NSGfb7ZZKU6F1u+7yU0UVF+ATVndOL+dQps3nf/NGGGp/ULsOCKx
	 7M34vAqdpDjGnpVNjGTWGTAfNQtAqSQ4H78rRoFbAvEP6nxRG/mrpuHKf33hXAPdWk
	 2Nq1t4RrVY2S91ReyOUryX2tHfaSY0m35EsP/27HJDiwFk3VuAmoH0+56mAuWFYKwn
	 EtDGlLsTFeLyA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96BE1392ED3E;
	Wed, 16 Dec 2026 02:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net: dsa: sja1105: Limit the bridge ageing time to
 the MAXAGE range
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179738940615.815513.12062166894063382703.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 02:50:06 +0000
References: <20261209-kbug-l1930-v2-1-ff14145280ce@illinois.edu>
In-Reply-To: <20261209-kbug-l1930-v2-1-ff14145280ce@illinois.edu>
To: Weidong Wang <weidongw@illinois.edu>
Cc: olteanv@gmail.com, andrew@lunn.ch, davem@davemloft.net, kuba@kernel.org,
 pabeni@redhat.com, edumazet@kernel.org, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 09 Dec 2026 18:31:24 -0600 you wrote:
> From: Weidong Wang <weidongw@illinois.edu>
> 
> sja1105_set_ageing_time() stores the ageing time in units of 10 ms in
> the 15-bit MAXAGE field, but the driver does not set an ageing time
> limit, so the DSA core accepts any value. An ageing time above 327.67
> s triggers a WARN in __pack() and is truncated to a much shorter one,
> or to zero, while the request succeeds.
> 
> [...]

Here is the summary with links:
  - [net,v2] net: dsa: sja1105: Limit the bridge ageing time to the MAXAGE range
    https://git.kernel.org/netdev/net-next/c/7224a5a6cfa9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


