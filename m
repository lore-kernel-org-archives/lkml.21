Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973809;
	b=A4+e0WGWlpJTfX5aJ80R+U0HOViPkMDxo8iX95uJ8rbOs/xZBbShL7wo5crrucwzISfG
	 Ive8o7UWopDu3Z5X+8GVqaTxbwuIFu1ADTzj62oGXtNtP3IvEbySyHrpWpB72irGH9Te3
	 SQyNAyxAHcj7vhlfVVLeTYmD20Z6F1YRy4DWP6HMmSqnc8wg2nYSsJS0AtSCYvjIKqXTj
	 uBQoOaTYP95CFHhgjxYU5XBwAFhsJiVG+cjtI/Q9muwNQFlLKG+Gv4nxrTDAYI+mQNhvD
	 mOuewACa3YgXwEBj55BoE1pWar8zvI7WlFVFRWKhN5iG1q3D1Is7p3Zmx6Xn2dXs6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973809;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=YZKTmSO7bH6VOaCqxHhYLLqHiOnopguUNndMlez0T8I=;
	b=oYzQUichzuQkXuPtnjahrhhX4IFAkP1PTEVnY0FSmyA937eu58NYD+YLmB+fMuEusjf0
	 pLr92nmRiX4mhzWNSur5hf9eQGAJDYpnh9jgycBmsvwD1qg7wUP6Ii365VbJLODO0I5th
	 sJ3gCDkGHLJyo14Qb84AeP4NuD8guSYI2BlQGVV0gPKIUwDRWfqqyZfys3du5i860ISax
	 y23hPA4uIHfPkDFqtfAn2E/IdAxnelCuRuHDT99/b8GO/nfIvsgomZOe9qm4PrVecyq/r
	 HMxRkUtlax8+eU3h8bIjMIho1omRZ8f6kP50naEU4dZCdyossAcdo22pPVO6bfyLsoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSHqiPBe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD11B606A333;
	Tue, 22 Dec 2026 21:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OSHqiPBe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6D721F000D9;
	Tue, 22 Dec 2026 21:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973809;
	bh=YZKTmSO7bH6VOaCqxHhYLLqHiOnopguUNndMlez0T8I=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OSHqiPBeJER0Ev4EkLsktgj5WXxiqVPooYqAleoNGUBfKXsqSYQ1/OFp/RoYOPxBR
	 E7D/lLSe02FzAlBx02IpQizqE1H2+lLkWXxJ0jymsoZkqCQ2A5lFcwtS3GUaOhi1Tx
	 4D+FJJ7X3ETVk9/bqGWMy6jpHgGBPzYPtYLcNRCS2nXlrF9yWwl1bQUt90PqCsw0mX
	 dMW8akyhbBtm8AWaIr9+CuWXtxokZbSflKCWm87ebYnmb019dh1gSYi2x6Z6ADti3M
	 FxarhXL7S+DrCYOaw0/VEjBZhBXSFKFqcOPWWR5RFHEQZ5IHDde5sdvJeLS3QYeghE
	 l6nMW/EtgRYPA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACCCD3808236;
	Tue, 22 Dec 2026 21:10:09 +0000 (UTC)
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
Subject: Re: [PATCH net v6 0/2] net/sched: cbs: fix 32-bit rate conversions
 and
 slope tearing
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179797380824.1280426.14917647662956143045.git-patchwork-notify@kernel.org>
Date: Tue, 22 Dec 2026 21:10:08 +0000
References: <20261209121301.66308-1-163wangjack@gmail.com>
In-Reply-To: <20261209121301.66308-1-163wangjack@gmail.com>
To: Jack Wang <163wangjack@gmail.com>
Cc: netdev@vger.kernel.org, andriy.shevchenko@linux.intel.com,
 davem@davemloft.net, david.laight.linux@gmail.com, edumazet@google.com,
 esalomatkina@ispras.ru, horms@kernel.org, jesus.sanchez-palencia@intel.com,
 jhs@mojatatu.com, jiri@resnulli.us, kuba@kernel.org,
 linux-kernel@vger.kernel.org, pabeni@redhat.com, victor@mojatatu.com,
 vinicius.gomes@intel.com

Hello:

This series was applied to netdev/net.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Wed,  9 Dec 2026 20:12:59 +0800 you wrote:
> This series fixes two 32-bit issues in sch_cbs, found by manual code
> inspection:
> 
> 1. Perform BYTES_PER_KBIT rate/slope conversions in signed 64-bit
>    arithmetic to restore software CBS shaping on ILP32 kernels.
> 2. Convert q->idleslope and q->sendslope to atomic64_t to prevent
>    64-bit tearing between cbs_change() and cbs_dequeue_soft() on
>    32-bit SMP kernels.
> 
> [...]

Here is the summary with links:
  - [net,v6,1/2] net/sched: cbs: use signed 64-bit math for BYTES_PER_KBIT conversions
    https://git.kernel.org/netdev/net/c/e74804bcd934
  - [net,v6,2/2] net/sched: cbs: use atomic64_t for idleslope and sendslope
    (no matching commit)

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


