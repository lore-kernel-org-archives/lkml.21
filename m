Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244627;
	b=IGYZVz7W2KaqC/xOcob9ae7NO0exN/2EfTDmuv2Gl8XuRa0UTLyTqORmJACwLPvd6XIu
	 xRTROiQzJ7rtoB2ETMc26AMIDwoDBZXMWjWz6vS6vJLpM84a9eqAXUJMhWjCWzhVaqR0a
	 UaBgX4cJjwViGz0jRdDfAuj9OYnaQkW89woYpLnSDGGItA9GAS1q4sD/R+WzTKDCE2u8I
	 hM0/GRoPkNXexh4yPOWlJbi9WH3Y/3KfQn8uSPwoVDulCv8mWR34FcDRqRDNt21MYjA4k
	 jt+mQoaqzbu8tDFwdPJoT1oYdvgRMiiht/sY3Ua3qQGFnoUgCR+VJYHrLYMkwV1KXJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244627;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=HepaxzHpJwB5oNSpg4vDAcxDLmwC4IiY4odWda+cXWo=;
	b=vHJF5GvBKDUmWj7bS0f5YKXVxPd/Qt9xW5aoDPUoynynX+dzVMyAnKjcYL4NcoGp9kMH
	 J+uo5YwUG18RotN3TAwlqX/IJOb/jAhXLrIrKp0+59PcjwuP/YXXivfgSSKVujqTCpdE3
	 CYvyMOr7lGkeanoGB6mT+LkVn0/qbGFcXoOVVsv0DpQjk4QYuC6++vhXRktNk3bPFELat
	 26Sc1iokruNvkLCubY/p6q/J39LMApE13xS7KwIwGmY1+43MIw3YtzpESYt0GkodSzYx+
	 FdDQCtfP5CzmDFuhO3CmPczv1DImiQTH7T1SA5arkFLq8yXO1sr8SMHg+6XsFZjMOzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckL8gja0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB80F606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 20:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ckL8gja0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B974E1F00893;
	Wed,  2 Dec 2026 20:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796244626;
	bh=HepaxzHpJwB5oNSpg4vDAcxDLmwC4IiY4odWda+cXWo=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=ckL8gja0ZM5zuxflWCHewA/St4ImlADfmQHizrBYq9SZN1WrmWnA7cLXls1WP2llS
	 1ihjK6wixlXP5Kws/RODk+NwMX9EI+ZmF4ca5akvNaa9vGDhbhFzl/7ve8h3UWzh58
	 gBBHE/PN7Geh6wTOdIPt6yXcIYe95IDqVoh1fF4QHpZ8mk7SIzB5h6CA65AZl9R0ve
	 g/Dlsbui2jAk6Qw3P9RmL6zu7aQv650dV0zJFLnQNK7QEoASAA8X2SGJu7HSqaEKAi
	 pNXXYeK+cbNJyyvPuWBnqL7DDxOBvRR13xBqlr6m9CwLwD7Lipwn+Cj94sT2mJQiaV
	 y+NyGJ7cEe1hA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id AEA663808236;
	Wed,  2 Dec 2026 20:50:26 +0000 (UTC)
Subject: Re: [GIT PULL] uml-fixes-7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261202200544.152873-3-johannes@sipsolutions.net>
References: <20261202200544.152873-3-johannes@sipsolutions.net>
X-PR-Tracked-List-Id: <linux-um.lists.infradead.org>
X-PR-Tracked-Message-Id: <20261202200544.152873-3-johannes@sipsolutions.net>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/uml/linux.git tags/uml-fixes-7.4-rc6
X-PR-Tracked-Commit-Id: 5223181839096ad60d55b98d98497e939247bd0c
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3
Message-Id: <179624462517.2176063.8679686416847809127.pr-tracker-bot@kernel.org>
Date: Wed, 02 Dec 2026 20:50:25 +0000
To: Johannes Berg <johannes@sipsolutions.net>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, linux-um@lists.infradead.org, Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Wed,  2 Dec 2026 12:04:01 -0800:

> https://git.kernel.org/pub/scm/linux/kernel/git/uml/linux.git tags/uml-fixes-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/0810bd27d7bbccb4f579f1fbb1afc98687c4c7c3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
