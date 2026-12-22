Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983410;
	b=TbviI1kbMlf+Np+bYyw5y9iv9+VFlY+0R+DEiUqFvPyy0+xeQcUxuso/fAbGOLyaHc9W
	 ooNZDRRFb/RR+CkUYb4QN92ng1R6LoyaQBOleg9GwhNpKaipNL//5+su/JqswenzP8FeM
	 sfG8qjqVe5IB9NqN9iejjDdSfU349stsSRahVWI24dxR2fO/J/cTfy+UGoYg4CA/5zz3X
	 co1SITHnfLOpfU7kqYBzd5qkEST9E1f+6D9NEIH5DUpmLKJqVVxO/xWUa0KkSijp4aOkC
	 8IRmB33OJ8l2nz0KnExpqg9zQ2on/e7IX1tsEo28KrU+NEcwanOwOwdGRrS2V0SHc/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983410;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=wkSS2n2luSVGHlfKXBHn4PCnfTcrsMf7wA7dRCdkd7M=;
	b=Ro3lJXUtkl7fs0mG3z+SuCB0NzVbHGH2wPgTliLnSKDEO+qV5jPTazinouV1UBqz7dCx
	 MK04mQqowXF5b9xvAwu03sOJHX9KJQ0/NE9FwY8VMM2EAJ+3rQRYNER5TbzBNlUgImSxM
	 u+kjFqpDNbNoq8H2cxZV02Yqu+2aeQj9un0VzTjj7MUBVgDqwys34pBNnGw9cQNy98Wiv
	 CtZ1WibIcOeHmYIjD4PjtHNxwrlVvplKb6j9OVlf7tyIk/tt5cgL32Mf5cl6UbgzHqC2D
	 W+hj6XAibuBhZPvuzp6qstVnRRmV1fdkVRGVX08+teMPk4dkIeBbIVpg0JgOZnltT2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a0ODr/j/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2499A606A338;
	Tue, 22 Dec 2026 23:50:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a0ODr/j/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2D491F000D9;
	Tue, 22 Dec 2026 23:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983410;
	bh=wkSS2n2luSVGHlfKXBHn4PCnfTcrsMf7wA7dRCdkd7M=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=a0ODr/j/dhs5Mca7N6kUBedRiyvV87ml32rRriM/oonMteBjrodI7zS6QM0JF445X
	 71LrYUMZy7408cBvnc2sFaagUGHpQv0j1c5z2jgVtKWLcwWeBcmwnvCm3lr2JlySzc
	 2PIoezmVd14dylKWoOywJ9m73xd2UW++dK0+bqrMOjLjKu5yuOAeeTW87+9Wly+52P
	 pV8xQ5xMCUoZ04syjihlBVtGRR7mJwPSdo/41df4Aru4m3+ZSooASbpmBD9JLOB1Fj
	 sn8kqmM6va2/fXlYLzuXgl2pH27JkzJgGdngLu92+Xwf2y2RGeU2drlsdC77fftNyj
	 5PMmRIb7lX3dw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9D4B3808236;
	Tue, 22 Dec 2026 23:50:09 +0000 (UTC)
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
Subject: Re: [PATCH net] net/sched: sch_fq: avoid signed overflow in band
 credit
 refill
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179798340849.1351173.12557704696227254261.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 23:50:08 +0000
References: <20261217171338.1107500-1-jbt24@mails.tsinghua.edu.cn>
In-Reply-To: <20261217171338.1107500-1-jbt24@mails.tsinghua.edu.cn>
To: Baiting Jiang <jbt24@mails.tsinghua.edu.cn>
Cc: jhs@mojatatu.com, jiri@resnulli.us, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Fri, 18 Dec 2026 01:13:38 +0800 you wrote:
> Commit 29f834aa326e ("net_sched: sch_fq: add 3 bands and WRR
> scheduling") refills int pband->credit in fq_dequeue() with
> min(pband->credit + pband->quantum, pband->quantum) using fixed weights,
> and commit 49e7265fd098 ("net_sched: sch_fq: add TCA_FQ_WEIGHTS
> attribute") exposes signed 32-bit weights in [FQ_MIN_WEIGHT, INT_MAX].
> If pband->credit > 0 and the sum exceeds INT_MAX (e.g.
> weight >= 0x40000000, or on the next refill after lowering a weight from
> INT_MAX via fq_change()), the addition wraps negative and min() selects
> that negative debt instead of pband->quantum, starving the band.
> 
> [...]

Here is the summary with links:
  - [net] net/sched: sch_fq: avoid signed overflow in band credit refill
    https://git.kernel.org/netdev/net/c/e2f64e35adb3

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


