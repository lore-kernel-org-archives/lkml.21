Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962699;
	b=G+Xl8ahzNpoA3yIDzuxrKXJ+vOqhmjmMK5YiPWdVJE4r7PQXdUfZm+nSOC3KXEsNKtjl
	 D+GYr45K2rMRLCOL4dYLk5g1B+obhTUjpTpgrEpNA204S0fs5d1a+ShZ2TFg8vV3FJdFi
	 isaX1sGH1GSMyIBvhUdxtycpOZJkzBlGrdKETqm359obkWOdlC0w8AbE21OUKdspfgQ9s
	 3HPpeMr5yvFf1KEkIUns3EPb4VtDfHR4dnG76SPKC38oleXCtxH+p7U7EfmoK4/gK+DXu
	 2zjaPlZQRzDVD6peZk0tC5xD2Mat5eNe4ktr72aTzoZlJoPPvXcIbXlXkOM3cULNCkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962699;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=tPbsqGMWLQxMXT9jaygUUYngkGnbto94nnjYUCij308=;
	b=SbyOZG8nuElGN+0yJBWBhUjgPa4huaWHrVnOPdzB0QGCD/81tYNeaiwUyYozthHUW+Kt
	 SsdrdMAQ3fwJOv/PsfhgPXtynUSfeSMyMll1J2aSLZhjN/avJ2eG+F6vrPpOze4YirYKn
	 qVVsXYG/0AnaBXCFovgAPq3lhLdLqQbDVXO6aCtfiP+vSWOnt8PWa+rwElFW3taLGPM+w
	 q4E88w2sprQ9y9o6OXnopW7pBW95Rif7eIw9nD4Qk+ozcxmYIscWerzjwb+ccO189BJ+6
	 g7IgrlZnUw47eA/jAFxjKuc2/rCuUFdNoVlXCW30mBcZx5ZZcyDdo/IGLnpReDcxrxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4WhqzaS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 261A1606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 18:04:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4WhqzaS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CBC1F000D9;
	Tue, 22 Dec 2026 18:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962699;
	bh=tPbsqGMWLQxMXT9jaygUUYngkGnbto94nnjYUCij308=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=F4WhqzaSbeaUUZ49Czs19qW0FUE6IC9TyswtjCTBTvMcZZdWnMw1Bp9VfsJaexw7K
	 DeOpKtI2IGv6imJVX7f7a67ul4xyPJBVXcrIcLbumS6Ji5G6nV3KAltv6FwA1YRf1T
	 7A4iZOkFrjwEdXXJrL5f8KcJcZcwkQDpThVuisUuVLiE5Qzg+Vht/HvfTPfxkYOj/k
	 VbBmnI79lk1cbes+9w7ul0EYNETdt6cPnbgGyosuowD8W0K1SaTvc7P5kGDUdjszv1
	 2+5q9RmSabrQ6Fty3bvlVFJY84GpaV7nAKMQgRDBg3Z3cHuwYwTFCylu8D/Gmhyzna
	 sgZlYoZMig8HQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id E9C1E3808236;
	Tue, 22 Dec 2026 18:04:58 +0000 (UTC)
Subject: Re: [GIT PULL] erofs updates for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <ayek_yheYuIAsKdv@MacBookPro.fritz.box>
References: <ayek_yheYuIAsKdv@MacBookPro.fritz.box>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <ayek_yheYuIAsKdv@MacBookPro.fritz.box>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.5-rc1
X-PR-Tracked-Commit-Id: 4df0770d65011cc5d96925561c8db5089f4d5b10
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: bdc537c51ce07275d4d05477bb5a05cd5d0128b8
Message-Id: <179796269768.1050280.676227140540921255.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:04:57 +0000
To: Gao Xiang <xiang@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-erofs@lists.ozlabs.org, LKML <linux-kernel@vger.kernel.org>, Wenjie Qi <qiwenjie@xiaomi.com>, Chengyu Zhu <hudsonzhu@tencent.com>, Daejun Park <daejun7.park@samsung.com>, Chao Yu <chao@kernel.org>, Christian Brauner <brauner@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sun, 20 Dec 2026 10:50:55 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs.git tags/erofs-for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/bdc537c51ce07275d4d05477bb5a05cd5d0128b8

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
