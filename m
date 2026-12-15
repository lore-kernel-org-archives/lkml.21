Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301210;
	b=XC7R/zP8F4ZZdtrWa8dEq1vn4Og2hPgizOFOg+9ML2T+AbcMhJ1W6mPTP1DOovIjBU+v
	 CqfUwPLuLvXhO3iPJUhJsFZWiSsXoukiMARXBU4neg09D820yOtaq1EZM2cbnOSafpgWM
	 h01i0Glp7KlufbRsKSzNNczfDYFXxJrMcM+ySirH9c79vIdJwTEJlFWMyxS/Kd3bmIk01
	 PnZwmHFBRhd/7th6MHzLx84Yz0qCTl5aNITMUl7q5QBNyvglTJySNmtlko2dBLOItmukJ
	 x1mh7YCsOqDK6oWj5jVP+1ng7+NvXLHiof2ADgQ6l+6eP70D35ooBbJJUt/tTst+HFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=D7iwUwOXFLMTP6Zg6ph6MbyOprWRWuQgQA/UNvuEQ8I=;
	b=T9Ow1dS5xNRO08jOuc2NpkXYUWQBtGjEf4Vb5+p6nJXsP3tFfyAmedypGR6HFOsL+6CX
	 jQMdwfm8hfvip4E4b07Tr8VVBlmYgaOOOqNIxtYx9qPR3OpFlUQMY1lfvL5RBMDdeqLVY
	 eISU8SqmjLW0T7YXp5Fms1hEO8Lq7YX8veVWfgCfZQNY60by3x1A70jFQ0JH8vk5av8xe
	 pE93PnUYiURluO+awlsYzNknBCWmoWb8R3fGjQ/Nvvvy9TNWsRJUn50sRvqFk7JZdcGiE
	 5Wljg8WiVPEo7yTOMQjVlKhbRoD0koxswNV7ua4b2SqdGpbEDdVksqvlI5eMg1N+83Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJUu+V3h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F60B606A31D;
	Tue, 15 Dec 2026 02:20:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DJUu+V3h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCE1F1F00936;
	Tue, 15 Dec 2026 02:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797301209;
	bh=D7iwUwOXFLMTP6Zg6ph6MbyOprWRWuQgQA/UNvuEQ8I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=DJUu+V3hhOjIy31svpBDTa3bCGPoxqoViCwJmmFZd5Ewik2G9bU1Jmw2dh1U/rCLa
	 4PpEvIYK5AVdc7TNScFxUtkrjnNsCtBz/sIe9XPdNwFf/h+n81Ftp4gZdrQF4foMAS
	 n09ROdjkxphs7zgH0o+cMPqF2Xtk4gg3aHGV6Uoo+A79QZ2z3ZiJah+EHoOK8DGJJg
	 4Ma1f35iGWUkQ0mjIUcOZhWg6DXq5bhPqi6ucdZNxXR/fq5yzeArKMDado5GfCjA0+
	 mS4yr1+QChb14Zqt5viA0LiWnpZOvSfk5u9U9JenIxtFZAmkn6AAM3jO2wnbSSdmGf
	 +nqa7vsEY0Qkw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3ADD3805DAD;
	Tue, 15 Dec 2026 02:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net-next v4 0/5] net: rnpgbe: Add basic management and
 statistics
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179730120865.3801267.3939999234793113201.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 02:20:08 +0000
References: <25EA837B857E65F1+20261207024924.2204574-1-dong100@mucse.com>
In-Reply-To: <25EA837B857E65F1+20261207024924.2204574-1-dong100@mucse.com>
To: Yibo Dong <dong100@mucse.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, vadim.fedorenko@linux.dev,
 u.kleine-koenig@baylibre.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, yaojun@mucse.com

Hello:

This series was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon,  7 Dec 2026 10:49:23 +0800 you wrote:
> This patch series adds basic management and statistics support to the
> RNPGBE driver.
> 
> The series introduces:
> - Basic ethtool driver and link information
> - Link settings reporting for copper, fibre and backplane ports
> - Copper autonegotiation, speed/duplex and MDI/MDI-X configuration
> - Primary MAC address changes
> - Hardware and per-queue statistics
> 
> [...]

Here is the summary with links:
  - [net-next,v4,1/5] net: rnpgbe: Add basic ethtool support
    https://git.kernel.org/netdev/net-next/c/72b048cb64be
  - [net-next,v4,2/5] net: rnpgbe: Report link settings through ethtool
    https://git.kernel.org/netdev/net-next/c/d912c19f912b
  - [net-next,v4,3/5] net: rnpgbe: Support copper link configuration
    https://git.kernel.org/netdev/net-next/c/9fe3b4512456
  - [net-next,v4,4/5] net: rnpgbe: Allow changing the primary MAC address
    https://git.kernel.org/netdev/net-next/c/9e9299f2aff4
  - [net-next,v4,5/5] net: rnpgbe: Add hardware and queue statistics
    https://git.kernel.org/netdev/net-next/c/1c3e53980cd3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


