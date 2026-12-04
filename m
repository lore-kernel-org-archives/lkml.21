Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389994;
	b=eVpUBQkOC93lucvZNpIBsgLE0WOrlETao4lCPt6GaDIhQQWcwPHe0t0oh0Zv4pYRFLp5
	 yWDv+uRNViPaAcYKG4paTYvyTATLUtQztUA09UjAKv7yZ7/k7HCAkw3MSAKu1gHrUIBcG
	 BC62A/QDhcw5RiMkwGdzAdDkz5rZBUposp9vsYOK9PYcvFG0VVMLmg8rG1N3YlhuHx9LQ
	 RgDAtEktKDwuuS/x6W5JdjXV4Ng1B83ozBYtY3IVkEWu6wlWc60Ql6T33yZ02GSC05y7t
	 3DTU8gIevZQ7OMwYVR2F9x2I1goPWAZk4ZNhEJna7xYaiRPsNmbeWbpp+djKl6Otc+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=JSLo19GP6TmXeI3rpq4mvJUP6czSpREW8yi4nypbdJ5aj3lDi9eNKiOzQOfzmlb6ebym
	 cvgtv0kBV49CUwa8Sj/a6Vdjg3SYEWYvdsaiRNZfOonzM8/D0ckK7iYkGdB/OpwnOPt1E
	 2CAAdsQuO0nx7HHstnGfwDjazvP7iq1cIa6QvVNBxI6IkUq2iQVfBEecO2wpOKkRs746t
	 Oemjl7hz8fWNROGaXiUlazb82Mho7xZ6cGiafZoGc+7CoUhZAMlnGQ6Q/JSzA0aPqK81K
	 Qq0kPpBbYWi7MOr3kTqFNK/7DT0PZTrY+gTgBxFWtDDqddAUieQinJPCTeZV6I8YcdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgTpy8Xy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499DC606A332;
	Fri,  4 Dec 2026 13:13:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JgTpy8Xy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32F2F1F000C2;
	Fri,  4 Dec 2026 13:13:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796389993;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JgTpy8XyHNhRvClEHAwOD1zTZ7YZSylow0vB1dAMf4xy9UdLMvdsYW+dxDMIEK5nV
	 qBn3zuRCrqZJM8sZ3Ly+K3LALOb7VAEI8tTGepytSzLFrR7XBwgGM6PehNAIOl9Ra/
	 3D+tFN+Jcp499ntqGwtxcFIy8jsMdGL3TfiRuhMn9hjDLUaAXaD3DvEyBIKGfroWCi
	 1qUH/Yu0ddAhbfGbi62g7hKoilgJ581PX7cvEv4P1Ljhsf9HElJOMsV7uKEUMPn+Gj
	 Av8cZ77TcFcdEQS790SRd3N7fcfIXAcpY2YeC5e9c6DSo46f/m4cjNhIhxLTP9L34k
	 eVGB34jcEhGOw==
From: netdev-bot+sinfo@kernel.org
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: alex.austin@amd.com, andy.moreton@amd.com, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 alexanderduyck@fb.com, weiwan@google.com, hannes@stressinduktion.org,
 netdev@vger.kernel.org, linux-net-drivers@amd.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] sfc: falcon: Fix potential stale NAPI thread
 references on channel copy
Date: Fri, 04 Dec 2026 13:13:12 +0000
Message-ID: <179638999274.3305.9536286480057584493@kernel.org>
In-Reply-To: <20261204130610.2419077-1-liguangshuo@mail.sdu.edu.cn>
References: <20261204130610.2419077-1-liguangshuo@mail.sdu.edu.cn>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
