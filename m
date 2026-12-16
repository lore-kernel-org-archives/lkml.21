Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385225;
	b=GW7N1U+CPPBtxA4UkKZp6DwkB6141r7KsHvyO5B2VVxjvxRqMgDHoctj00MQTtwsGYk7
	 0LvsUH8oYgWSgr9/RP/UfIkP5o5jkldZ8yiabKA0EQZwc5SolNvv7weWtLU7pncglrpHH
	 U6LJV2Oldx3QP1HbNqQ8pRVN/cDkpMuGPIRViyRr+/yPtO2GTAw6+0lJlahkmkbjMrtYZ
	 yEIYcDd6E1v4p/KPl2eDV+eWM9vZIzmL+xXsGfnFNyJ9MxAxvhWxLzQEHl5OPoXJIHfk5
	 5O5b+mPgduIt2uT9NBTsPdvSC1lDyQac8QtDRhZxnenP21OFbTl8yK/hfX//IyKv0GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385225;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=A3LEGrjbVH7gyJHbrwIsnh8tGsL8ghPx4SC6PCXUiNA=;
	b=Ejd6dnWBJczB59TPnZJZKMnkhp1oW395ah+btmsmadEm3M+ED5E/sgUf6Z1Qx7eYEvgC
	 xtPkv7RHBurdkyeMiq4xUcbgPr2XVkZnilYj+cTOtr1aclTihDIfWPil7DfxcAlVPG/Ru
	 +6Zit+z0/v+aWbZtwI6Ew4vkt8IV9xPrXkWIj+/Q6sfO6YRTIEZhXpn3EO35OErmckB99
	 vigQpLUUD5RezefB6DFga+o/ZoELfk95AtBFrTu8kZ2Zvo6Vlq9WG7oFFuqCncgj5wqwE
	 oPlcD5dS3BH5yzlPQU7hQ7T1M4WH2geRevzZKxM0NOQCd6p/arAkDJeu25izvVXCV3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5huus92;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F665606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:40:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5huus92
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2AE81F01562;
	Wed, 16 Dec 2026 01:40:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385224;
	bh=A3LEGrjbVH7gyJHbrwIsnh8tGsL8ghPx4SC6PCXUiNA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=U5huus92BmHc1fsR5MDowdQ/WD9PHjwA9P56GYZRAL4cdJ7jQQRtI08Vb1McIYf+U
	 qAd3mti+Ee9+4nff3JekhkvBmlR8gtY/2UKZYe0tvpkAnUDEbVFwT82+LrWxTDiwg1
	 kp25ZY0Mz9e44BOhVh+Fj3jf5DiniZmo/ad/8dH8A4fQQMUvipsabGuG46Y3yLzrjt
	 N5MV+WY6NKI5c4j9yh07i82ty6ruEeNu6iaO6HlnmC10I0WLddYvVdWfJKYwdk+Srx
	 +AxFsi6Nse6DU+wZoIesZgRZPCZpLLxtKIgwQGqRW1hgz1iFARz4Eo4lCe3UASOClm
	 tkLOMSDHfxDng==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96CE9392ED32;
	Wed, 16 Dec 2026 01:40:24 +0000 (UTC)
Subject: Re: [git pull] drm nouveau urgent fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <CAPM=9tx04yjZnQTceRKEwH8O=MBWs_-j9--xYSphp5Z4xbMFCA@mail.gmail.com>
References: <CAPM=9tx04yjZnQTceRKEwH8O=MBWs_-j9--xYSphp5Z4xbMFCA@mail.gmail.com>
X-PR-Tracked-List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
X-PR-Tracked-Message-Id: <CAPM=9tx04yjZnQTceRKEwH8O=MBWs_-j9--xYSphp5Z4xbMFCA@mail.gmail.com>
X-PR-Tracked-Remote: https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-16
X-PR-Tracked-Commit-Id: 41f000256e9545e9a06aa412cc62e796953ce694
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: d74658b96e25068f71203c4be3d2c2c827f8b10c
Message-Id: <179738522328.786279.5577824587115842201.pr-tracker-bot@kernel.org>
Date: Wed, 16 Dec 2026 01:40:23 +0000
To: Dave Airlie <airlied@gmail.com>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Sima Vetter <sima@ffwll.ch>, dri-devel <dri-devel@lists.freedesktop.org>, LKML <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed, 16 Dec 2026 11:34:17 +1000:

> https://gitlab.freedesktop.org/drm/kernel.git tags/drm-fixes-2026-12-16

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/d74658b96e25068f71203c4be3d2c2c827f8b10c

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
