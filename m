Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354018;
	b=wENHira8Kb/+y7ITo+ICyH6uAQ/fwbzuWKiSSHFEqiHssCkxocsQNMtUafHlvzhbkom/
	 rpggl0QzZLeRYa19cl8SCDzgS5Mp+FR8OwMcGgKk+mZ6qj22oU2PdHzQUPa4H7jR3AGfp
	 aza13b166XsUG+FdGDwNoJevh6+EjKBgbsIpdkhB/Gv1Ldxs7roFC2YlE/ctKFvVtVXup
	 llWfh9F6v8n+/BSZ75y8euq+gGaPQ2GaA+XzL2xKj1mVNUzx9WDYymCvr45pLwlTsOTa/
	 iQqV1+GtdU52jo+EMxaPHSfA/HDso6kHFhkCDDymld/0JKTOlRe7gknK5iSEQvJGhPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354018;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=0ZCKD6RS+G1jCyQOoITOOkNiDwYI2nb2eisfPfDg/AA=;
	b=WTH63zt0jHTuR5ZaxgiP2gvmAq/IPbf3uyo5C12SMinrOt3P2xJu5cdfMgIOMBm22whj
	 PzsA87h9rHqlk9NrSF/GtIPLE1+OGq8qK1jnE0Uhsq5vXnqWr1W7Uero9xVbgOXd/2/jG
	 T5Fw8RpdZjZUToY8r1nPW+fXZqtLq7O6y8i4trdf8wZYxBv2j1ZWuNJ02+y4XDkOOYe8q
	 cNk6Bm4q6ZG93n2Vd751WZF9Y6IG8ZL1XfBo9Dk8oWNiT1TXrX/Sq84HAE+/W18/4thPl
	 Xl4DH1JtvghL4BwcckzKnffNdgw1Vyu6dutyzMO7s8GoEpKctB5T5FzZakAdZouaoaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Op1EOojW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C45606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Op1EOojW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66D791F01564;
	Tue, 15 Dec 2026 17:00:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797354018;
	bh=0ZCKD6RS+G1jCyQOoITOOkNiDwYI2nb2eisfPfDg/AA=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Op1EOojWCfyrxxnYv8gGHFAjk+wxvqmubnCFXXVQIPBtmc72jbGzP+gsO10qpY7lC
	 BkpcKqQwt0oJs00m8nYZQWlslnr0PWxxtWXPxPcFFXhRu4qFyCkMBhatSXoNvdt98F
	 nWRHCD0lgAtsmNB175nSNjzwAp5X4Tsc5HLNAMvZB5bg+ojK1uCBwXdFHQVfloKUBz
	 RezIzlOymLQN/z+LjQCD1Xw4wZmffJGSmvGB3pmUa6Je/lKijtHe/RimIqeiJ1DX3j
	 ih2awFiH7FA6CJG4YGijEDi+USzSRxke3DBNVRToswrTLpeeJEJ+aEFh9VqDmQ3IbF
	 ifQxafyEyt2MA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AA4392ED01;
	Tue, 15 Dec 2026 17:00:18 +0000 (UTC)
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
Subject: Re: [f2fs-dev] [PATCH] f2fs: do not discard valid segments with
 discard_unit=section
From: patchwork-bot+f2fs@kernel.org
Message-Id: 
 <179735401689.545658.4038763452841600333.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 17:00:16 +0000
References: <20261012070155epcms2p12175ed226bd55689c386338460be6d9d@epcms2p1>
In-Reply-To: <20261012070155epcms2p12175ed226bd55689c386338460be6d9d@epcms2p1>
To: Keoseong Park <keosung.park@samsung.com>
Cc: jaegeuk@kernel.org, chao@kernel.org, linux-kernel@vger.kernel.org,
 linux-f2fs-devel@lists.sourceforge.net

Hello:

This patch was applied to jaegeuk/f2fs.git (dev)
by Jaegeuk Kim <jaegeuk@kernel.org>:

On Mon, 12 Oct 2026 16:01:55 +0900 you wrote:
> With discard_unit=section, f2fs_clear_prefree_segments() widens a run
> of prefree segments to section boundaries, but only LFS mode checks the
> sections for valid blocks afterwards. In adaptive mode with large
> sections the widened range is discarded as it is, including segments
> that are still valid, and their data is lost.
> 
> Check each section whenever the range was widened over large sections.
> 
> [...]

Here is the summary with links:
  - [f2fs-dev] f2fs: do not discard valid segments with discard_unit=section
    https://git.kernel.org/jaegeuk/f2fs/c/cba7944c88e2

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


