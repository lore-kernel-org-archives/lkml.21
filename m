Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957572;
	b=uajxFQmxoxvYC3TY5EqN4FZGTgPeboCjJlvqSOFh3k2IhHSqsTIKGfHpx4/soiyiSaIp
	 5oCion9LnhIbausK/v+ff00j/e3LLJL8oEmetJ26zLqfQkPdEVmRynsu9xcKzrQb2pcKI
	 ZirzUHXhI3kgcOJMLRl0PvfhJFoyBlx+fg49MUHVUxC7F8rCcCfbrsW6lBcxaO2uz/CZZ
	 Tki362Gm8pqFLdTQR1CM32pM+LXNnoG2Dh2RcXY9kTjLv6fIx22t/VyES5PieRWABLqIi
	 W9EG3CDRETxNWwWhm/epSsglPaICXlygiCzwhvvgIC0F4SsVP6JM3fYpAI27ZEnWRvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=GDNDHVyqlIDdMdsJvESEVnjhlVXtwB7tdkrIXEhmiXOGKgGrSB0ZnKthL6tAmZ26tww1
	 LcG1QjGkn1EEVLBki1tgpl38DSLazuj27QqPbM0yeyLOz7Qz8F7hZIm6Gm3q0mUsMoLxA
	 xn+M7zRPFjXqnmLfNWfdtRgygysu7mINFvRquTGRvARlcR4ZD4hOxyEaHWda0I3EAnabA
	 4+Dnf5HUEYVGPmOc7ZbqsH1p/wustLVahCgtppDdQodcX3VMF6U5VMxkvvj/1Tkx8IDlU
	 r+GHHD6He7N2U1MNkr9QzPz8IVvAqyLkmqq6Lq41pIghQbk3EVDDVMaUfwJsv1TasFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8eBWRWq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0FCE606A335;
	Fri, 11 Dec 2026 02:52:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8eBWRWq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C657E1F0092B;
	Fri, 11 Dec 2026 02:52:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796957572;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S8eBWRWq1ygGirmNs5dzCRHgcZzDj0wnQyBQPnEqOKHqtBvTFtiQhv+wUglTB/XY5
	 F1qv3WTmbI3cd7GvSX9I1s/EvOQhzLNTVVi1vn3XxiVRVgB7x1XA/P/5E4KCgqbMJL
	 lR/5fm01hwW2ZE4fVDLcc9oq+SocFR7lKX8Not2FKXdRHej6x8trUSRrifDh/HaPF6
	 /gCDeSIuX4HUEnLaWpigb1AKnhkafaZLaj6Ja9rXDmYk/FeljYxmMse30Ve6evLPZ+
	 r5w3h9gsuQgIx9Cj13LOtWz8CxPMZcvlmxo8c1zT2R5ceXP+gEuljMs3vqp/PJU04V
	 0oeYUk6/Bva+Q==
From: netdev-bot+sinfo@kernel.org
To: Tristram.Ha@microchip.com
Cc: Thangaraj Samynathan <Thangaraj.S@microchip.com>,
 Oleksij Rempel <o.rempel@pengutronix.de>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 UNGLinuxDriver@microchip.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: usb: lan78xx: Fix a display message
Date: Fri, 11 Dec 2026 02:52:51 +0000
Message-ID: <179695757134.3307.12311715010726255717@kernel.org>
In-Reply-To: <20261211025130.12830-1-Tristram.Ha@microchip.com>
References: <20261211025130.12830-1-Tristram.Ha@microchip.com>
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

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
