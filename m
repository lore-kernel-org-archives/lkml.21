Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797544808;
	b=MibTO7a7oic75nenFAkxcJxeJO3IkNb5np/lcsWGR/PvCrbMmRwHFZrSQHF1q2WWUGMW
	 FFMuotNXSkinutK++aONiwSERZ8rcOW1uk7waPzz9DV2vsDKzfa/fF/PzSzi6toOOUM+/
	 1c6U+kixcdN5s9CNvoSbl0Y0nt2l+/tRAqTALspYHIJmT4z0R0XvUvH5TH7jemrJ8h6Yt
	 4soO8gkXNIaOdaWuwCsLiGk3cgnbW9Ak/JHZAo1h61O3NKhCZe46z9rieaw5zERCMqZ5R
	 5h2ukiIRn6+ix6s3fVnNFrzy2fP1zfuF7Xf9OeVngaB1Lj8oTt1hvMb4MNqgO1Vya6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797544808;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=xN7ZSc/8Vruu7flrnzDLX4Ke/n+HGuwfGPllkvCbiuY=;
	b=X3AAJR/ycG9YJzxO7fPK7Q9/vyQqfBtCchCehKW76//jwCkR43Ll+IM56eVo4P0WE6Ik
	 GrMRh7rSkmBnPBkSZs/ZCe2j7hSq138oROqov+UUsHoXrPIO7gk/YZ79ThtOlBYc6PkfF
	 t6eKfclxWNtFNCYuhlcc5O1mXlgiUQQD8vVLNc43UAV4m6FxwjrTkdw7ipBPJq7dK1U0X
	 8g2ThULz53UZTTXEkcyrvSgrEljueJdIW3bnjVvze4JiCiGnK9gSAtpV2KkP2C1KWPxaR
	 UPNwCe9rS0sXPeXKJ7rtImFkXY+UUzx4VysNxgsjCNltmlh9pe3Br0hGU6N72YEXkRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4lrKpxw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A95606A339;
	Thu, 17 Dec 2026 22:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L4lrKpxw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 029F11F000DA;
	Thu, 17 Dec 2026 22:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797544808;
	bh=xN7ZSc/8Vruu7flrnzDLX4Ke/n+HGuwfGPllkvCbiuY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=L4lrKpxw8L0DFxOvCiRKoSLlLygkHbYQ0wIw/dPaB+GLid/PG6TyNhz3dw1tEzZfl
	 SFzwN6pA2n6RDVjIJreuqJI8zeCaBuGHHETYoguyrihZkfKktrDPLQdMatSGoqtKOb
	 gu4TaMC3iliD67ZQTzKvjNtZ4sA233gUckK6PNPDfTZDcjz1Vpj+G5GkjKoo45h4cT
	 JfSuD/fzK3tS1fUJAEwLUwE1pXXo/r9LrpMioovB493+ucuDCUR8JGT6rwAkD7L/RI
	 stzu+kGECDz4ZX3p9sEzP6qYHlMYlmlYRmi7am2s4CAH3NH59754viQYj/gK6HD/my
	 GLINaOgsEP1wA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9EE8380823D;
	Thu, 17 Dec 2026 22:00:07 +0000 (UTC)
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
Subject: Re: [PATCH net-next v8 0/2] net: stmmac: add SL2610 ethernet support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179754480648.737902.5864702009285769277.git-patchwork-notify@kernel.org>
Date: Thu, 17 Dec 2026 22:00:06 +0000
References: <20261215130541.17085-1-jszhang@kernel.org>
In-Reply-To: <20261215130541.17085-1-jszhang@kernel.org>
To: Jisheng Zhang <jszhang@kernel.org>
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 sebastian.hesselbarth@gmail.com, maxime.chevallier@bootlin.com,
 mcoquelin.stm32@gmail.com, alexandre.torgue@foss.st.com,
 netdev@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 richard.genoud@bootlin.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 15 Dec 2026 21:05:39 +0800 you wrote:
> This series add Synaptics SL2610 ethernet support.
> 
> A consolidated MAINTAINERS update will follow once the subsystem series
> have merged, avoiding overlapping changes to the Synaptics entry.
> 
> since v7:
>   - update the description to address the latest netdev-bot+sashiko
>     issues.
> 
> [...]

Here is the summary with links:
  - [net-next,v8,1/2] dt-bindings: net: Add Synaptics SL2610 DWMAC
    https://git.kernel.org/netdev/net-next/c/d01dbe76fed3
  - [net-next,v8,2/2] net: stmmac: Add glue layer for Synaptics SL2610 SoC
    https://git.kernel.org/netdev/net-next/c/74620ee31890

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


