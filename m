Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796272815;
	b=v+8pl9tokjMvbm9QilAuSkMtfTajxbEr6sHyCq3GG8pgIvIH3vt4cnKuPe27qf9W8l6b
	 9f7oPRIXFb+0PK5VZSd8zNkO6JV1J7KtQy7wqVcVJ8GcipGFioeD4/oHhADONkggVhRHq
	 94g6FtP6TFF+Oj8hCpRIU8UXr6qD4nWGmOVp5UWWfpfiW1dabKzKlkYPy/UDxmrUDgqsB
	 rWpsevNgcBe/w+rZWUNow76npO9ED8lguZGzz8H4MfaPc1DTCLZqTKXTG/+jNk1dIhqdp
	 G/hv2ywk/p6XH2wLMhrYfy499zWbQgxsAospVUfxu2I3AnKHSd37AG+BLd3oMRj8Qyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796272815;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0C5vS18tfbqW2U1F+CCkWz8UcVEXTFCCD3zfPSw6Kf0=;
	b=kV6kmifcPN0f7rW9FF+11QZKgy5ncVzzfdVi8mfo3UY34TuMEeQg5v6LgzpfmIaCeEQT
	 OZIpPEoX8g98ogTZaPb73MYBwNu4aDO3HTzuu2QgH+HsKBl8j0FjqhVsFzBYUByd7RcpI
	 SEmF4n8GDAMcYqP5UYlSV50N0VWtrq+INmVcJuNJ1MsCtblVabI8DHuqmBIOWCm5FXzFy
	 AlrBfCX9SazKyPWzNFQ3/DEdYlojB4NuJyH4gx4N/iqJ223EExcOQEDCeXQU11xWtAvit
	 500IgJ8F+Z1/9BNe4P27dUeh+f5BRS5nYBtdrU/DwzuHT0x566V47vtJRD8FGUdka9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP5WfAyf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66F46606A695;
	Thu,  3 Dec 2026 04:40:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HP5WfAyf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E7811F000C1;
	Thu,  3 Dec 2026 04:40:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796272815;
	bh=0C5vS18tfbqW2U1F+CCkWz8UcVEXTFCCD3zfPSw6Kf0=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=HP5WfAyfpXBVMQNwgb+ZG63cDNpAKmv97QjAlyi75VD/FySr0GwK4a8gei75McxUv
	 jiO94NnwltXydm7pwmjoH8r7PdyCQGixQWQgF8suo1mHqZYuGqe6CjswXX+TJnI+i/
	 kF8RMgRtXJ8NX/K57tApJGna1NwG15QdvE1hGxh5bopFQEH6YQJZ0j/nMee90aZkVO
	 eqKI+JfJpvGbYHa8lE22q4wAi8U78+hDiTayY4R7BHmJt3AJwe0gpYB5kaG/YEOq4X
	 HYw38DLAfNxTYwIimxyriEMBBnxc516GTi2q7vy5YGWwtWrwCFRqz99xhvkiVcfthu
	 Ie4oGbGRf8+Tg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3472B3808236;
	Thu,  3 Dec 2026 04:40:15 +0000 (UTC)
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
Subject: Re: [PATCH net-next v07 0/1] net: hinic3: Bugfix for later patch-set.
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627281374.2359732.12689746623018397384.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:40:13 +0000
References: <cover.1795514513.git.gongfan1@huawei.com>
In-Reply-To: <cover.1795514513.git.gongfan1@huawei.com>
To: Fan Gong <gongfan1@huawei.com>
Cc: wudi234@huawei.com, tengpeisen@huawei.com, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@google.com, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, andrew+netdev@lunn.ch, ioana.ciornei@nxp.com,
 maxime.chevallier@bootlin.com, mohsin.bashr@gmail.com,
 dimitri.daskalakis1@gmail.com, hramamurthy@google.com,
 larysa.zaremba@intel.com, vadim.fedorenko@linux.dev,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
 zhoushuai28@huawei.com, wulike1@huawei.com

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Tue, 24 Nov 2026 17:49:24 +0800 you wrote:
> These issues were discovered by LLM Gemini-4-Argon and Claude-Opus-5-5.
> At the same time, LLM recommended submitting an independent patch.
> These issues were not actually triggered. Based on theoretical analysis
> and consideration of actual risks, this patch is used to fix the issues.
> 
> Testing:
> * Tested on hinic3 hardware.
> 
> [...]

Here is the summary with links:
  - [net-next,v07,1/1] hinic3: Fix the RX stalls in hinic3_rx_poll()
    https://git.kernel.org/netdev/net-next/c/906ccf355bef

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


