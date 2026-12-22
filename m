Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902124;
	b=KsJJpb6zs0MqtFie95HnYphZ/aqfxMXd1F5u+pDa47dkZuFhT20eHuI/GbvKWXGJgtJ4
	 vrSfsRMUqZVE8yRO78qFE5AXn4aa+xAzx99LhdYrdx6UkBXEizhYJgHeGu2XDEVoYd0xz
	 c4teIBhQpDCw0wiOuT4BmUhzx2B+KPb8kKeg4A5URvcCqE7D5nZGlTRPtQzX97xkKbDFJ
	 ctfV390L0/eqetigbUzHLY2Gs/2eGttSXj6KfK1WX26Kci6sbLwIVGFZSh/JIosGBRQpl
	 m77d9RV7pJ0DU9WWlcQ3T7MAyF6wCfEZrDxU68wOE62TwhmhhtI5F2z7LwtcyYDY/3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902124;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	b=PJrorT8bsa82LPNHhR15/jUbsHVavyi7OwjI5k56xttFSwdf7H+EZDSMSSyiH2DUEJN9
	 0VVI2WEGZAAKPmxJIAdLd6vjPmO5NSR7Ks6L6lX5UL1J8vGWnXw50bncmz8XCbB1usnmH
	 VhMcbpAh9H9fU/KNpZd19LKIAHLBgTsjUVzL5I018KozWtMkTSOGQCuwlgO8SY6NVbKIm
	 Nv3C4pJ2G7BOXIZklEVgA9ERUrO/9Mv5Gywap1DXQaMTueeUXNNQPpya9d58ib0i6BK9b
	 XWxoyFiexibnNZE/Es5psP4qg+Q3IqE/L+ep5gp0j7Hbj8Jp/berLxiAcriJCocUiCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fX961Nvw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C346606A336;
	Tue, 22 Dec 2026 01:15:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fX961Nvw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39BEA1F000D9;
	Tue, 22 Dec 2026 01:15:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797902123;
	bh=Uwqp7Bz8a5D3/B2xkBHbhP2Bh4hQYQFs0RxyAqY1Gn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fX961NvwegTQhn5rbD7YylGr7+o7l8TfOH/fdooZtwQEJ/PINGyBYlMTzKIZCRhGn
	 Y6kO2FMAMxUO8bkK+qbz24iWBZzwLXI5ztHUZH2EU08Ko/2U/0sfMgzVwn/ATChIUv
	 BK/H7CyZdPkZ+jFFbAqlpPgoBfJvuT4bQJgN+GS1ZTRdoYpE8p+92PCdFvIKfnG+8G
	 Tnq5qeC7zkk+/CeS8XjQ6a1sdHb+JmlOi7xK+AaAuwHyithjVReZSN6h4rzv8rbSVG
	 XopNqnyGLW8mNHyjPpE59XHmzTPVYyi1rUOikt52J9R8W4Kyl7RQ25kLUU5NARVRKW
	 ZfboTQJJ6WN7w==
From: netdev-bot+sinfo@kernel.org
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Rain River <rain.1986.08.12@gmail.com>, Zhu Yanjun <zyjzyj2000@gmail.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] forcedeth: call nv_disable_irq() outside np->lock in
 nv_set_loopback()
Date: Tue, 22 Dec 2026 01:15:22 +0000
Message-ID: <179790212276.3287.5246004440240476150@kernel.org>
In-Reply-To: <179790171360.243262.2506138150114285040@whu.edu.cn>
References: <179790171360.243262.2506138150114285040@whu.edu.cn>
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
