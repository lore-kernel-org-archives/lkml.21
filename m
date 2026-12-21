Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883448;
	b=ZMJFupyJLEGI9z8vjwErUKSH78302oCIe9T6zFaXb5OhyeLVlTc/R5JXVCFP9aD+lFcE
	 MpaTWbYv9QjGrc5q6sqqCnk2BzBhe8n37XbRdfY3bNH7scjDsDTBA0OEWEv3BBuzALNe0
	 Qdfpat5G75X+FsBGqeyAHLyetXc+iCor2ucP+CLcnrdCloZElgfcQSs/aa2lPWxcSfVuV
	 Fkpwdyoi7mn6M9ww29lC0V7cAiw6HqTCTkPS1jo0+zEn9YYmjECUKcDE9LOKFupscyrZF
	 yTuNtMyRF1vryjXqTrTkSLDsZoM7kLb1JuZyQXQeI1ziS5+W08RSb7jHm/yilIfV+ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883448;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=yD4/RFGbqrbNa14oJdVR78z6MBapGQh2uTk7e8lfNQI=;
	b=E1yeeqKeDqQOr/h9MexleMMOVuAe7xQLe7XhUeZRqrQ+MqP+pcxUzkoXkhlfEfTr+DnL
	 ihiXbMvvTDUU0viNJQlHTcmntLQye3Ml9Fl+xFYLRLIyhE1V2DOInCO07rnddg5O+0jAX
	 mgc6D8Eaot412Xg2aOltvLfctXyI0galNC95LtUv3b1vsa0gAbG4K32llanH5ThiLCZvG
	 1YtDNjbXdE8t4LAhMabV7it3/W33qmgOCXOdLi+DKQ5cnqPbhVll5VP5xxEu/V0mhcNFA
	 GWPudpTAGNZOEfuQ0OrV1ijGgEdHsOvteXWA30QHGwHCSEcvrwEeO3Q1lmDjC7AYiGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nndduwX4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D9F606A68B
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nndduwX4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71B11F000DD;
	Mon, 21 Dec 2026 20:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883447;
	bh=yD4/RFGbqrbNa14oJdVR78z6MBapGQh2uTk7e8lfNQI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=nndduwX4pnjt/rI+xkHgUtS3aEnpqY1cq4rF4R8jAxkLoEY9LEKEZGHTxoJ/742xB
	 wS2aUi98vBORI2YdlU6F4zdhoErY4vmqt9aRsHlBzrS6i6Rg3mNVOV+YwJI4zFBgf+
	 U3V7RFFGin1rVK+iZrHQgAAfPiZ5ZKPFUKZJ/iERZfvDkLqmRNcYdTPDvIcO/eWozC
	 rWRyPv7BGNrNSdkNaIqYZORXoKNf7RpTLLGvG6amEZrCvXEmuZtXtDZSdk2BEuIHza
	 V9OXyIssdQlahJCQzPHCmE/mX36aIllW83JMloEwM0/82x4CFn/xpFioUdOBk3IX7q
	 b3q2Fxks7hWMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id ACBF13808236;
	Mon, 21 Dec 2026 20:04:07 +0000 (UTC)
Subject: Re: [GIT PULL] x86/sev for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261220001625.GAayceWWpEp8Q30mTX@fat_crate.local>
References: <20261220001625.GAayceWWpEp8Q30mTX@fat_crate.local>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261220001625.GAayceWWpEp8Q30mTX@fat_crate.local>
X-PR-Tracked-Remote: ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_sev_for_v7.5_rc1
X-PR-Tracked-Commit-Id: 0d4aa2a4f846391aad4ba8c14f42096a42b41635
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: af48817af8c20ab2cf3ab5f93a104ed77efbff23
Message-Id: <179788344634.374646.17862971552917524022.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 20:04:06 +0000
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

The pull request you sent on Sat, 19 Dec 2026 16:16:25 -0800:

> ssh://git@gitolite.kernel.org/pub/scm/linux/kernel/git/tip/tip.git tags/x86_sev_for_v7.5_rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/af48817af8c20ab2cf3ab5f93a104ed77efbff23

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
