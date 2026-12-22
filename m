Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904542;
	b=o7oqkIlxb5gbxEetmE6FAnkZ/L1+qeVJ8IXue7QcnAkryW+S/B/643fl/0Hz49GAirsc
	 ReoZCO9SP69JNPjAjRE3aUkk2dFYGZf722pQAa/k639yPAJRt+e2IsF/ia4LXauZUW0Bm
	 9Nb0fw58OUsRkl+ECHEYm75sPjGY3vH1pnE0hHkKZpahMEzT38gpJ2E5Gaxx8Vk6tuOTA
	 u6blKQnwhgUgF15BxYhPQ/wG3wcpFhsLuWHwfIW0X1IddfX+gGErEZo3Rvp1n1TwGIHcg
	 bxe1BKbm9agpLMt8AfoZJHcG8rCSXI4XSybgSzaFseiKLBkxf+UpaJQTZEcDR64GjVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904542;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=t6k+XMNCkTbp4iSb9Gc1CxGKZ1z3nub2RG4/y7ugB+0=;
	b=JDwaRt6FnM/3RQ3Xub6cIg3QP55/JUvjeZ409lXfcHbfLC9uwYxMwHOvlntxh3v13Bh1
	 3GOKVnL2WmUo2EwXkpC4nwtMRfnNq6os4s4Dvtr5LYpyHO2uhb9ERaDJFu/BtvGZO6p1Y
	 QNF9BkUYC4IgjfUpG/NLvXKKmuTVxuH8eb1r04tZ6txGxfOMWAuYh57hkNsTM8SIpXsZ/
	 P95ZOPK3xbozMeqr+jAhF7egp1S55wHc0iP2UpVYkHWDAZc3nrSP03XLVP+MZ+bu2ptB7
	 kbEMXDa8D+jiwT3tNWWIMiR7ahMnyqDVaW6iBvoxmlxRBU3gGhEmESgyadf7YD/UQMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jjhL3wN/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BE15606A687
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 01:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjhL3wN/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F961F000D9;
	Tue, 22 Dec 2026 01:55:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904542;
	bh=t6k+XMNCkTbp4iSb9Gc1CxGKZ1z3nub2RG4/y7ugB+0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=jjhL3wN/Uog9AsVpLi5pmapIGyic1dymsnYPOmg6PvVZxX2d2LbcBL0UmJbX1QrHS
	 ph65W/T85vB3wbP0bk27opt09IiRxEvc5SwWvGswRahX5wG21TaPVxKknd97zc0jWl
	 bnE5RLE6OfTCeF9DSyyw4XB0E06sF56GbMj+02US5fVxiYaXYCp83eG+hkSnokNMHN
	 NSOPFJ5vQ+sw0V1ESSdUp84qeMFem8LQoZ/zuDyvq3wGiz5KjPDIDLMvsE3dIE5bjL
	 diym0hPt7HLipXsvGe20/htI0t/vR/TaC1Maj4MJLBBX16XY6XpE1gFthNR69kAT7a
	 fIed6KfTHiptw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FAF03808236;
	Tue, 22 Dec 2026 01:55:42 +0000 (UTC)
Subject: Re: [GIT PULL] regulator: Updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <179787892732.830165.12384671611339605562.b4-pr@b4>
References: <179787892732.830165.12384671611339605562.b4-pr@b4>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <179787892732.830165.12384671611339605562.b4-pr@b4>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git tags/regulator-v7.5
X-PR-Tracked-Commit-Id: e6581ea5f055e3bdbe2d8333c477f8c4f939e49f
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0eb0c756cbbc8d342547f10ef2b57387d481c32e
Message-Id: <179790454123.532978.18426490391233194304.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 01:55:41 +0000
To: Mark Brown <broonie@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 18:48:47 +0000:

> https://git.kernel.org/pub/scm/linux/kernel/git/broonie/regulator.git tags/regulator-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0eb0c756cbbc8d342547f10ef2b57387d481c32e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
