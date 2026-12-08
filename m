Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740207;
	b=RkpW1Gne8Yl+5q3UsnS+c85zQNk7RTg+baXABdvxSNYRE1G9p6TUo2M2qrxBuSl8D3yz
	 35bX1qKEOg26MEWK7Cz+C5/XF1pvL+XrcEJ1gC4EPpfxsPtYt/QhC8P5E9fGt28SzvvGj
	 6hsW0v8Gf44Vr/Eez5iBnxeSbnzILKNuIVpU8aBhO+GnDoQ8X7KnI6BJcO8ivCNrRYRtI
	 9OBDKaCKrlV9EqMPSmiO/Ri8G5eJZuUNEGNDIkqT6+xccHJpOHxrIkXQOfcjv4EmSK095
	 ioay22AlZyuZKGmq1Hypg4Ip0KEZc9jFY3w7ZPa+ZjFAjq1M/oyx8IkYe/xkmq9H9pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740207;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ghQBOffrBFHVlQ9bGBDKu/+J7L9fIr8E0NMR9v+uz1w=;
	b=bFSqezh2PbJ/74IDgzieBmZ8zdXEWay3rOGWY/wNxc7L0AunVzCVbRQ33codLmMFl2+7
	 D2+urZINfglR5rC4sXuR/kz4SJq7Ao766rIdMQIRFcTrNw+J5N+aeyZoXrSvDiNNdN1mb
	 PP/1cH+AnCkxRlf5wxofJgq8FUufsmGwG9imbQXEa62nk2CnhWVr+IlId0Tm8z/JIFAyV
	 Mdx5hjJ4euuhEcKNdn3clwN8w1sxufqWa206C2hHEqEO9vemXnn4SejWb6dEAg8pcGQnZ
	 JupIIKuWKTDA+voJTkeQFh6lEKy7w4SNJhjjStnBJloedGTHIy52FYZQ3bPFPZ0ty0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4udapGN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61AE7606A335;
	Tue,  8 Dec 2026 14:30:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j4udapGN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD73F1F00936;
	Tue,  8 Dec 2026 14:30:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740206;
	bh=ghQBOffrBFHVlQ9bGBDKu/+J7L9fIr8E0NMR9v+uz1w=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=j4udapGNzjjwpaXej+eDTgu+d89qYAUsTJkhxerFAGZppKLwvnVMVMbJzU5r9XYiM
	 oye4y2ev4fBoiOwZdu3u1VhKElIH1QZcqlgjrV+caobRIEbExqeF3p0W8RU1hxd01u
	 zlij5eU4cjZo9185cO/XXAvf4hsmO+BM/qIIvaGY7a7/R8ohjTulWdZD1qWaXDW8Jm
	 1PGCJelxUxUMW6NmfQazjVIf4Sb2xlEWpzRdpGdgrht5xofwa0+MLVmpicj1X2os9t
	 aLI9051qht/w5qytLrbRT02vDR1YvOcmz6IUlUZ0/1FUYkX2YUj8zTk/Ps7r1pM5MC
	 oyLmYtrI0d7Fg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3BD53808236;
	Tue,  8 Dec 2026 14:30:06 +0000 (UTC)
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
Subject: Re: [PATCH net-next v3 0/3] net: ethernet: ti: am65-cpts: add
 PTP_SYS_OFFSET_PRECISE support
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179674020565.747855.16280789310441125624.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 14:30:05 +0000
References: <cover.1796179313.git.jjc@jclark.com>
In-Reply-To: <cover.1796179313.git.jjc@jclark.com>
To: James Clark <jjc@jclark.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, richardcochran@gmail.com,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, s-vadapalli@ti.com,
 rogerq@kernel.org, bigeasy@linutronix.de, martin.kaistra@linutronix.de,
 vadim.fedorenko@linux.dev, r-sharma3@ti.com, robertcnelson@gmail.com,
 horms@kernel.org, nm@ti.com, vigneshr@ti.com, netdev@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Wed,  2 Dec 2026 09:42:55 +0700 you wrote:
> This series adds PTP_SYS_OFFSET_PRECISE to the CPTS driver for TI K3
> SoCs. This brings a similar hardware-supported level of precision to the
> transfer of time from the PHC to the system clock as already exists for
> the transfer of time into the PHC, whether over the network using
> hardware timestamping of packets, or from a GNSS receiver using hardware
> timestamping of its PPS signal.
> 
> [...]

Here is the summary with links:
  - [net-next,v3,1/3] dt-bindings: net: ti,k3-am654-cpts: add ti,gtc-push
    https://git.kernel.org/netdev/net-next/c/9b7b0530b03b
  - [net-next,v3,2/3] net: ethernet: ti: am65-cpts: wait after each event FIFO pop
    https://git.kernel.org/netdev/net-next/c/c2a95c9fdb1f
  - [net-next,v3,3/3] net: ethernet: ti: am65-cpts: implement PTP_SYS_OFFSET_PRECISE
    https://git.kernel.org/netdev/net-next/c/e4af0e7b20a5

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


