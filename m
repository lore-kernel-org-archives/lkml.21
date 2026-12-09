Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796793607;
	b=sBmxMgiBboDE9QZJZrXLPOzqhCzT4O1/zY2E6k1UOlUGl+dmwBWdNLpSKvLjOYJ+0FaJ
	 Xk4RrHX2zvfmiK7DlvLCGiYGWLRx2jmBPjAW+bOas1gNN9I2M6hSOO5APUm+E3kjdE4e0
	 3NQjHuSEa93OhB8skIRcuG86yQmKYcWu2CmQV+nxJ0tW817ZbTdlVJ4blI0hD1bpw+nqO
	 WeJMiNL37FzjWflk1r0z9JzOezqDREAmet/pkWzsGnRsHHXtCu2w5OyID2u2q94SYC8oE
	 bcHn8h13Gbr+yRrjbHdIWxbh9RKUfrali3fGWYzvk2egurHYGgNgiEKAiJMDajSemVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793607;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=ct3OxmSp62HkyBcVUosHp4SzngWFCqQAotqgY6vp7Es=;
	b=EHbbi4i6MPRWlrVir4D8Kt5o05qwOlLNvqkKJQD3ThRiIye6n7ScX4M0aJiP8KPGiGYt
	 wfTU5WVWLmjfxbngPsopUuBpopnk19w7QXYBpfl7Lz/+9aDPWoWPZz6vQ4QtUhMPHHijP
	 fH1BsKpAXJviwqIMYoKvCfbF+fyEeDxDB/f2ZHjY4ycOeOQ2kLD2CvLgp7p6dr/JPo7ho
	 WJaPC/jcLHQeQfL9SpFLFqSAZ7JeUuQNbVQ/22rOyxc758uQdawwfJQOCOIv4CSca/OsQ
	 n3uNaLV2fMMwMU8H2I4F7gTzlk9wNpNQgFE6PymALy0FjMLaVOZLGd3xk+Wh9De4e9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnxM0czf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB453606A31D;
	Wed,  9 Dec 2026 05:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FnxM0czf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A10011F0092B;
	Wed,  9 Dec 2026 05:20:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793607;
	bh=ct3OxmSp62HkyBcVUosHp4SzngWFCqQAotqgY6vp7Es=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=FnxM0czfcGCe7G2ZqVB2bLU+VeR7/uJp9NiEwYiVck0H+XnLPf7by4cz7av0Ksjwc
	 T7rSNe1xeKCBSpHI8gVlqQLLBcLbQz91uEzB1b7U7P+2l10Yy1ujbI75/P55E3UbQE
	 n8Z8/R3e/N+x+rYgFHu0y7kDXiVL9KI/icvXTnRd4/aTPPwNzpidkedVXMjnZ92yq2
	 DEeMDblODQX72xeS069TOfUmrLUPWg6n+vQxuTiP4m9VTQoewg2sRQ6ITGslerYXqF
	 UIIxcRkMLNJE4uhsbJd3kHOwnlrjVzrOKE7S8TyYJibOP4vppcogA22vN733vfz7vF
	 VuEF11rQJuAvw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B763808236;
	Wed,  9 Dec 2026 05:20:07 +0000 (UTC)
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
Subject: Re: [PATCH net] net: pse-pd: tps23881: Fix FOLDBACK register access
 width
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179679360640.1636849.15881195981033293394.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 05:20:06 +0000
References: <20261203144455.473477-1-kory.maincent@bootlin.com>
In-Reply-To: <20261203144455.473477-1-kory.maincent@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: pabeni@redhat.com, o.rempel@pengutronix.de, kuba@kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 Phil.Edworthy@addsecure.com, sashiko-bot@kernel.org,
 thomas.petazzoni@bootlin.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Thu,  3 Dec 2026 15:44:51 +0100 you wrote:
> From: "Kory Maincent (AddSecure)" <kory.maincent@bootlin.com>
> 
> The register map is configured for 16-bit accesses, but the FOLDBACK
> register was read and written with 8-bit accesses. All other registers
> use 16-bit accesses, except for the accesses done during firmware
> loading and boot configuration.
> 
> [...]

Here is the summary with links:
  - [net] net: pse-pd: tps23881: Fix FOLDBACK register access width
    https://git.kernel.org/netdev/net/c/6112b393442d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


