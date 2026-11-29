Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795921284;
	b=sHOMTkAhWrOMdBUgCozzhu3eB7oPicrxHHma7MWJ2Ms/BXxPiwqGcUgMSREALJ6kTv7u
	 uG/cb7QUnh8FVIyJt+BJN8GVcUG0Pkjo5/UriCRpdTVEonEUuadf6adG8Y0EWAQhE9iy0
	 IgLUweA7eF/PCp/6pyRyYGy9nXl633Hj987EDiPZXR6hdlGnE35MQKXwjmRUeIttnjuE6
	 wlvwJtOAgeG58d5qDPrptuQprdRFNtX6xi9HH0w9v7wGd954Ma/JAJgPf8nSrKTaXP+Ed
	 rvIvP5etDVmSgoWU3CyFI9crL3yu51xaxgQjfovQ+QhjUYcGdUrj4bNSD0/9yf512Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795921284;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=S5D4Y1rOnCPymT9I1XGF+aL09Vh8xSFmtPcV9+Z3BHg=;
	b=XtxxMs4RjRw7yI+G2V64Juyd3DNVdJ/xP+6F5VJ01GYLYCIDStAFNgmv7mM91VCD0se2
	 lqk7GHCOMy4+/QndciHdQ4MtuPJJD8dXrgRVgjrvPGtjM/Dj7fY0NI1mLLTlqp2eV0F2L
	 EsgE5hNtCK1XdNose050MsQYTHkMJSy71dVZIUFxryh17lXWvIr8H/QNMB1RL0E/pw+P+
	 zrAcDSwpC2+oRZl6SlzXaZ8I4Vn7V1XqD/R4QgTT7VNMa1Xr5EYNXs0MMoKqC5+iS1aI+
	 cUQCHtsQn6YN9ri8Cj6gOCuFI/+h2HX6D51KdNN+J034uwY3FCcFA0990B8RP88rcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHBs3J3K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BAF606A31C;
	Sun, 29 Nov 2026 03:01:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHBs3J3K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2AF01F00896;
	Sun, 29 Nov 2026 03:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795921284;
	bh=S5D4Y1rOnCPymT9I1XGF+aL09Vh8xSFmtPcV9+Z3BHg=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=QHBs3J3KC7FAdEFia3MdBUv7OxarWSuwT4++qpedGdyqH9BVMKbbT9KJ/xMmmiGiu
	 jZEb/Ht+kNtvE6UYk5EWmztlDFf0nknfMn0p5JDMqtDU64PN8r015O1Du0TAbicYyt
	 MY2VpAs1ScbNMVlKCWqlzIm4iAS1yGG1gwv2yEWs55tAw4V5otpzFw1l7LXJYvi4+R
	 kLCnXDfSvU8JXQrwHMVNO2g0V/rE7VusVk4aXknUrKKiId1Dk65hWfkTqLy7cMdSLo
	 javbA/UCsvJHM0VPD0f8srb2IXoEM9OOd6MzOuwrbujIbWCJdLbL713iW5T9/WsyCO
	 3GNMVCA8X1CDw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB90F392B1D8;
	Sun, 29 Nov 2026 03:01:23 +0000 (UTC)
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
Subject: Re: [GIT PULL] Networking for v7.4-rc5
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179592128249.2140792.1569437675406054928.git-patchwork-notify@kernel.org>
Date: Sun, 29 Nov 2026 03:01:22 +0000
References: <20261126162057.141802-1-pabeni@redhat.com>
In-Reply-To: <20261126162057.141802-1-pabeni@redhat.com>
To: Paolo Abeni <pabeni@redhat.com>
Cc: torvalds@linux-foundation.org, kuba@kernel.org, davem@davemloft.net,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This pull request was applied to bpf/bpf.git (master)
by Linus Torvalds <torvalds@linux-foundation.org>:

On Thu, 26 Nov 2026 17:20:57 +0100 you wrote:
> Hi Linus!
> 
> The following changes since commit 1e575bda30acc0bf01f799cee798d4a1c100d538:
> 
>   Merge tag 'net-7.4-rc4' of git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net (2026-11-19 08:11:44 -0800)
> 
> are available in the Git repository at:
> 
> [...]

Here is the summary with links:
  - [GIT,PULL] Networking for v7.4-rc5
    https://git.kernel.org/bpf/bpf/c/9437ee8b6cf6

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


