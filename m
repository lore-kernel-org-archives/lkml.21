Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636017;
	b=P+uQE6wng28lDKC9lQN9ZblY4aAI+g7QTPqI7CDnlwPlrdRYHf8+OzGU17r1Kxm4Z7eF
	 r1VFkm/PGdRUikQGsvOy+psbB29EepzzHE3JvGxJ/raEZ28AZ4/7d1fIJU/EkWHqJX/dN
	 YFFiLqvlIisgxtVXuKwtwkQOZbyITo0FY4NVV2+W8DcUCNSOHrTimADPYMGeLzFVmaDmG
	 NNQ+gnhnxU+jqFCjw9/igMkvk8O9l6jnWvvnEUrgyjm41se7/pBNcmjtObDAB0zuejA5K
	 Dyv1MALHDXnt8RLVxtLad4GepGtExbarmwf7RPQjkH81NxH/u6LW0Ow2SQc0jW0AyVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636017;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qXjLayGJsU1vxduHT0zHeJWSgqLJIeB9RuJfuD0pH4Q=;
	b=wv58DOM3lr1KurOKru99YmO5b6ge5PE1QBNKJbZCh7O0Yr/Uh05olizg91VyivxEEnxm
	 tM3yThOeUHmT3fDaxUij6m19pencRXQcSKDQq4R4zPKwqMnL9pOaiQvSQO4ZxA/ErGmp1
	 U1HZ/p+dsMbNvOrr7cPXjg9UXgMO2QbNCz+MG1WNgsFK2ki3FFPxQn2rhuOjw7mQDsS33
	 rAiSfTK4oZz3TyLbz+KydFWn7JIMTKuHj4jxQ2+nQPfzzXB4ko/4rT5oQ6cMK95o0UW+W
	 ziMmvJhu4Kct5pxDjHm/aILa70xE/DLzUcxXxcitjfeZGTgnjtXbWT4huM6iPpE1Kqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UW8WJSDr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22325606A68B;
	Fri, 18 Dec 2026 23:20:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UW8WJSDr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F17CF1F000DC;
	Fri, 18 Dec 2026 23:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636017;
	bh=qXjLayGJsU1vxduHT0zHeJWSgqLJIeB9RuJfuD0pH4Q=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=UW8WJSDrcoOgdDVE62WXf7gzOMe9C2TnxBH3qOSGAUnGFgWg85muVanR0DPeN3N/C
	 PiaaP9ku1V5UOPWZ15O8gsvio4ocA8mCWwlCWqQOu435Lm+w4t/kU1fFeWx70vLe4X
	 uCzXpFS6HzOapmTkj24GDa3ElKl8QWdJ6/CZUBw9CyJJjVDj9E3wIR+sQ486NkYsEc
	 8BiPNZoQpSac+qoP4WA1iZf9pYyeIZ5ImBVqg0oxUHNLtnl/Q+BpbTaasA0txDYs94
	 kBDyPKyUZ/V9tKWgLLX7IElLD9sz7OK+AE7HKqtr0Vn5UNhm4Nii3GxyyuMvAt4W4z
	 ndDUr6qfuVqEQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C21392ED76;
	Fri, 18 Dec 2026 23:20:16 +0000 (UTC)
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
Subject: Re: [PATCH net] net: phy: microchip_rds_ptp: remove matched rx_ts
 entry
 under rx_ts_lock
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763601549.2024598.15362526652000035586.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 23:20:15 +0000
References: <20261212105433.82915-1-junlin_0118@163.com>
In-Reply-To: <20261212105433.82915-1-junlin_0118@163.com>
To: Junlin Li <junlin_0118@163.com>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 richardcochran@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 18:54:33 +0800 you wrote:
> mchp_rds_ptp_match_rx_skb() finds a matching entry in clock->rx_ts_list
> under clock->rx_ts_lock, releases the lock, and only then calls
> list_del() and kfree() on rx_ts_var. Concurrent callers of
> mchp_rds_ptp_match_rx_skb(), mchp_rds_ptp_match_rx_ts(), or
> mchp_rds_ptp_hwtstamp_set() can corrupt rx_ts_list or double-free the
> same entry.
> 
> [...]

Here is the summary with links:
  - [net] net: phy: microchip_rds_ptp: remove matched rx_ts entry under rx_ts_lock
    https://git.kernel.org/netdev/net-next/c/3606f44d669b

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


