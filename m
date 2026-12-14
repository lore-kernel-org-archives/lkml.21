Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247807;
	b=rAv3g0mnl6Eyj6ZgDvgLChgBmn29K8i8/RrR1tE5Zm0cZsrAwZyke77OJv0X2nJftA1K
	 cEss4afg9M4nEAuyyxqmpQTq2KFWcQq3zp4J1obXkSd4zbfVgck6uly88YPv1i6l1JrLO
	 HWxJbpJlPI3Hi3R+tqOG2jX09T33bdbpTrOSFtdo3pUW5OIvBjodX0S4XJlPd/5HrYc0H
	 O0A4m0uTq7kDSnVf8/NuhFbRyMxgK/91m37f5hKAxVErAVOB8Qui9u3mm52vBGx5sMzH0
	 m/rYM87FW0sqg73kFyUy6oXiFyak4WpIl2VfphUcy/TOL3651HvyX8a5Nl9SyQTRdcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=qdSDuBKSUfTCsUQJWAEpm4wlBbfW7KTYTw8o0+yTTQw=;
	b=wouR8xKnw2WK0t+545PhAGKwHFK6rRaZEmd/m5qmmQy4vrCW/4CzQK9TCQgiOmaGgsIx
	 pPQ7wmMxY1dTxyjqPWZNB2w/XKDnNxW15WXj9vHu5jXK2maTS2RA0lqihnUKuy9t9+UII
	 AWIUQK7JRatapIKshpu0HtG6Sg0rEELQ19m9NfswmFBatyrmfW+/sYXC0hbypPeA4YSMT
	 dcDFHB8NRxBh1dKht62jMsRN+Uq/7uJbiC2wjzu1xSxWrfs+qbYD8XiRXoy+A1H2a5ded
	 BgjUZOAi6FK79WHeL6ZPMCVNxZ3b1H5sOcs2SUw7f6XXUg1+33uNEJnF7hMydMo6isQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqCG6SQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66253606A68C;
	Mon, 14 Dec 2026 11:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IqCG6SQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC6411F01565;
	Mon, 14 Dec 2026 11:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797247806;
	bh=qdSDuBKSUfTCsUQJWAEpm4wlBbfW7KTYTw8o0+yTTQw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IqCG6SQ5+DFUa1bo97H9ypD1BJRYU4tR1vNbxtTVL0UDue9JEffKZZz3IOHbWUHyp
	 UYM48pNUZvF7wyzdUPa65Iv0nANQJtsEV4heOnN3T2cdH6iwRaqX2gngD8cNE8X0L6
	 gBj+sYZiX7mQoCT8VoZpnL/FtWbD4SD5+CYPfBWYF5uhw/rbsz8QJqfhtckJ4NBo3e
	 vq5CC/x3NGb6y/i/scZ05dKB90SR8dI4Fwz3iHe1UfAqXUtuHT1hyxnyt3m2myfOIv
	 72VsAP7iycWkyGqpBym+KPLDGzBdPzbb0MHEk1k97GrLHeZHC2Y5yOsCZZ++8KdrGv
	 kyJ4OkyQ9s+BA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3B983808236;
	Mon, 14 Dec 2026 11:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net v8 0/2] net: dsa: sja1105: preserve the PTP_CLK pin
 function on disable
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179724780565.2857207.2239900182775107627.git-patchwork-notify@kernel.org>
Date: Mon, 14 Dec 2026 11:30:05 +0000
References: <20261208002852.27463-1-ahmadexp@gmail.com>
In-Reply-To: <20261208002852.27463-1-ahmadexp@gmail.com>
To: Ahmad Byagowi <ahmadexp@gmail.com>
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, horms@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 olteanv@gmail.com, andrew@lunn.ch, linux-kernel@vger.kernel.org

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon,  7 Dec 2026 16:28:50 -0800 you wrote:
> The EXTTS and PEROUT callbacks share the PTP_CLK pin. Disabling one
> function must not switch a pin still used by the other function.
> Keep disable behavior independent of the mux selection.
> 
> Changes since the mixed v7 series:
> - Split out driver patches 1 and 2 as suggested by Simon Horman.
> - Keep the EXTTS code unchanged and carry its Reviewed-by.
> - In PEROUT, select the pin only after validating and programming
>   the timing registers. Do not add rollback after the start command.
> 
> [...]

Here is the summary with links:
  - [net,v8,1/2] net: dsa: sja1105: keep pin function on EXTTS disable
    https://git.kernel.org/netdev/net-next/c/b5f4d93760bf
  - [net,v8,2/2] net: dsa: sja1105: keep pin function on PEROUT disable
    https://git.kernel.org/netdev/net-next/c/ee48742f2fc5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


