Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185210;
	b=4DjvZB92IIqmfLXKDOtHrxD6D3DsMm4sQLdRhWxeV8Ee3ote7ulZw3KOi3vc0wfsqG6P
	 W3Qja3ki9brkJbucfG3i268iklGhO1xsXhnfI55wLs2l6Od3mwxZMh8t20vi//MIzqYnp
	 slBeMv4PF5wLegV3wcpsSBnmI1JGilJxr/GWZPyx5kUrMOqKTbFskJPanG6bsqpK6k12u
	 rFyKKLXZRNfQmTWKtcSKFU7B6VthgZgwa86uMlTVcTUIWy6z2MQ73JA+POanEp9Xiyrsu
	 smrNe+vQ/zN95kl475fdMUWTPv6Xa1mk39cMokcKf4qIhBRtu6wUaEaY3CWGaXnTXNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185210;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GIxuZUpDLO+1mxiKLTRO/6NNECZUHT3YL45SVUn2YEY=;
	b=bydPn4Lh0Y1gJXOlHfaGK/ynI7wFzAzfZpMTvXXOFE0cJWn5rdNpDa1pcFU30s4ByCbV
	 28SiSfSX7nmz3AGHLa7HH0KaQh3mwL7qEt4r7mpKjcpQY6e5kXr9/s068g6VIIu+IUQux
	 EmnF87+deaFHMlHdSUESLejPVsVLeqPQLUTp1n03L1W3zLOwoYWBR53033guaq/ZDdze9
	 YB3gyu+wmuKDvSNNCv2GDr+EsxnYyPYZ0nsQ39MS0LLM+rpgYO+pvWTY/mtneMd6mf8cb
	 hRBjjSqZK3Qha0i24dzbFHl3+NXCYxoBwQYF71BHNDOvr54ws5fmPHNsICRQhU3qwBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Hx/8E3Iy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFB7606A31A;
	Wed,  2 Dec 2026 04:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hx/8E3Iy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B775A1F000C1;
	Wed,  2 Dec 2026 04:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796185209;
	bh=GIxuZUpDLO+1mxiKLTRO/6NNECZUHT3YL45SVUn2YEY=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Hx/8E3Iy7jMDYTSznqjSySdOlbWIKc+8UTHkVid/556VeBf/RF/dNxVUwzoQDt6gu
	 jgt4PANlZ0GzOihHVgYB1HLrN4PG8o8VDElSF8a5YzHiViIKHn2VnprWJ3zrCVC1Dx
	 wz7vo2UWQtrBKDxzFzT3WLn6OcNaz7zLlA9cpuquSCsz/o7XE+tZ2khJwZxmwSwhRO
	 iX+eOwpB1YWPDJfOZTzlOWAHg/SQCFsitTKs0FJlwSf4TTCwWxzkkoSO2sC3hvIXw1
	 MFKKDDH2QycNheIIdP1gVtnaQSqtKHWGTTvg6kT3OOEeK0cMFliPFQ9iJ63CNdVTTZ
	 AEW9YC32H6Qug==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AE8A9380821E;
	Wed,  2 Dec 2026 04:20:09 +0000 (UTC)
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
Subject: Re: [PATCH v4] net: ethtool: do not call get_regs() for zero-length
 dumps
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618520824.1177297.893368562944452137.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 04:20:08 +0000
References: <20261127072348.5277-1-25031212351@stu.xidian.edu.cn>
In-Reply-To: <20261127072348.5277-1-25031212351@stu.xidian.edu.cn>
To: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Cc: andrew@lunn.ch, kuba@kernel.org, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 horms@kernel.org, byu@xidian.edu.cn, wencheng@xidian.edu.cn

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Fri, 27 Nov 2026 15:23:48 +0800 you wrote:
> ethtool_get_regs() passes the user-supplied regs.len to the driver
> unchanged, including zero.  A zero-length dump has nothing to fill in,
> but the driver callback still runs and may use that length for its own
> I/O.  A zero-length transfer cannot move any data, and some transports
> report a warning for it, which becomes a denial of service when
> panic_on_warn is set.
> 
> [...]

Here is the summary with links:
  - [v4] net: ethtool: do not call get_regs() for zero-length dumps
    https://git.kernel.org/netdev/net/c/0d39bf812678

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


