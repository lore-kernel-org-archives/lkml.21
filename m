Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966736;
	b=fzpkiwU+cryEaTad8uHMP44Mno/1jDwC72HzicQn6mJ9cI/M+aW9c7AqMOgU+1KlKTmW
	 nDCXvwf9yVmNWnT58JNNfTUta9C1KsA+HJjiexzTcwsp5KLuPzkBKvq8/nbtyATxFTaGK
	 2CFqgqgb/4vYKk7+wy5OwxlMKVsfPK/bguJ8OiiKJR8K2PcJTOUBlqjn0tUPcGnu93eLy
	 OVCesCzxh7qxlxAE2i+UBXWYsPmRN1GV2Pgd7JAnq1W1ejVkR5zjWReidmLXwn6FdnWmz
	 A8RMN6iHVS1SOsK15k2+EPQXDD93KWRKAzGuOWvJ2+EOCCZqG47alAgLixe2aB6nfCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966736;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=JRthYKMNSB9YQD59Ua718VRhfpu+UBSORNTNicx0mhU=;
	b=U9ECIghxKiZDVQ+8S5SdBfum92SmPZU+tig74Nj8JKZMZRKwC0JsF8ZOCBMwMVYywwtN
	 8T9fJKYaYfKURsDyJUa/o3WnGp1BR+oHexnMrUzlb19sLkw4mlLtqJTvOkd085iPkfx8l
	 UzoH7z3wS8QpTQwqo48d9RoQi3dnWCf7ZKxehpIvbfQz2TwAPL1XXSczFg0Yv69dKVkOh
	 lYFjahOAhsC912pImPcGPs31VTYrvsM3Y6E+Dn3eYlvDWnEnmJo58Tmr8K2fmdDafISHY
	 iHCNjbXyrDKRpuARNjWGmeUtXQ8k68G5bpC7OLU1vE7QtfIsPkEhLbi1aF60Oh5beLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SviyclPU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA7DB606A33F;
	Tue, 22 Dec 2026 19:12:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SviyclPU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7B751F000D9;
	Tue, 22 Dec 2026 19:12:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797966736;
	bh=JRthYKMNSB9YQD59Ua718VRhfpu+UBSORNTNicx0mhU=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=SviyclPUm7+gNMQFbDsqswuUUGS4kHuq9ogrLY4vZ6YDNqjrmPPYf+L5l598/99Ub
	 biuDw0iIPKfK0ixObpJdy7jhwmKYVsOuRf5OU7mWAn9a97zf6T9v04RAi5MC4ZpSM7
	 BweClkfWT8tm7LG893ID5fqffJj+9eHP6AJQq8eoH+Xoj6TcyTvkRf1R6ty28sPC2n
	 72kMmxQMp7uEsIxu4ujS3HlWOE2CZFMynFiDHUrAEOCl2mzHIoH+rJvaAqbQZ0rV7g
	 qac9VNW++UdPcgE75X8M+gC/42BfneHBdNKFaAnJL55gX3XkDKg8Jshu5YXQj8KDtz
	 HK1UgJXccBW5A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBAA3808236;
	Tue, 22 Dec 2026 19:12:16 +0000 (UTC)
Subject: Re: [GIT PULL 2/5] soc: new SoC support for Ambarella
From: pr-tracker-bot@kernel.org
In-Reply-To: <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
References: <9221c135-d5b2-47ed-bbc0-a226edc5ac10@app.fastmail.com>
 <be5bdc31-251d-429b-b211-690d58f781a5@app.fastmail.com> <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
X-PR-Tracked-List-Id: <soc.lists.linux.dev>
X-PR-Tracked-Message-Id: <635c4f16-b6b6-45f5-a656-e7d41d8028d6@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-newsoc-7.5
X-PR-Tracked-Commit-Id: 210b99d3bf032594ef6beec3221d46946f4320e6
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 7bf35edf70439bd05f138ef43c09b33deb25ffce
Message-Id: <179796673517.1112317.4209319332543857929.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:12:15 +0000
To: Arnd Bergmann <arnd@arndb.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, soc@lists.linux.dev
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 18:02:03 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git tags/soc-newsoc-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/7bf35edf70439bd05f138ef43c09b33deb25ffce

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
