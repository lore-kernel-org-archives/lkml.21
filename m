Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593684;
	b=C+x1mYrx9fBKnIlW5qeS1qKieoYCkjwQ3rXjjczsAVmbZ7K8Hx4yiJvpQCjKi6fwYlA2
	 bkH36xjbD6YRxeyU0XfRL+cvGVoApuzQ0NBlvs30+4omrXEvL7XN/joJNBCuEoWOALKoC
	 tl7y0Rh45MG6L93TmQP3Azuw/iK/+sHn5nkPuKRNSva1X2OPQmW4s0LZp9m/sx4w1WCsS
	 bUkAW+hDXp3V0dApxZRc5zbtQYADUnn187qrlCU8m/uGKADNXq2XHttYhlwoEYQJsgw7K
	 /28zWEbRsoS5iDhIG6ghqRhUWowqwQ+CZA1nlg/yjmrk4RXvtHqSJWzKZcaOLMu7ctA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593684;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=9qTvvvNZuXlPySwahbetDvo8ZMQTB/v/G6i9+HT29D0=;
	b=oOB4/LnptSn+WBEoWXzvB3HpzoVuRqhEEeiTQJI30RS5dBKeBV9AjoyP8MRImv3OyUJs
	 du60+xUCRsqXM73zxqlL1WHX63uLHKcK/q8oM+70eLI0k3/qUTz00Z25yp7wmlxEB34XP
	 LGbBc5nnw23ESg590oeWDMsknd+Jv5cJFG+lBqVQaOIrCmDLU+HR8/npFyeQI/zbXlMwJ
	 +AE5RkvZAwp3dTiIYdOhXBZ8gswJRjf0DT5Yw5lAeqp9XC5r4Tl8Nbe2nH22lfnAa0vVF
	 A7EQ6AbBuX4q8Orco+x1284xr4YL7uHWsEb6TiZc/l/6gxOPqnobceaHESnZyCK8D5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekJ4a3WS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F3B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ekJ4a3WS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47DEA1F000DC;
	Wed, 30 Dec 2026 01:21:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593684;
	bh=9qTvvvNZuXlPySwahbetDvo8ZMQTB/v/G6i9+HT29D0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ekJ4a3WS7pYL5tCoVWOiJQ+fNRwugP8S9dM5EFyL4rg3cx14hI9wmsJctjYWv0rJ5
	 kR5a4JPYnQqAidCrp0V6WzcrmRfUc5+TJO47qJ2EGMXYOFnwrYNB4pcC5/4C4w+iMm
	 X3Y6c4E6Pg3NXJA+vqO3aRhzs9kR+8UgGAiXMDiEb/Va/nvC25nx8qmeRxFmnpJKuu
	 fyS9sbgquJFIkL/NODLjbwAzSIKswkSyzje771LVhdc8joV5oMHcURMoEYlkLVSs2M
	 AMd4XLjA2WbDU6j+hXGtI5PBreNlsZxGTrd9FALm7K433nD7THUhFXLlTojQRMI6jg
	 85EzdzJnDJq+Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3DF95380820F;
	Wed, 30 Dec 2026 01:21:24 +0000 (UTC)
Subject: Re: [GIT PULL]: Generic phy updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <azOB0yeUuvfJ--pA@parshuram>
References: <azOB0yeUuvfJ--pA@parshuram>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <azOB0yeUuvfJ--pA@parshuram>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/phy/linux-phy.git tags/phy-for-7.5
X-PR-Tracked-Commit-Id: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 8123e5aca8443fe750c370b8206bb4e616ece88c
Message-Id: <179859368273.3146953.9365048817166045324.pr-tracker-bot@kernel.org>
Date: Wed, 30 Dec 2026 01:21:22 +0000
To: Vinod Koul <vkoul@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 29 Dec 2026 15:18:03 +0530:

> git://git.kernel.org/pub/scm/linux/kernel/git/phy/linux-phy.git tags/phy-for-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/8123e5aca8443fe750c370b8206bb4e616ece88c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
