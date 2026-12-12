Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797104408;
	b=yxRqIrB1PSdZ9ge8JtvcZahn7jPHRG5EdcO5/d2sXg6IF+QuGhqR9ofHvBox8wWASOOQ
	 FhKwa5JbOGiwG0n/QoFcqNJjDKAd1AuEjcera3JmKRQ142Q31xYZBPkCx16DYj13ttMDN
	 fcCutyuNpb2o58cLSm/5KSJWdXUOnjdmHpMFApXSn51CqPaJUqcHNl99sZ2PLAnWkz0PH
	 dthY9jKaYDNeE5BLvfjwwyQuUIzZIK/ELRydEqI9wdFxR3+whDvEXyC/8tQTzIUtPHIJM
	 350XCxmHTfLoQtvoPQZwaKsjKTLOgke5OD3jlFQD2J39It1X+eCqC43lqij7mJ43wtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104408;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6WQr6Md4iaZ2ZEBa/l60B1WCwPueqRt84nUsOTQQFW8=;
	b=THfeAvwpgNaMJ9wEmhSzKTlKP1nw5wyoFvIa2iqoztgeeSpSVbye6KULDMIbUs2bAEWM
	 hk/Y/jK+jrtFiEGVNcBNnX1ZnK4QAdKF2JxD2SMq5etz4ZpO25IgxnRBHDzxnO2ZMJHcH
	 SLuAZIGb+RUo+P8OXc6spK+dSYQg6uNzVr3eyrlYlAnkMEKnetMRyG4efkrYPjRErp5mz
	 ao67xGGmfTrhn5zhlLQbLQRrfwOvWENssaa7lkvP+l7ybiYzPEcN+aWRdQRsvwd6mK/55
	 FCJqDPgHajLcpWSAqFp86DLsZnXEqQxfpKzxu5u+m0TXdFP77Ia4ermpHRdYzYPDIEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fmrf4Vmg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523ED606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 19:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fmrf4Vmg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF89B1F00936;
	Sat, 12 Dec 2026 19:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797104407;
	bh=6WQr6Md4iaZ2ZEBa/l60B1WCwPueqRt84nUsOTQQFW8=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Fmrf4VmgUCSKzU8Tw5xjHrnJArpynoiP6aT8u9jjFK5mmFUQRgIM3mhU8XMMCNrvp
	 iPcNTvC3UJBpxJ9+z5kuPjk4f7obO8GvcmQkvVga+Qzt+MpthCrk1wJvkxn2lhDLPs
	 ke9x4iYrYncS/s1mM0JpOJjwnALkEJOXXW1NI7/UEgMYx6Y42qLuoMYyj8fNH/VE3D
	 Fnui5ebVAZ0w2itBq4Siv+ZS0Nx5bqjCKrsPzIylnwyPR265HGiExzh7a5Lu+5JHSC
	 paBgeJ2bKxkAiNts4YUUieatEUMPs7yeKvGMOkDHgjdpM141VbtqwcrSohRjGnnIiS
	 +ysxF39GHasLQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3C313808236;
	Sat, 12 Dec 2026 19:40:07 +0000 (UTC)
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
Subject: Re: [PATCH] riscv: Always inline on_thread_stack()
From: patchwork-bot+linux-riscv@kernel.org
Message-Id: 
 <179710440665.1458355.5741554797182192162.git-patchwork-notify@kernel.org>
Date: Sat, 12 Dec 2026 19:40:06 +0000
References: <20261012204211.3351-1-kmehltretter@gmail.com>
In-Reply-To: <20261012204211.3351-1-kmehltretter@gmail.com>
To: Karl Mehltretter <kmehltretter@gmail.com>
Cc: linux-riscv@lists.infradead.org, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, guoren@kernel.org,
 andreyknvl@gmail.com, glider@google.com, dvyukov@google.com,
 kasan-dev@googlegroups.com, linux-kernel@vger.kernel.org

Hello:

This patch was applied to riscv/linux.git (for-next)
by Paul Walmsley <pjw@kernel.org>:

On Mon, 12 Oct 2026 22:42:11 +0200 you wrote:
> With CONFIG_IRQ_STACKS=y, GCC may outline on_thread_stack().
> CONFIG_KCOV_INSTRUMENT_ALL instruments it, and do_irq() calls it before
> irq_enter_rcu() increments the hardirq count.
> 
> Normal KCOV records this interrupt coverage in the task's buffer, making
> results timing-dependent.
> 
> [...]

Here is the summary with links:
  - riscv: Always inline on_thread_stack()
    https://git.kernel.org/riscv/c/19ffc5c0e4ea

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


