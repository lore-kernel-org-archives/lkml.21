Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080224;
	b=lUBuHCDWWZar5A66npodBDP7w07cOZ4V9YuNgpsLDCs+12LZH3nSJuWMfWlTnIto0/Le
	 bT7EkWgngHU8ge3SHYxDOjN62Ln4Rb+1qtwPElUSWgPH+APCT8T7E4zcN8o+S2Ega62Yv
	 Yw1IE2hItkQYTpUQOzvkuuH8fyfWmtY8rXNLnl99tM+E633qBC9fGHEyAH14RTE/uboiG
	 Qx1q1GGqxBciwBEvsIfKD24Dub+mhXBhv6x6Vzi3y1eR4TSHaJWHJx/p4bls+mwKZdQPf
	 Y+fVaWVwBW/4RJ8ODQAgROL34eFnFKSmNdtK41u7vHRnqKZKJYPKpbQ8rVpjAEuoVsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080224;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=vObiIbH49EYCzttCrfoGhhMTNOs/hb27h+t4mguBhf0=;
	b=V6wvS1EctVdPz7JNW9WC1qMMnr0/V6Kw9B3+YRiz+N6V7WYjcS5DEwzML9Vo9/5Xeh1u
	 48/xP3wLj412LmF3KShLCkFZ1sBCUGysCiExkn1VhJHGCfIYD+jTVtc6cyHOJbXC8qm56
	 N7RCTMKOeaIx3Zwe1K/M1i7KdlXLQ46U5ajgetOrY4JyRsTQJbrLOZ8woEzHM8IMWfkTN
	 kw0yDY5jTv2XJDcflRE59A57znPk6nXTNa7pl7F2HAc4BsGSOY6sVcCyk8r27vROjvoR8
	 USqk6mV/tEOTqBaY36f03ERN/t4k5EYkCtZiMc3UrEMrd4PS7/QnOLSBzutTyP08qWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nflWMe9z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFAB606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nflWMe9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A58A1F000DC;
	Thu, 24 Dec 2026 02:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080224;
	bh=vObiIbH49EYCzttCrfoGhhMTNOs/hb27h+t4mguBhf0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=nflWMe9z0ObUXInd3njkbiOPGPVP2u/6fOoVEYNN6SiMqiqMRqdgnknOnk+N2f8bZ
	 1VGloWEcHuCw6t7vRLNgCvCHeA+4yOdiKdOLfBhH2e2sMI2gwVslEnmoAD1yRZTVOw
	 Hw104K1L0lvqlV0HLnzjWpHXVQJxlhwdYeOiTzvH5Gth6UgiBmQWU1FtIt7QcUTEX8
	 fiQDLrWb4chSKTzUprjPZMXXgjZUehYlJFJUMVa/5uNq9PbHHRc3Y853+Mqo0yEUV4
	 TyZ4U1Sp4JuJW5n3BtE5TLracpp+Bv64RecYrFbYTOT/sDjAvRUAUR+xwSdaB3jWXq
	 DN784JeEDXqAQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB0F3808236;
	Thu, 24 Dec 2026 02:43:44 +0000 (UTC)
Subject: Re: [GIT pull] irq/core for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <179806758210.2122741.17730947633228445580.tglx@fw13>
References: <179806758089.2122741.8623621352650262847.tglx@fw13> <179806758210.2122741.17730947633228445580.tglx@fw13>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <179806758210.2122741.17730947633228445580.tglx@fw13>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq-core-2026-12-23
X-PR-Tracked-Commit-Id: db1f5947682a9766305c56ba32f74c4b21b3d3aa
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 564039087174be8e3edb771d756c4e910ed3fc6f
Message-Id: <179808022334.2115321.1384822215730384890.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 02:43:43 +0000
To: Thomas Gleixner <tglx@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, x86@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu, 24 Dec 2026 00:13:40 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq-core-2026-12-23

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/564039087174be8e3edb771d756c4e910ed3fc6f

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
