Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883425;
	b=QBNQcxrvNDdgPAO2RNB765NA745WdL5g14bDezeh4iejldOII29vddD+Q2hk1ZjqTwqW
	 VG0vnRVD9wJ4ByO16laehjCXh1pOlTomzIrYz/X+kVU88Vt9Zh3RLTWFQbiOeDGF6z9vR
	 tXjpXA7vrifeSFfrSe5VEWiPQVLAivqPMO16z/y7zdHzFDP0VA37DBziO0RSRizTJn80Z
	 2I9cY+XhFzEu0aYvjImaJRj/113WqsrFEz1iscuPerujzE5hxWzIDTCh0B/sjAtDIQVyP
	 eWV3tZsVUZXw1sIxAVjjW6VLfvOBCkwcSk4BaJfSUQGNyrpch4MHAz3ywxt0t0CCuew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883425;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=/ETz1iVWfz77UcdTGZokoV3fxK8QS/RKf2gJRdqdwjw=;
	b=k6e4FT+ZTu2qM5SeITSdNqYDa7jXlqWSTz0GCcP2KGusOFzA7nxk4N+fOUPZZj5yl/XQ
	 K3P0Kdwi8lofQ266pR8mv5EDnGWisf7/rGrYzYggtGU+IDNblHomaOINFpHerHAQecuhO
	 wvYYq/7mR1tGefWl4DImD8hMF3F36EA2Az8FGDiCVKXVnocFUSoObo1zarNcoIhmAQoy2
	 9u7GOpvJ0sRKb7qplTJucTNsg/D4bwZ+kg7IFs/lq9UeLXPCsP5DDQx0z2BAb5onSqIyu
	 b1RkZyLGQ929Ozc+EgQZjL2ZUEya1vJxFFWh+cXMAW/dBFY+Sa50Aqf6Z0fi9QeBkpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E69lOfFM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2CCA606A333
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E69lOfFM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76AE31F000DC;
	Mon, 21 Dec 2026 20:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883424;
	bh=/ETz1iVWfz77UcdTGZokoV3fxK8QS/RKf2gJRdqdwjw=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=E69lOfFMpbq2b2VLMrPk2X/DMnpVnsvbxU8yUm71EWapeq/XPDAGM9L7n1OjG5WAv
	 M5tKVpFV93WC0sKItxIHsWpYJYuxSOhJpRAitMy+DALj2GVnkyPzKftMAaXXdgApJc
	 D6aDsmsa1LbouRoY+bl/6ExdtRnRlcrbSd77I8mpgDVil5Wn0kTnly/Hw3jbX0ZJ+l
	 agyh8w+kewGae9E2hbSjGF40lgz19xY5BtKsNZh4zJlOv1NGg6A8G18QN5vWNUFsi5
	 E9rm9J+FmN24VDF9gNYC8HTn22BI11Rg8Z5KxTfFZLP70dlDAgUEAIppHZlHvwW5pI
	 KznCKaa8G6P/Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 69F493808236;
	Mon, 21 Dec 2026 20:03:44 +0000 (UTC)
Subject: Re: [GIT PULL] x86/bugs for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219042513.GAayYHKUD7GUb5SG2x@fat_crate.local>
References: <20261219042513.GAayYHKUD7GUb5SG2x@fat_crate.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219042513.GAayYHKUD7GUb5SG2x@fat_crate.local>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_bugs_for_v7.5_rc1
X-PR-Tracked-Commit-Id: e4e26d3aaf03b361447cefa1cf4ef0bb08fffdf8
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0478765d2f2ec959d0ba57666852851a610f71e8
Message-Id: <179788342316.374646.10631779373864846116.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 20:03:43 +0000
To: Borislav Petkov <bp@alien8.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, x86-ml <x86@kernel.org>, lkml <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 18 Dec 2026 20:25:13 -0800:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_bugs_for_v7.5_rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0478765d2f2ec959d0ba57666852851a610f71e8

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
