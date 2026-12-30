Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659010;
	b=3myYVs6CLU0KIMi9vhO/XQcRAAlhHnQvDSwTg5q/akAimZndRcj9CJPCxrx9PswUDwtt
	 68c2HGE4pHGope8bm3E9iZxtF4oozzPA556RLK7NvzajznQQlQBRfYGXEIxsG5p6f2xCV
	 IszbyY4r8MCjSt6LdclXTviFbwLWyxHR/QuBLrUcRlGHHi7KGqx72yGwARF8QMbfo9GM6
	 ptyosmg7HYbbmIGUBdPNWa0wrD3pqtx+4JRwfyF26T/c1pI/sdfVpi/RrDrAN/l3IDZ1M
	 40HSny+7Gf5LGXmEcq7x+0WhdgeiIMTWNOFunSpMWEBOu+7S7qg8lC9DtR0IcNZEykA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Cy40WwBHS+OiuX5qIDx7ZGbc45V02X26V5EVwGKML+8=;
	b=q2twDfnzAzinMCa+AsNmqC1InIvOrIW7Si6il4i5+3IsGpJ8pmnrA0MhBDIRSH9rrDRy
	 P57E1hQA3IIVvYn1Psgw1q8TA+4nTfbXKy9AJ7G1oL34X6oyBeID3uRtWCizx+TG2Y7k7
	 ugOb0FoBZYkVQiw8R2d2CBMMySOjCXYa8riCPSQc9N+Y+estYS9SSuala5Tig+x5OQjWO
	 5jHehwltym+XDMK3bsWrPBeo6rh7JOstoUajbR3Rn6cdP4kqh/PCmAuIf20UPCY2SjYgJ
	 YVj5qyqtkEhM7L+pRqoYkVHfeqi1W5RAakU+c7sKD16oO6UgiTe6dGkzCcEacbpwBXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDETMMoz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5D9606A686;
	Wed, 30 Dec 2026 19:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fDETMMoz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46EE71F000DB;
	Wed, 30 Dec 2026 19:30:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659010;
	bh=Cy40WwBHS+OiuX5qIDx7ZGbc45V02X26V5EVwGKML+8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=fDETMMozHOjo0ajuRKqPvew9yO5NV6GpxA26wxklCjbBWUX3mXtGd7aMtc9/T41Ub
	 92ol94hoVA0HPmQOYONNXWygR27qflGfzqHVvCQAimDFnKGPtXiILOUQTzIRgtIdUC
	 2E4WFcZ5UH2Pq33SW1556XhYGlljEY755gJMABy+vZgTS1ZPWMSB297G6i4U0Jyp39
	 dYrGuFDY8oG65jpyoMpU2HNobpmwRgFRjb4DFaisrZlQSmu+YAorkTjBxSo3YV0eul
	 AhTIoSHVYVtQdQ9fSXeR7aJ2QyWBm2G+qgEc8cg9D8gp09Gj0aJmhHnJ+Bux+oLlEW
	 tp8VVAZn2N16g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3CFFA380820F;
	Wed, 30 Dec 2026 19:30:10 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: mt7530: keep the filter ID when removing a
 VLAN member
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179865900878.3646847.9951925490425971023.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 19:30:08 +0000
References: <20261225-mt7620-fid-net-1225-v1-1-47799c0c0c3f@gmail.com>
In-Reply-To: <20261225-mt7620-fid-net-1225-v1-1-47799c0c0c3f@gmail.com>
To: Gleb Pesin <dormancygrace@gmail.com>
Cc: chester.a.unal@arinc9.com, daniel@makrotopia.org, andrew@lunn.ch,
 olteanv@gmail.com, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, dqfext@gmail.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 25 Dec 2026 17:38:55 +0000 you wrote:
> From: Gleb Pesin <dormancygrace@gmail.com>
> 
> All VLAN table entries use FID_BRIDGED, the filter ID for which
> mt7530_stp_state_set() programs the port state. When a port is removed
> from a VLAN that still has other members, mt7530_hw_vlan_del() rebuilds
> the entry without the filter ID, so it falls back to FID_STANDALONE.
> The STP state of the remaining ports no longer applies to that VLAN,
> and a blocking port starts to forward its traffic.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: mt7530: keep the filter ID when removing a VLAN member
    https://git.kernel.org/netdev/net/c/891e3c66fca9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


