Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796010632;
	b=FDeLugLFw1N5CL8rB0PpSNXPM2fC4GSKrYcVnJyyBBSHYwZLMQIwxAN1RsIrR9yLVJGE
	 njR5pqFJVg8XKr7eofZNl15Kx6UR+kSQjW9ty6mZLBJxUFAjprFDXmJE/vI5Ffc7pq3QO
	 R7m0wbhqEhjyOlBGjuWpO0O9FlK7uFR4caX5MF6hnov6AjSy+dvDvEhqHFvLyaLP+J7MM
	 CO+LEupIOei3HHw1jCK6VxDmmEsFBSpFO33q11RJY6xKZNQ282VkAe04NsxcmuJivzQ8V
	 eHgoAO8cpzR9PtB3V3LdMp0T6DsB4h5VKmn2jmK1QIPSVgdS8eMQhwoVBSqTq+CLHtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796010632;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=YRT6JwYXTmnF4vOEcVQDh4BMUne4mgpJsLa6Xla3pBA=;
	b=FEIvZxr915Nja3vkSZXFGTg6hTP55IEd6faXSW1offbfCEkvOC/UBqlyoqDzWypXASPk
	 7h/hop6+wd65XKZpz1jk4cm1KggxIy9Gx8LAkHPsbL5LGmGbqgylYJdwqQRJwvZ4RZe+l
	 VlZUl7pLexDcyLR15pJ2ecvnI8wGQDREhRwN0po9z4zy+rskwtAgTw0N9rXi8SLNmWI5L
	 irFDvphRvXOgK8Uuhluc3+N6fpZkQL6abbVb/sNxaG0RVv5PIns15YvaR5LK3GZgLpcJ4
	 NOEU33HKHc0DN8nq3KSyOcglNNk6HwCxk+IPhsicLvObcgJY7RsR2w5JQXG4CpIHrWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcvzBORo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65392606A335;
	Mon, 30 Nov 2026 03:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BcvzBORo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EFB11F0092C;
	Mon, 30 Nov 2026 03:50:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796010632;
	bh=YRT6JwYXTmnF4vOEcVQDh4BMUne4mgpJsLa6Xla3pBA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=BcvzBORoq37AkvfTKmx/NfEFgfaiMWJBHC5GmzvMjt20yKzYoKKEv6xhBlWviIIeB
	 l5mv82n1djTsjeM7dS31tA70AoKmhe6ptbDHqZEUGV9OfMiLgbk6BJj9wxiVku4xeP
	 uD5inJ+MrxDBzSz1K8rKKnUCr24GiSCrcXrQJKExHeRqLjbvyzIZjt3OfQPKHmcNke
	 Y5Tmr5W11uR9E6arjPfcAaTbDzq7leXv+LnAa8m6XUNWikelps0Kuz6apKj1k7sxkS
	 aTwoTRmo5yuzIxHTGdqZln0QmjvizaRQypshF3lVTfFwIeFlDvOmSTEGH8QriD8cT7
	 aih1gKhKo4ecw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 346CF392EA7F;
	Mon, 30 Nov 2026 03:50:32 +0000 (UTC)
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
Subject: Re: [PATCH net-next v7 0/4] net: mdio: Clause 45 support for
 mdio-bcm-unimac
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179601063074.3033121.8819840161664322981.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 03:50:30 +0000
References: <20261124185820.3954716-1-florian.fainelli@broadcom.com>
In-Reply-To: <20261124185820.3954716-1-florian.fainelli@broadcom.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: netdev@vger.kernel.org, opendmb@gmail.com, nb@tipi-net.de,
 bcm-kernel-feedback-list@broadcom.com, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, linux-kernel@vger.kernel.org,
 kudzo51@gmail.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 10:58:16 -0800 you wrote:
> This patch series adds support for Clause 45 MDIO operations within the
> mdio-bcm-unimac driver. The series breaks things up in this way:
> 
> - make the C45 bus scan done by the MDIO core carry on when nothing
>   answers at an address, as the C22 scan already does
> - scope the existing defines to make it clear what is C22 vs. C45
>   specific
> - rework the polling completion loop to be a tighter loop
> - add support for clause 45 operations
> 
> [...]

Here is the summary with links:
  - [net-next,v7,1/4] net: phy: Map C45 probe read errors to -ENODEV during bus scan
    https://git.kernel.org/netdev/net-next/c/f333eb1ccd33
  - [net-next,v7,2/4] net: mdio: mdio-bcm-unimac: Define MDIO_OP_SHIFT
    https://git.kernel.org/netdev/net-next/c/b2543f9172f7
  - [net-next,v7,3/4] net: mdio: mdio-bcm-unimac: Poll for completion at 1us granularity
    https://git.kernel.org/netdev/net-next/c/583ab4717d9b
  - [net-next,v7,4/4] net: mdio: mdio-bcm-unimac: Add Clause 45 support
    https://git.kernel.org/netdev/net-next/c/c4c3f8251bb9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


