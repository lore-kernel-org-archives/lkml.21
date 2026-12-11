Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796950609;
	b=M3NUwAHHtgK/6KmhKM4qIC5YN9cyyabOz4ICLHCcvK4LM1ggRbpugO/anFiSCRsNdTcr
	 nEcxSQkIw1Cfm15BZyGQf7KdtC55OChQq14oPFd2SNtJfzWUKxNrkWsS5GTUO0OGIHl8b
	 ajn80Qf57KWM9plnVRerc75cTHDymBha2+flBIvmOQEu3nmR85d5BAO+gNE0MVlL0U6vy
	 7fLQAAGNDNobqXGrfxMPtOThj8oOHJ8p+blIxZ1s2Jq53CgF9r6KYhEhrO+cjGZY592dd
	 ZogP2JpDmsFtThF1jS18SHYgS9bY3Ml/Xck1ueqFcUvzp80dUqOeRckFMauSFXMKnpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796950609;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=+bHaxLtTnyRpaYWUmKTzMi7R74CIM4YtG1XoUbn2CT0=;
	b=xOFOuFiUsAXHuUWCzNjYVb5Z935ZfAbYamy0g8YW/gBRyDvVpkvpMJ0ML0TCGFx/kDQq
	 eBbrHi7dJx4npyGoulo10c1Cfdtj2rNaZ3sdoIt2sdaWO4UQzN0plSozABf2NjxoKc+W9
	 o/GiY2i1vjmZtS4/V/prinPa/+nmoOSIsOpM4G6ndUaYgbDjEB66LtYL1Hv9kdYVx/W+z
	 U2AJ0gze1LvfF4VBlZol9+8gmMuFj21JBs/tk0VyocqtJVubT66fNBWd3EuN7FCO+uo1J
	 xOlALsrRvg7MG6+MXbiUbntR8kmWBVbZFFvBOS5SDHMYWgTYfPVniLEyRhriDIsB6CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOUIJti6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A14606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:56:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OOUIJti6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B8711F00A14;
	Fri, 11 Dec 2026 00:56:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796950608;
	bh=+bHaxLtTnyRpaYWUmKTzMi7R74CIM4YtG1XoUbn2CT0=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=OOUIJti64NlZUjWCPkyOjLkGLtvcNXiAJHWjFAHreXmL2Xn5cy+qDrATaDWgbDjQj
	 z6R0JhiMzYSVBEuIJWjC3c2aB+GGFG4PKYKWspHF46G/LJDCXtbyyKnElxIUQpkKzu
	 efB8ynmAnjl674U8NkfK7oDeHfD1Spkzuxq2TaauYvCmZlqWhUUvfoS8oYLS1ad6xA
	 WfK5U0l3nWHheJPZSfRpYJL4PQLD+ki6Z1irzhI13EzJ/ardRk63HGrl5hEVLvnwn+
	 96ZFQ9UK3XmcixHDTTLymgYgInKkTXWxdx9MneBVyJLLfdPtuYu+fNw02C8rIWvuLG
	 RitU78LCx729A==
Date: Thu, 10 Dec 2026 17:56:47 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
cc: Conor Dooley <conor@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
    Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
    Alexandre Ghiti <alex@ghiti.fr>, Paul Walmsley <pjw@kernel.org>, 
    Samuel Holland <samuel.holland@sifive.com>, 
    linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4] cache: sifive_ccache: create debugfs after driver
 registration
In-Reply-To: <20261203034051.61193-1-pengpeng@iscas.ac.cn>
Message-ID: <a7bf96f9-5314-e73f-df0f-290a8e5badc8@kernel.org>
References: <20261203034051.61193-1-pengpeng@iscas.ac.cn>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Thu, 3 Dec 2026, Pengpeng Hou wrote:

> sifive_ccache_init() creates the debugfs injection file before
> registering the driver. If registration fails, the error path unmaps the
> controller but leaves the file behind. Create the file only after
> registration succeeds. This avoids adding a conditional remove path;
> the existing guard on setup is unchanged.
> 
> Fixes: c90847bcbfb6 ("cache: sifive_ccache: Partially convert to a platform driver")
> Signed-off-by: Pengpeng Hou <pengpeng@iscas.ac.cn>

Thanks, queued for v7.5.


- Paul
