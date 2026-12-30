Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798671609;
	b=abXoRXhKj/AXP5KHJZS6PijHVa1E7LVxHQ/9Qz1lPvczX7OCqpBv5JqY/9/1rQ1qgY9V
	 m73N8Be+FHtv0hAHzNT+34UmzolG1VkIM0hg4eEz8CNLixDtzseTY8LTwpg+i1mKoFE6u
	 RSXUCDEPiGEHvPUU/naCNdnsQ+xZulvumRIkLZgX68Hg6gofzyciY6ga7tGz4Hwf0r5pL
	 WowuopHwdYnvBtCCil/NB/n3+yUOlG1WzOlmKoQ3LTHfEo85zWv163ZytOS7VTqknim2h
	 WUuYeVaoYUxGxum0zHAUlm+3cF6kautEWUcRkJkxD3lbatJQIBaR3kuzd+lfjlnb6Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798671609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=BydD8jN2JuXSbYl5mb9ZHTusDnvdK9NFlErDEsHBwEo=;
	b=AwoQg4L0fXkl26lMDq4aJwXsSjP4+mhq2+hHZ5J1ZUB7Dl+S1zbGoEffb0ZVglK4eCk3
	 7LE+9w5J1Sn+ITisbcbPIrdDjz5DXo//89bH2XKpbtr9SPXIGAYnRA24CqURjqtj16Jl4
	 /KUehmG9C00Zm8qy8PgVtE7xxWT34Jsd8AbVFMauc743OT4pmyd7fGhVhUvBTheCab9P5
	 oewL1QLVOPRKcV6f/6YMtMq/5XP235no/8pBlgsA7WI5hT49UcOziGzH6D5JTCs047L4M
	 mzYGnDS1uMhXqOswVJXcddnQmRv39UfK/hTpFaPIHnETscKNNIGT1IKUQiGC+Db5Bdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCukP4jl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01D03606A31F;
	Wed, 30 Dec 2026 23:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KCukP4jl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F5EE1F000DB;
	Wed, 30 Dec 2026 23:00:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798671608;
	bh=BydD8jN2JuXSbYl5mb9ZHTusDnvdK9NFlErDEsHBwEo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=KCukP4jlYQKUsk5FqHNnVB1Yfa0Gz/FtrtlrjgMV59kCFIsMhMAufRcTqWgPEEz5S
	 s5iIHPIPR+KbvUQ/uSwOcRaThQkQ9eDQY1Tg29xWOCpGs2YYJnhChLG/FyPfvSywba
	 fhWbS23xorzwpyvvMfssimvBIHBBLmtoN7obtKiQSAqTDNMm3pp+03pCqozTyFtna3
	 IYIDfSzCrMLd8MUlArX9jiaVFuFRdXH8aapFQMdxR+BmHp3xQFmPCnwimaXXCIpVcW
	 uSkkRdPeBVb4gqqHFSbFlDSDDPAmRt8HxoV+Jjra6spoF6Z40dhhf9JTenHEcOlHFD
	 PdD4HIRG3364g==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79E81380820F;
	Wed, 30 Dec 2026 23:00:08 +0000 (UTC)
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
Subject: Re: [PATCH net v2] mlxsw: core_linecards: avoid deadlock cancelling
 status timeout work
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179867160703.3726138.2169038208197570085.git-patchwork-notify@kernel.org>
Date: Wed, 30 Dec 2026 23:00:07 +0000
References: <179843642454.7781.11989316987822387281@whu.edu.cn>
In-Reply-To: <179843642454.7781.11989316987822387281@whu.edu.cn>
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: idosch@nvidia.com, petrm@nvidia.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Mon, 28 Dec 2026 13:40:24 +0800 you wrote:
> mlxsw_linecard_status_event_to_schedule() and
> mlxsw_linecard_status_event_done() call cancel_delayed_work_sync() on
> linecard->status_event_to_dw while holding linecard->lock (called from
> mlxsw_linecard_provision(), mlxsw_linecard_unprovision(), and
> mlxsw_linecard_status_process()).  Meanwhile,
> mlxsw_linecard_status_event_to_work() acquires linecard->lock, causing a
> deadlock if the timeout worker runs concurrently.
> 
> [...]

Here is the summary with links:
  - [net,v2] mlxsw: core_linecards: avoid deadlock cancelling status timeout work
    https://git.kernel.org/netdev/net/c/32e1a480465c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


