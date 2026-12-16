Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393624;
	b=USLjPaD/AmoSHERc3+eCmerNT3iL2Tb3XiAcunJosW1K+c1Snfdd4wqpVReiW6fN8fTJ
	 nBM8w1IZh1egpuPqoZ+rlshz+WBUmRUOfM/2uzfK5R8sL3aA34IAaXYiMmhKzUfqGLKD9
	 7T/RfkwJc4w4hNAYsU/nwPkm1TTIX0vvaGAC3pArS1yu+Ev7rac89Rs1mhBvAUe8zdxKk
	 M1/sH42iDJteXrzY7EG+uds7CypsIh/jpeuRjyp1aWbX6gct3aGmgRuDio7hqlyPGP2Ja
	 drUs6GwgM+cep4DXLI1teV5mFo/Rm+SYphLeUZ1iC8eMu0nw1OC4WAYAAgy8mH5Etfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393624;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=EPE3hF7UMSQWT0+yvVlK8g53JXgInoAv17fcXc9eIdw=;
	b=f7xPoOd+WNo2C5eZG7xQqubrgCUnVHj6rnyyjX2v5pfKO7HfnWObsA5d3B4IL5bfJ3CA
	 JJymKAgP+ZK7BP5UBPtjc7dUQ7Fvcf7Gi6bTK1D5dT3TJwfzlSCC0d4EpO18PIpRZyg1T
	 Ldm/0XuLaqXxfQhSbtS8h+k7o2vcfhgAQ3cqa4hrFTfSNR3hR0HKcJuruT30EWne97P6S
	 OVLvNv8wzGmHrm1i5PKaLIa3L6JRUM6c7jaiWkV0dPExBeQi1gsOmFEivhIdNPoVRty8K
	 Q17L/GMEDg/DD0yetIklQtPR/iEQ4OdHu/CyI/LzUdAw3yagl373nfPeqPuKR+P4Dpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SclVVyib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C45F606A33D;
	Wed, 16 Dec 2026 04:00:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SclVVyib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB7BE1F01562;
	Wed, 16 Dec 2026 04:00:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393624;
	bh=EPE3hF7UMSQWT0+yvVlK8g53JXgInoAv17fcXc9eIdw=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=SclVVyibwPLVUw7s7lIq9eePxsPB8fCZh2Gs/FzzSztwl2pTIbckLpHpoi4PW48ZX
	 wJsPRwAu/3sLBTf2xr8V4ORk+uScnYE94bDLudKLz5O7EFhCJYKwieVIT5h4K8dEP0
	 gf2cDdmQCKTfVYeYJX44l3DyWFHP7OUn+LQ104GN2DpEgbq6stfjlXQ9XSzcOfdv+J
	 Ogu4nOuuToXcB6DwgA3syDuK32z/KChS1XQtSwlqpCPMdNk24TVDpUXN0azHIpRqbp
	 RaHP/IiFXGBlI+6QQBL9pUq17Aw+8jRspm/jkaRwZ7FKWgMmOMuKi+Ea5JjnNzNQK8
	 nG87iUqTAt4zg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3ACC392ED48;
	Wed, 16 Dec 2026 04:00:23 +0000 (UTC)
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
Subject: Re: [PATCH net] ptp: ocp: fix an uninitialized timer in
 ptp_ocp_detach()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739362239.846116.8061018733746817541.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 04:00:22 +0000
References: <20261213173056.3774835-1-andrey.misyrov@gmail.com>
In-Reply-To: <20261213173056.3774835-1-andrey.misyrov@gmail.com>
To: Andrey Misiurov <andrey.misyrov@gmail.com>
Cc: vadim.fedorenko@linux.dev, richardcochran@gmail.com, duoming@zju.edu.cn,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Sun, 13 Dec 2026 18:30:56 +0100 you wrote:
> Since commit 8bf935cf7898 ("ptp: ocp: fix use-after-free bugs causing
> by ptp_ocp_watchdog") ptp_ocp_detach() deletes the watchdog timer
> unconditionally. But the timer is set up only in ptp_ocp_init_clock(),
> and only if the board has a pps_to_clk resource.
> 
> So detach deletes a timer that was never set up if the board has no
> pps_to_clk (the ART card), or if probe fails before
> ptp_ocp_init_clock(). The timer is zeroed memory then.
> 
> [...]

Here is the summary with links:
  - [net] ptp: ocp: fix an uninitialized timer in ptp_ocp_detach()
    https://git.kernel.org/netdev/net-next/c/e88a6476165f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


