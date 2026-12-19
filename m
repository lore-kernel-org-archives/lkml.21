Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797713408;
	b=GJjq4fb8c8FnY1Xq9i6B58KYb4bfFKWhM7HsKrQun7PuWqgJ0W4dj6E6zPGtPjW+au3a
	 /GooxqdyFbGjzVMIoVwjJpbdY3bCrrEc2xEwSB74WD3FfmmLg3nqVoPaRktPMVa4PqTRW
	 DpjIflsJQh9qKm6cdf7zq8tpj0PZgWSGClaHKgBptq1LZGTIycp/v88535PVjFahtIkbZ
	 lq2FBQOJRr6rd7Gjm/j1hOc1AnPkVPoxAk8OgVpcjrlvye9nrP9QW1KYdRFGXT+TPvIWW
	 zfvLzGtsHvl9LBpTRYnsKeYih3WpSmPRG0tTsMMesKNq7E3hSnom9cHzJsxuaTb19GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797713408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=TLkJUv/2jnxQS+7H7U/5eLRD1OxjXD0dzyElbAvdrOw=;
	b=sJCGCEdsc50VyvB6vp1QKRQ8E4r5EFzqe6GPi6BJ1DA286GcaycUUIFwmAxAjX++VLdZ
	 sRK/uME2Z8yvU1J80e1gIdg/DdFKbFT1ZfLb+U8D7mVTuN05lMkyDyhKP/tsy+xoQoJ1V
	 EoRl8QH/eiheRU6/x1iPR+ejD6MSU42v1ANweRlAM2APe8600UzN4RrVr4FYxQsfDZZLH
	 YasAsjVo59SoXBwVdvMNW4i3jxs0FOMDB+Pav3MG9v5AvorFZew54cZOS/O8psDrIyUPD
	 LoSaKeDRppPcovvR+1ilsYDuSdCFwqErrfDyHy5uF/O2tr5zPcCd1uHiyrFh/p9zZdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR9O6HfY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACE8606A332;
	Sat, 19 Dec 2026 20:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SR9O6HfY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4CDF1F000DB;
	Sat, 19 Dec 2026 20:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797713408;
	bh=TLkJUv/2jnxQS+7H7U/5eLRD1OxjXD0dzyElbAvdrOw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SR9O6HfY2lpSMH6bytX7klnyCFqmChdleNEZLwphuNNVcNRsAczDKd/bmZKmKIKoh
	 BkXMQbH4JwPtbMNAStW4FsCrJpP6v/rKXV5pluOynh0UOOd3tff5k/XD/qxwM205Tq
	 dpcvpyx4HIPF37oSgyU5tcWH2EU8kmYUfIvM3gJ9QH2HYCuuob0HK95GAAHCeVfD+O
	 knBgyT1JT7BrG7bRAzLAXWF7eFfmExDK+LoloVRAAYK40JIsLkjBbflsGIBiSH4207
	 3FCy4BKiDqLkPz+zi/iWLKTz9zjr7Rf8zv5Gg3+5LL0uLOmu+v77N7SSi3n5nB4lWd
	 GmKgAn4+Q28ew==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACC1739D1D33;
	Sat, 19 Dec 2026 20:50:08 +0000 (UTC)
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
Subject: Re: [PATCH net-next] net: stop exposing device base address to
 userspace
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179771340724.2471134.7851661886220761504.git-patchwork-notify@kernel.org>
Date: Sat, 19 Dec 2026 20:50:07 +0000
References: <20261213224242.1492582-1-zcliangcn@gmail.com>
In-Reply-To: <20261213224242.1492582-1-zcliangcn@gmail.com>
To: Zhengchuan Liang <zcliangcn@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Jakub Kicinski <kuba@kernel.org>:

On Sun, 13 Dec 2026 14:42:42 -0800 you wrote:
> net_device::base_addr is a legacy field for device I/O addresses. Some
> drivers still use it internally, but many MMIO drivers store a kernel
> virtual address in it.
> 
> Unprivileged RTM_GETLINK requests expose the complete value through
> IFLA_MAP, while SIOCGIFMAP exposes its low 16 bits. The generic code
> cannot distinguish an I/O address from a kernel pointer.
> 
> [...]

Here is the summary with links:
  - [net-next] net: stop exposing device base address to userspace
    https://git.kernel.org/netdev/net-next/c/ee5f7cbc4196

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


