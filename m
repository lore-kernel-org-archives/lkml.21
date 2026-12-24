Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080244;
	b=c0GbjN1OD87GVIQ7P3J7CQlQE2K6HbnY94jtfL62Au3aQU+tzMFL8S4VMjt2ls8FaU8d
	 8eWJ6atYPSlrUYDs/VfCYJLdiI5M7ajUWo8fYCZeSf9grxUUCo3ZxzHeR20W0TZaFU5Qk
	 3oU8uqfIyRogR7zNN93HVqkZcNj4hwMl7YDsMkutM4j418evj3ask2Oe80B3HY+nxMY1t
	 mVxz/IlAd1T+GNNFf9WeKCJMPVrpDrw3WJP3pbqXrAOicU308hUw+W3V5jlHQz5Ejw++r
	 kc+9eL1Vgv9DBgH1WRaZUESaAtXlidMIWfIcHNFA6BY4mxORPgnDmCVGjY5Y65mT3SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080244;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=UNfq96mxuEQpYsvRXxW4p0giH3MdCFDAiD2kLJCGVFU=;
	b=V5yY1vIePn0+S5cJmORLElZD3cVbtpyrPieT/UQ1KMzp96l50c7KuoBKffHxQurEIl3+
	 X2uSm1GI2Ji3/8nEn2WQfsa/H23s7GoevlCvLA8lVZxdH09DPLzOqLBgpkUOhq0zU4XwS
	 YSt4pZdBwbUFhdKEYrBvEQa4e7t7/bKcmTGQwn9EbqlZuSMivbUgtsmecdX7ZDAOdhR9K
	 C1TeWl9uWfWiW2p6w8qRP5JhSBrUH1RifhXC1FRwa9eQg7AKxBHejIvLy7g+ZupS1G+Df
	 N8NRWscR8OUsDS7pBWgiSVr9Yh7nOJIJ7FWxmuvg1q0glBDov7uuhZRcapdeZDKK7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwuxCpux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68432606A333
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hwuxCpux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41E2A1F000DE;
	Thu, 24 Dec 2026 02:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798080244;
	bh=UNfq96mxuEQpYsvRXxW4p0giH3MdCFDAiD2kLJCGVFU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=hwuxCpuxPW9JTyVRrJwvrTPkw4Y+GNHOEm5OC6FLvLQ3PYw//Goh2UI8AXLC1cxnp
	 xm0kYHIyUaRQAUh29QBTlzJmyemAEWXsO48e5cEpZdjKtBfDqIF99tJh3QNycxAGpz
	 u8mDL+WDUfgZfPDcwplppsHcaGub76hrHnfaApVqqCD70YRb5Gdhb11PCc1gb/WRC2
	 0NAYm2mfpIMpreI36+6LhwRkzrzJhdjq/iaJjpq82b2Nln+1+vXFL/WDxSAHaDSkpW
	 bKua20jeWyqxLvGgDLgG8GwAgM5oDQQEeGnAcd9GfBgZDgybm4TU3VVazhipJFT/YR
	 qWalzK9Oy5PhA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32A733808236;
	Thu, 24 Dec 2026 02:44:04 +0000 (UTC)
Subject: Re: [GIT pull] timers/vdso for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <179806759060.2122741.17162398494499302513.tglx@fw13>
References: <179806758089.2122741.8623621352650262847.tglx@fw13> <179806759060.2122741.17162398494499302513.tglx@fw13>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <179806759060.2122741.17162398494499302513.tglx@fw13>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-vdso-2026-12-23
X-PR-Tracked-Commit-Id: 1e8c597f99eeedc46548cc3321e4e766fbc67132
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c90927d10d3fc74186f8bb2953b4b79d3cb29643
Message-Id: <179808024264.2115321.3491429703057885795.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 02:44:02 +0000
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

The pull request you sent on Thu, 24 Dec 2026 00:14:13 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git timers-vdso-2026-12-23

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c90927d10d3fc74186f8bb2953b4b79d3cb29643

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
