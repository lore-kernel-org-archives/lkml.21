Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510812;
	b=X3ctnhrgmLNF6SVxpQrP3cgK8+oSqIuhiM7tssZWEZZkwvgVEghRBzvbZyVkowXwN6FM
	 VFzvRxAIE/G4/R+40cdBp/j04lVCokVZAc16UlDuwpRaINL4wnyk5jebaUULJYW72mXch
	 ovD0K0E3WvDcsaMdIalBfAPOYR7m+HbXdC9Gnh91Gka8Yy3xzvH0y9EY2zFL/dFDxkGe5
	 i2eY4Dbd9owm83cXdE9b+lbTeoDUHB7hJWUgIiDqeYylguBsup7gl4wMVKee3WCt4Ubx3
	 KC1ok/vWwDehn5PPZpMpoikB93bQ5+gp6+aw467+4s/1yVIG8TdiJm5ZYN4pKiS7t/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510812;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=gZLm4S0hyp4Ghfs6EJ5Omt2GW90LGlbcMJZc4FwhbIk=;
	b=ioCshqxaAqtJ8Zbj30kT3tTxDS6nVYPm9c16o6JlgcfzrdhhBSK2CXNrQmFXSV6EP5Q0
	 unil1Oo7tG4F64F8PS1o6cjMoycqbYCSIwxZ2V4lTxUglvl5d6YDyb46mAM/8ARRrvNBQ
	 NvSnCvGLKzpPIMAfRgr6f2EutjPRVpG34LzRKyobgPpgwZqPfvWhuv4hD1mX7TYm/stnN
	 ToQOaBQ/KMorXmaOMSlXstIVaDfCKsJIXJln7B0rD7K4vsvaa6n+5P3NtVboVmWTqJ5lR
	 UxKK35olc/QZ8NNqE2aXF/5rFRUDLPAG0PqfRguIAuXMINWYN003sOEG46Qpwuk4aRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrDLv9Bw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C966606A685;
	Tue, 29 Dec 2026 02:20:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrDLv9Bw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39AC1F00936;
	Tue, 29 Dec 2026 02:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510811;
	bh=gZLm4S0hyp4Ghfs6EJ5Omt2GW90LGlbcMJZc4FwhbIk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=RrDLv9BwSYCeD2hOHNGBxSxmdkAZioUVLbnp1LJlydsc8dRUD9pHPmI4JbRlPE47u
	 +XaNfbEr49FtSTJopjmOKiuF7yGNMxfnDhjRptn6joXN6HFmNboUZwiAkG73TUdwtI
	 0Ohp9BH6wfkDFQnOaYaIHPqbHFATkxnNEoGqhr7OEkVdHgFiojxvjra4f31hZ7bUyU
	 nvcUSabxUqkZE+DEFZBTipvN5QeYIQTzI8bOEoxzqIaucZZNVeHMsutibtduRkNA4m
	 N3DKIlBRFas6CUR6MFyDY+h0RJRkcftRpxFDNhXjuQRGr5WdGT1aKoDRIPMdXDvvOg
	 TVJcfWhBa3Rnw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id B6C93393106A;
	Tue, 29 Dec 2026 02:20:11 +0000 (UTC)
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
Subject: Re: [PATCH net v2] r8169: fix LTR latency values for RTL8127a
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179851081029.2124538.18352868149678873120.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 02:20:10 +0000
References: <20261218033908.574-1-javen_xu@realsil.com.cn>
In-Reply-To: <20261218033908.574-1-javen_xu@realsil.com.cn>
To: Javen <javen_xu@realsil.com.cn>
Cc: hkallweit1@gmail.com, nic_swsd@realtek.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 11:39:08 +0800 you wrote:
> From: Javen Xu <javen_xu@realsil.com.cn>
> 
> The RTL8127a LTR latency table was copied from RTL8126a, leaving several
> latency tolerances too tight for RTL8127a. With ASPM enabled, this may
> hang the system under heavy load such as iperf3.
> 
> Update those LTR latency register values in the RTL8127a to relax the
> tolerances to match the hardware specification.
> 
> [...]

Here is the summary with links:
  - [net,v2] r8169: fix LTR latency values for RTL8127a
    https://git.kernel.org/netdev/net/c/ad76247f3803

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


