Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730866;
	b=KTbT57SBNLSjS5FMGZYIDFTPoG6KhEzpiKuHAgGiTY5ellm/qbtO6Sa6keMuioXCjYnW
	 FK+k9iNbaSqEL+VBLzymM6EN2c74bCKSSV5v/MB/YAfOe9x39lo5ZDoKWXTiTgFOu7No8
	 Firxass2TIrstAS9V7Y8/NgLHEKWTUjIkQpQoMhe1GpOzQhBNP5yvcS91xPU3rOWtsVSD
	 PxSmrbIvJ5wSNtgM2E7p98Wl1wu8eU4nGRrrn04Phi3S2TsdUJ5S/GDySdWZ8usAJms+6
	 yYIFjx+El6xZBxMa0yaacOmH7gKAfIIEOP94Kvra6snVu3mwiz6hFQbR3r1JEI1jMfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730866;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ACQ4ofVbZ7Rz+pECuyuSiHoE3CcDxRgI/nj+ccGcqkA=;
	b=I65dZ1Wt6C9khRn8tUXG7zeqisOqC6Q0psdlqFM9o4NBMW72EdbKYNwxDLmzvlaVz8Jp
	 h0lxrQEituMpQD+qcASSnzssbB+0WnPCNYiRbep5PLsmZzlmwdqQnqoyMVSlppZc193wl
	 OtWz1CFcjBudhsNhCq/6DRa+fasvSFEAAG86OgWaB0XyuQUcMO+d5ZkDEm2TuCI+yOGpb
	 BeKQWsSIzLa+I+QnrmK14igL+60cnSRlvfPNOYNowg/IuwmaYVGQAxm0KljlkD4mPp3O3
	 9yFcTd4DwO9zMBxSqX14IVAIeISTppob9ywstna8MwfXoLI2xJ6r9HsqlMei0qAj+cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnkNcTdr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48926606A32F;
	Sun, 20 Dec 2026 01:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jnkNcTdr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 002981F000DA;
	Sun, 20 Dec 2026 01:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730866;
	bh=ACQ4ofVbZ7Rz+pECuyuSiHoE3CcDxRgI/nj+ccGcqkA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jnkNcTdr5mj88chdmgGfG3L0SxgkoliJcVZAQ3kV2j7azNPGKKALjdsaKMAF+vVl8
	 GdUHlGjp77H1PiPHwr4KBCL/PGBLSzZC/tutk3vI84utkYaH/+8lgCbrlpm0CyA92G
	 KgKdc/dY2DXa+WN8k6mbXwBjzqFfO14W6PsNaQY9zss/rPGEr45tcImnwSBndJ2UxV
	 HVEzq9zKFpP3U0uLwUt9pN8pDi9sun3tm63ijHewBubaGX55jzL7UqdhiatRay/ZjB
	 Q3OJQpdTuC4B4VNgkVcASdh1cR/dkDjHPjw7GcRLxGiuOE20J18E+mEAR3nuujStzs
	 XKWES7VIVC39A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C1D39D5FDB;
	Sun, 20 Dec 2026 01:41:05 +0000 (UTC)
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
Subject: Re: [PATCH net-next v4] ip_tunnel: handle a tunnel MTU below
 IPV6_MIN_MTU like sit
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179773086443.2565756.13165045318476680879.git-patchwork-notify@kernel.org>
Date: Sun, 20 Dec 2026 01:41:04 +0000
References: 
 <20261214-ip-tunnel-ipv6-min-mtu-df-v4-1-14f3ebe7c45d@jamessawyer.co.uk>
In-Reply-To: 
 <20261214-ip-tunnel-ipv6-min-mtu-df-v4-1-14f3ebe7c45d@jamessawyer.co.uk>
To: James Sawyer <james@jamessawyer.co.uk>
Cc: dsahern@kernel.org, idosch@nvidia.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, willemb@google.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 14 Dec 2026 10:11:03 +0000 you wrote:
> From: James Sawyer <james@jamessawyer.co.uk>
> 
> When the path MTU to the tunnel peer leaves less than IPV6_MIN_MTU for
> an IPv6 payload, tnl_update_pmtu() computes an MTU that IPv6 cannot use.
> __ip6_rt_update_pmtu() ignores it, the rt6 metric update and the Packet
> Too Big are both skipped because they require mtu >= IPV6_MIN_MTU, and
> the outer DF stays set, so ip_fragment() drops the encapsulated packet.
> IPv6 over GRE then silently blackholes every packet larger than the
> remaining MTU and the sender gets no signal at all.
> 
> [...]

Here is the summary with links:
  - [net-next,v4] ip_tunnel: handle a tunnel MTU below IPV6_MIN_MTU like sit
    https://git.kernel.org/netdev/net-next/c/5592c0a862d9

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


