Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055011;
	b=Azz/bttOoclABfvLH5qWUj4vEwbPVC/BnBCnCWdHvZLN2b+eXS6VFttsMJGwj4pbSM3Q
	 wf1sjfKKhV9+E4zlhiSSI6Rb68Jt6BKRE0PQx5+/+AKoUoQXZa5up5Peg5EEAPOAB7ori
	 gooFHtMOFC1TNSGI4lF+r82xR8ljjcgZ0Yt2Egpl6p2HadeXyx7ERT6XrIjYRtJOqPAsg
	 P9BAjoZzmsUTeKK2Di97sHwSusb/cQxQJnQrr84Op05tBbVAV8X9uP8e+6bkpyOcEzG3Q
	 R0/e3RRjLtiVpVKmsYGCCJ5KHlUOArNr60r/b1nvj0f4ZOVTckTx3qrpl5b5/YVHhtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055011;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ThWwKTPIRQAuNe4cLgMT4Aa17RZvgsMjyTgIoET6FOE=;
	b=cIZSuYWWaEOAVAERJ2W+jnTU7N0daumy0lI47MoBdZ8dl2VNM0FAJa7UdoSmIG0QUgdf
	 AgNfxMavjnF+UjtSLWVgyO16VHauoJeEsHfY78maOyEFULMCC7FAg4wwukflPILSPZ1B1
	 aR0RYuUfTd9I81zYhA6CvivKaNT4+YdfFA8+d5MOFgfZPfs5yl04H2dX0OahQy35gFhaJ
	 aDkyMoft2bUI17DBWTuUZy4iDiZgApXJIMgBH3zDh1kqDY3Nui2GPVUwtKdtjGviA2sEt
	 7AuU0B1sNtLspcAXaXv/4qV9ATOqaJdXd0dRK9qCA6bebM3JeuzUfDXbhT9hx9s6JaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ig/cdu6d";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6584F606A682;
	Mon, 30 Nov 2026 16:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ig/cdu6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 028651F00897;
	Mon, 30 Nov 2026 16:10:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055011;
	bh=ThWwKTPIRQAuNe4cLgMT4Aa17RZvgsMjyTgIoET6FOE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ig/cdu6divJUjqZ33bYLr1n6NQZtIw+a78xTWmmSqzUeM0xfFpdo5Z3HPFwyEauJO
	 ReiMEZj7xVqC8qC/VtADstZeBMm/txFL4FeC79eqQUwpHo32PMotJ7365pTt7s8ikZ
	 YZxZTK+FfXIdJw3hDAiLiAEMghTNejhcMbVkDXgtqduf2vg/wXUXIi7K3QQa3i6Kiy
	 yHroO2/INzPMcYUZjyPo4SkDBEM9hfDHYLpSIXeQkytytyGHqo4u//JqJYXqNkNKN7
	 Ui5xEJDwXioU42AobXN67Pku8DJVzl9tSTXOViEBI2+WxInkwT+h/yGCH+gKJlvjmS
	 4kIGgw8SdDFjw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB9C039E4DAB;
	Mon, 30 Nov 2026 16:10:10 +0000 (UTC)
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
Subject: Re: [PATCH net v2] net/ncsi: bound channel walks by a valid Channel
 Count
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179605500949.3403811.8980745306631141001.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 16:10:09 +0000
References: <20261123122732.2971-1-me@7xz.dev>
In-Reply-To: <20261123122732.2971-1-me@7xz.dev>
To: Sihyeon Park <me@7xz.dev>
Cc: sam@mendozajonas.com, fercerpav@gmail.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com,
 delphine_cc_chiu@wiwynn.com

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 23 Nov 2026 21:27:32 +0900 you wrote:
> ncsi_probe_channel() and ncsi_suspend_channel() (state
> ncsi_dev_state_suspend_gls) walk the channels of a package by
> incrementing ndp->channel_probe_id until it equals ndp->channel_count.
> channel_count is a single device-wide value, copied unchecked from the
> Channel Count field of the most recent Get Capabilities response in
> ncsi_rsp_handler_gc(). A controller reporting a value outside the valid
> range breaks these walks:
> 
> [...]

Here is the summary with links:
  - [net,v2] net/ncsi: bound channel walks by a valid Channel Count
    https://git.kernel.org/netdev/net/c/c37dc36c4bfb

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


