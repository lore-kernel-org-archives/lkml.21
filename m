Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008353;
	b=ee2M4duzuVLJmmcltFvHG1pNSqqLcmJ+9ZyaixpOqetblF+1Afmd0QeqRUQBxa4d+4GT
	 ZluPwueepl3O1Y0kO5gKaNNp8+r9uoH5Y3XKZJc3fkj8Dd8BRu5CHph3gtImd5CSMQ3DJ
	 j2GzW8otW0eaHdI3sKbalnGfVr5BA0QIzkFtnWLOQWFXzTOC+JUsrvS9SSLnmqizg19Yu
	 1qWoJ85x9YUmh5o5lGipJbdhQvDYg9OmmJa3BQn9ZBuYuC/iWT7fTevHnpYTCYrZH64yk
	 8SquxWdY/E9T0gK71hfAiYs9lWtNdIQxAA02piw40pgR/LYO+LaFrow0kCo68PX4k1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008353;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=5AhH19tkPKcaUnOsGk48A5Vq3Fz4bC2pYa6QmzahzD0=;
	b=QyyCn0sOs6lTLCI1hv7FiLZzqWnce6XOq5bX2oIFx824eRTzDvHXane6NA+Z7Sv1gTjV
	 y0uissFRPy+hAzLsj+71AjX6IE1j/2vHwULUYDGwJvFtu2lYX4RFLY2UXpcQOhXI1ufkf
	 Nm2/+ds5QJn8gQLTqJG/mU6eBI7Vv1HmIVPJNAeCbvOKhxYhfKjCIeBJ+HmOxajZz5bnt
	 o8oxVVb471uQG0wcLQndZwD551g9sEgMcIY3FmibPPiBMWIbyxrcL2AOyoI/p4VjaixXk
	 wOKPIPgPjFhsrjblFYvyVI5/kAeK6q6tibR/3VMPxoa/mYJYYcyHGl69OvCs3h+lQZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avB98iJ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F68606A338
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=avB98iJ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 260F51F01564;
	Fri, 11 Dec 2026 16:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797008353;
	bh=5AhH19tkPKcaUnOsGk48A5Vq3Fz4bC2pYa6QmzahzD0=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=avB98iJ0FoJ+/Osd0gfZU8e2stOQpZhOlWjp7hfl46gJQDujgb6meROcgkMRzvrfc
	 DRRZgCE9Bo2/CLpqH9bEZPt4rbj7sCIHa0Cy7xczltaofwgLtF7eYm2x2Ph9wJZ0S0
	 TifLTaVBD1JcTnm5rfuSGwJw7sDIWgG0LaFPlS1XPdNWW7B7N1w/RifsynQLlf/xq9
	 kkbGdN8FGI+1Vb0HPeOCAaIdCeCuze4VkJXRU/XdP4cs7gQOkJjbnV0uzJCuKXz2co
	 fepsV28mfmzFEzcfotn1iwvu+iyCgqNc26DawWV34Jo+g3+KCMquJQJC9GZ7L888yV
	 afox7qJBgIaDQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 1CA43391B056;
	Fri, 11 Dec 2026 16:59:13 +0000 (UTC)
Subject: Re: [GIT PULL] Char/Misc driver fixes for 7.4-rc7
From: pr-tracker-bot@kernel.org
In-Reply-To: <axwZ49m9Mssa_jpr@kroah.com>
References: <axwZ49m9Mssa_jpr@kroah.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <axwZ49m9Mssa_jpr@kroah.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git tags/char-misc-7.4-rc7
X-PR-Tracked-Commit-Id: 75220eba33990c7acf3c66c8035384adedf64bc5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: c283b6cbdd9cc1c8e658d629297abf7a8a309273
Message-Id: <179700835166.812748.13097585130269031678.pr-tracker-bot@kernel.org>
Date: Fri, 11 Dec 2026 16:59:11 +0000
To: Greg KH <gregkh@linuxfoundation.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, linux-kernel@vger.kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Fri, 11 Dec 2026 16:42:27 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git tags/char-misc-7.4-rc7

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/c283b6cbdd9cc1c8e658d629297abf7a8a309273

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
