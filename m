Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797636009;
	b=NnaFVhwMPKlENjpMLPLXCn0B+6U8JgXpl6S7KvpKEc/3A4sSjgRG8nnaTpcoUAFvdGJ3
	 UEmDqe89t8/ksky7xuoPa93oDvz62JUgMFvk1Rl3y3f07UkPDX/qKBYGSHMvVqXQ9KpYZ
	 sFGF8ipVTJbk43QRoj7OEYO1ys6GeefkOjpk1QelcaYSbYFZOo4uoYv3g6jzv+qqNtrIt
	 cXEgYDUSk8mPGu7nI4M6fXCIlvvSFZ/bYA2Nl62cprQ3d4CCk9sNm1w8cD6B9aP5qJdu6
	 7o2+KfyA06HRJYDaZs0Hik/3/ny4mt8ipksmkvTBWHy+A2lCGPjM0JVSVEsm5sTyjxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797636009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=DiSyzjpkS/W9dgJZIQqlJXVVk27H0dKcONclJRWOY5M=;
	b=ZqzzRa6+pOVanHuYTlMtWlTHrA0UL7vkGzhMf6hYG8J2UIzlwKpeSlJKL1v9Yb1pZ5x7
	 l+XKL3WdW4H/yc+KaLOs6Lo7A9mi3c/Ul1IVUZdE5rDV+ykSYWfDf2nuvc4Jjf/lJilEm
	 qNXBrDUqbkc8tblD4x2dNXR578MKRcRxCqpz3kKDlc86Bsnf8fg11S/mSsXs59or0Cv2d
	 on3VgxkQkypmhdbJN5QPDegF8O8hzhPffC9wrdrd2/sG6dAXAEYyVhwErSPtM6Yo/6JVP
	 fTZsqZFftH0a9jUdnB+Jn/zIk4j4ryGi3GRrkDF26t+e1a/Bdll0uvQSdYXKL+3yFHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1kgUEsu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC35606A331;
	Fri, 18 Dec 2026 23:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1kgUEsu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4C281F000D9;
	Fri, 18 Dec 2026 23:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797636009;
	bh=DiSyzjpkS/W9dgJZIQqlJXVVk27H0dKcONclJRWOY5M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Q1kgUEsuOF6AtBvcezso9oWhG741EzfuAzc9Uwwccy7NoKf+V2hnYpi0Y45RNZBKp
	 fHr1hPmHSMIHKGhAeJEqiHCq4BMQsI5Rhnt78G+LSsul9rRKlRFy3jqv2nCHnInQfL
	 BuTAWBZfbaN6mwpzMOwjXq5nKGPZL7oEey0eXWdEctKKzfzQsrF40Du7ft6Sg4WX8Q
	 mJaKdy2ZBq2U0M0hsxXqdhngR9oKd78cstvp95V9sDof2QYi4B+QTao4ZuGCIMCd8P
	 zAwTmtCtE80jSODwHBhco+EtXYQFF4rIkijALPSjEYcCpzGQaXJBLZMmOBkl8ngMQN
	 4aGiTSZoWZ5yw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC77392ED76;
	Fri, 18 Dec 2026 23:20:09 +0000 (UTC)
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
Subject: Re: [PATCH net] net: dsa: lan9303: do not dump multicast ALR entries
 as
 FDB entries
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179763600825.2024598.4536775999275272565.git-patchwork-notify@kernel.org>
Date: Fri, 18 Dec 2026 23:20:08 +0000
References: <179707918233.2593909.11728866358269906155@gmail.com>
In-Reply-To: <179707918233.2593909.11728866358269906155@gmail.com>
To: Alex Guo <alexguo1023@gmail.com>
Cc: andrew@lunn.ch, olteanv@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 privat@egil-hjelmeland.no, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sat, 12 Dec 2026 12:39:42 +0000 you wrote:
> alr_loop_cb_fdb_port_dump() backs lan9303_port_fdb_dump() and reports
> every ALR entry whose port map contains the port. The ALR table is shared
> with static multicast entries written by lan9303_port_mdb_add() and with
> the STP address 01:80:c2:00:00:00 added by lan9303_bridge_ports(), so
> those are passed to the FDB callback as well.
> 
> Users then see multicast group and STP addresses in 'bridge fdb show', and
> may try to delete them as FDB entries.
> 
> [...]

Here is the summary with links:
  - [net] net: dsa: lan9303: do not dump multicast ALR entries as FDB entries
    https://git.kernel.org/netdev/net-next/c/154411043877

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


