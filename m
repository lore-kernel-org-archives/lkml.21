Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580831;
	b=HWQot+CBKhZALOAzNtk3ev9Lo6q1P0ZrBXzOXKPNtaFwCb6vjRTjuLV8iEnZ1iNUxbVl
	 Gv9vMiNp7m+BpgRGQEeujfuQM2TNySIPqsF3qAco7hxWa0Q9iuVtewitpkII/VnkaCIDh
	 ax5xW6s0FBLNZrmarHD5fdZKNF0BLiq7ipd4W6OM8b2G2GPrSgLcR+1H96SBLB3abclC9
	 nuxXs5x2skYdUbyKk54Y1r0aeFEqlp17Zm9MjsvQ8pT3ha6zqO47ZOHk0HuIfRC1m3tnZ
	 VnulWlCekoAKVfGVDQMbJbncR81hlkMu66Z1Da7De1GSaboc0voAzU8bYW16KkNZzrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580831;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=hPCJ9E5gwmg1eH0gg32/srFhlFCHMQVuJI3lkMsEhVQ=;
	b=LEg5xQsxBGNsLjWZAMPMaAxCin6nMSul8FoO+Np+UYMo9S6EZGEyN/uvRq4YrKNtovEs
	 /cyzXr1tdm5fwMn1vjmsPh1yFUEx1VdF1iU6MIVR3HCs/Pr08tyQVN3eNW5i1066y/2K+
	 QGE4qFtmVzZAxUPjQ8ecH4TczZtrmZBJCoOQl9BimUwptru9TEtyyRpEtGFJlQehyi3E9
	 333OP0XKA0tAPfeLfcdPp0Q5J1lWmfoqX3N3EyUf9FuuhAYBaMak/tcfm4Jk6CmNT05de
	 +tG4iCf9RvBNkjSnOELYRrs9KJgQAp6F7YmzGagjf43Tik39LRnfAxi88FvYCQV7oqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgtmhNgV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 207BE606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 18:13:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dgtmhNgV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A135A1F0093B;
	Sun,  6 Dec 2026 18:13:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796580830;
	bh=hPCJ9E5gwmg1eH0gg32/srFhlFCHMQVuJI3lkMsEhVQ=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=dgtmhNgV/ncbVf0GysvZY/+DdtpMC2jdHZ0QX2gLdHS7CVbqRaaVAUc0c2+Gew6SC
	 11ueIiCGakVUllpr9qvgfVjKciMCu5DZ7kN0Hfnr+rDFMwUf1Az/TppQNDTEpewv2z
	 91rC/gwQv0BFHZqdUBr9PybrLBm9OUHA6adcgWapf8lHXGXURR9LLdWZe44svDvyDI
	 PdNLbRJA7fqxUJaZqo2Cc2plbf77RYa1NPFV+bE1IWXHkNDyLRWqL59FUJP4VYfejC
	 9nzn52OU1qj0BgE0j9FDfC2tcPifFMAL+8kr1AbCI930gUQv6PZI7nrXVqjBAcljrt
	 dgVqewLawbGRg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96A7F3808236;
	Sun,  6 Dec 2026 18:13:50 +0000 (UTC)
Subject: Re: [GIT PULL] perf events fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <axWd8vM8rd5kUYFq@gmail.com>
References: <axWd8vM8rd5kUYFq@gmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <axWd8vM8rd5kUYFq@gmail.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-12-06
X-PR-Tracked-Commit-Id: 037a68742191108e996c6138051032c0182a10b4
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 7ec0451069a65a7cd6d9b2d1db2cbf3888064dfd
Message-Id: <179658082922.2707407.16388939195274323609.pr-tracker-bot@kernel.org>
Date: Sun, 06 Dec 2026 18:13:49 +0000
To: Ingo Molnar <mingo@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, Jiri Olsa <jolsa@kernel.org>, Alexander Shishkin <alexander.shishkin@linux.intel.com>, Mark Rutland <mark.rutland@arm.com>, Namhyung Kim <namhyung@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 6 Dec 2026 18:40:02 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git perf-urgent-2026-12-06

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/7ec0451069a65a7cd6d9b2d1db2cbf3888064dfd

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
