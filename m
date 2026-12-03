Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273408;
	b=ZrUZgbBUZ/KJ6QDqmD8WmbezP/v2W2Kp24WgcLIIwOy7Pb2j1TKcfKbj8i4vIGVMy3e5
	 FF3my2oGYqkyV9T5+6z9FHTTAa96dUtAfbHJ7scXiMVfyvqsTQY/WGd94EfrxGJVt0LJW
	 bo66hhZVVXUD0UUs/jdrvzPgaJhZ97fuv9pweYos2GV7QAG4K+ze25EzsndLXZXrh4bv1
	 HemtfuYIrvmnK1ofcBsz/7rphumUaiPLjn8aL3P6W2ytXbJTl6XFRQ20Gmk6qpF/J80x5
	 czlzzpxb8z76RXQVrmKVaqu0KuvPiB6aWqtFDPzAWRnLvEePmneyG3sgSZZrCnpdfXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Tk+tpPz5ZnZ48o/KDoTgSMhUZv6XnTOlMStrbbONOig=;
	b=J6vWoYAp4m6V4Z9PQFPppzQymgZPDwdsln4IiEtGE6DVamY6L8rysi2yBGioRuUbnD19
	 wEQQXn0pOxh/r6HoeABUOjavju3ojJm1dw0Smnoe3azUv5CTETjh9bIWwCHrwRRi62/C7
	 o8jCjr8P8QsEy7y3Yu5MbsxJIBMY3JYS3cDr3MzAzbtRYGiwDYG/6w1MlsnpjT3M/o9R4
	 FMI8fcUHRhRowLReUU45/KwWN+w4kTi6/85llTNLG4GdbV9Eupv4/COFwf7DbmI51LeZ/
	 dU4hhixIiNcPcmxkGpfEnA9khQsB34Su+lhjUFS9VY3WoH2kGdmpfZ5nkU2FWe5AN8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQtF+LE1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97834606A33C;
	Thu,  3 Dec 2026 04:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQtF+LE1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 009F41F000C1;
	Thu,  3 Dec 2026 04:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796273408;
	bh=Tk+tpPz5ZnZ48o/KDoTgSMhUZv6XnTOlMStrbbONOig=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=AQtF+LE1dYvnDIcrW9WwjN2pdOGxuToFb/yK4UpKPcGdjch+fonw740apBRuibeXU
	 vwiEfnag5D1xDj2tsvwa0jZjC1oEYYi9XUvW4t0ref+dEVyyO091uk6Fzs6qIMOosY
	 6Dw0A93oBiwY76XF1nchcRUPBAYdBIHMdM6puwC+i39A9J1qY4TkT5HmD7NhawrRHt
	 GVDHfEPYunBLA5NPnEqOwIA9dxZQYyMdmeC4Gu9dNWZTpr/kNT3i+NgXB3NyGkFSmf
	 LcwGWQC4ZG02L4P7aYFplLfaBAn9DvYfdbcq6WAYJtCvyRDdOT7iasi6uuzY4GDi8a
	 sEJF6IUvIzdtg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB8803808236;
	Thu,  3 Dec 2026 04:50:07 +0000 (UTC)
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
Subject: Re: [PATCH net] tcp: fix spurious RST when SYN_RECV race is lost
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179627340649.2363143.7259286818173446259.git-patchwork-notify@kernel.org>
Date: Thu, 03 Dec 2026 04:50:06 +0000
References: <20261125124653.289409-1-jiayuan.chen@linux.dev>
In-Reply-To: <20261125124653.289409-1-jiayuan.chen@linux.dev>
To: Jiayuan Chen <jiayuan.chen@linux.dev>
Cc: xxx@vger.kernel.org, edumazet@kernel.org, ncardwell@google.com,
 kuniyu@google.com, davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, linux-kernel@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed, 25 Nov 2026 20:46:52 +0800 you wrote:
> When the last ACK of 3WHS and the first data packet are processed on
> different cpus, both can find the same req. The winner creates the
> child and adds it to the accept queue. If this makes the accept queue
> full, syn_recv_sock() fails for the loser and tcp_check_req() sends a
> RST when tcp_abort_on_overflow is set. Only after that it finds the
> req was stolen, and the packet is fed to the child.
> 
> [...]

Here is the summary with links:
  - [net] tcp: fix spurious RST when SYN_RECV race is lost
    https://git.kernel.org/netdev/net/c/7e11cfaed2bd

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


