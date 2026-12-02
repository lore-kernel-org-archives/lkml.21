Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181020;
	b=IcFLilx1hOYOcXOfBfSv9UXeBmKwiWPVSWoKHFzokz0fcYwr/7PKBRrfkvX5Fs82zAhe
	 AZU2Poxw2IHaT6K76HLWeUN1vyusTY2R1oRPQbdURO1eI6YmotasvkOTupSptmBqm2IsD
	 Dv7TpTW+wDCKxxUxjzx7W8t871OO0XhPw/+E9T5xIUEIvY1kuSpZ1huGMU+9rzPVfsEEP
	 23DMH9aZ55hIHCzyTAeXv8KK2BuTcAb7bKyS7RSKP47B9b7fjDDGX7D8CRzQRJcebs7iA
	 jrmPhtDJbi1eykv1karvAB6Ec57qRuaPQdurQ97dlLfMQwWXKQIY2T13hwq2kpdHfRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181020;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=KbTJOcJZODNbIajo2Q1KAjFsRytwb+PDG1G2sJTQ7oU=;
	b=Ct5q3Fs+MAm3HYWryVI3MoUvlKgZxkWY4eSenk4yOhtZOBPaFoqyMA8MHDxyKcNAq7mY
	 Jxf54luwGKmoupl1NZiRHfvwYbehJL4WJKOdKWLmGE2fDCckgFFPt/oLquXWaiUBzJqq8
	 jErfUVqTHJAfv6CvgvcdJEdUeribU50nS55Xf6GEuf74a3tIw2DFubnJtQJhmyK9FjzJ6
	 y9lGuSqu2p4HvXeIFrmNCE7B7ht1xiwvvgcVk9q9FAnrV3Hr6n3dg/wtKEnshzmdPRep1
	 +mheZXafUP+PHs/w4OV6IRWjACQ5fIPCj7omGwYB1Ghl2y0LYT8b1sNdOzNBBLWGyxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGjVEpRr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBA1606A337;
	Wed,  2 Dec 2026 03:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGjVEpRr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F31DB1F00925;
	Wed,  2 Dec 2026 03:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796181020;
	bh=KbTJOcJZODNbIajo2Q1KAjFsRytwb+PDG1G2sJTQ7oU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=EGjVEpRrYXq3C5cq6A1tiDO/8brpeDvFe0LXCTRiMU7EeXfMFKxMnYaBQzwtB17ui
	 pbs6B1PoAO/N+Mh9bMAh0QcNKXhZL4dwzZPLSMP4jFmv/CeeHuJigxgV24cpG+qSXh
	 hnlhIo0ub4lEnpx7JWmdR4Onvo1Z/OzHwg26lJw8ULgFbKiTA6NB/AwtA4U6oW9XRH
	 YhdJHTzdZEF9+rbQC1QzSeb6lYy2yfAgRlf84Sre0BZSC+UY3SAfMSfH/NiMeeep6Y
	 uHm1SvrP9/h9DWAi50l3HsGK6uwMUVOjcFOV1gCfdL01UdI5vm0UzOyy9YFijSRf9Y
	 OWQJ8+cGxqFRw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB963380821E;
	Wed,  2 Dec 2026 03:10:19 +0000 (UTC)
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
Subject: Re: [PATCH net-next] ipv4: route: do not allocate unreachable dst for
 non-IP packets
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179618101850.1147029.17119012377499567514.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 03:10:18 +0000
References: <20261126024858.4013811-1-sammc@google.com>
In-Reply-To: <20261126024858.4013811-1-sammc@google.com>
To: Sam McNally <sammc@google.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, dsahern@kernel.org,
 edumazet@google.com, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu, 26 Nov 2026 13:48:58 +1100 you wrote:
> When ip_route_input_slow() reaches no_route: (from a missing FIB entry
> or !IN_DEV_FORWARD(in_dev) for a non-local target), falling through to
> local_input: allocates an uncached RTN_UNREACHABLE rtable
> (dst.input = ip_error), increments in_slow_tot, inserts it into
> rt_uncached_list under spin_lock_bh(), and attaches it via
> skb_dst_set().
> 
> [...]

Here is the summary with links:
  - [net-next] ipv4: route: do not allocate unreachable dst for non-IP packets
    https://git.kernel.org/netdev/net-next/c/c8e3f2248265

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


