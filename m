Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897205;
	b=CT3SwBdqsqRtbuWi+iVaOS4rxj1IQMu8B5jkD6/3EvVQJSlZcdf7+G3C4H01fEQhjMQo
	 6ZOD0aiQAz13GLwWBu5wLIg1JEjePfaxJ9eW4Krm3tMwxOe3/t/G7w2tDk4Gf7DOxdIr6
	 xPnv/mFyfVDx/CPSjk4EAMf8lXIAAD6RfaGeaxKwtWSu5ybgAQCrkDUNJ5c9rUsicCdEj
	 XAFgCObpPUeMWq4u3YQPGeaugAaUAAoVcbUcvJOKADeZBxtF+ryIHj/3x2Z2SXuILiMQ9
	 kOU0AD3Ar+hM2qEBY8w3hnZ4n1rlv9/oog0LmAtB2vcTu7u27l3X+FC5RSbqZVY0CUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897205;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=cUanq5+IEZSPbbEbwoQQCeG/p2xTNjX4z9AGB565kNA=;
	b=bEd2uIq3yIDVmnpya6iUAkq29yAwaLfD2L2934tg97EXiMUNuGbGBphOMcsU0MR98+0k
	 A3bJKSy33QMYTtMIiNBEE1UxFudZzBg6KFLXTRGupkIhBp1CbmqHOWAg2c0MYZZcGbU/1
	 X25ZcJIA39ZAB3Oc7Qsku/LzJrYJv151tBhtG8S8tLQlrqfFKeczInQcXW1r4P4cFJh4C
	 8QtUZiC9cMglxdB0+ODM44ig5QuQzzrjZc8O+Nimsd6g2XrmoIBTVYfen9XWbtonzrSfy
	 qmNZTLkv8l87CdHX4ZQqRzXgJjHZq7XIToplYkfnZAzqVsA4ZngAkTmx+HRGipeq9ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UARaUHhy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F945606A339
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 23:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UARaUHhy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BCEF1F000DA;
	Mon, 21 Dec 2026 23:53:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897205;
	bh=cUanq5+IEZSPbbEbwoQQCeG/p2xTNjX4z9AGB565kNA=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=UARaUHhyUXKdYop0IvcGpsG3lSs5zELVc1SNgNt5tWccU5hsHYfUzZS9onyjG4WdP
	 Yc1i4AetxnlqHPVulIgKDm9qZVCJ2+HrLZ2xwbaK0csUgZbgf+fFjY3L3W2zYGr2+M
	 7PvZ9VsmrWTkpTZXmBoN/++64q3QjWff78LoESTsIYvCmcyk3kGpyeFInS6/GNXOuz
	 Qz05O2p85aiE2ARAEurD0c6cY+4vcMk99CCdnxQoCHCkSN0oy+dc5URXdnFO3b1Kwr
	 pvNByFDsV80w2EMA5PCBmvbpBX7LV59GTUEWBQoGUiVW4K2EqvsneyBIQ0yy/7Rm4A
	 Lw5ZMdG1v3/yw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB693808236;
	Mon, 21 Dec 2026 23:53:25 +0000 (UTC)
Subject: Re: [GIT PULL] xen: branch for v7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219145105.3438058-1-jgross@suse.com>
References: <20261219145105.3438058-1-jgross@suse.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219145105.3438058-1-jgross@suse.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip.git for-linus-7.5a-rc1-tag
X-PR-Tracked-Commit-Id: ba922dcedc28239b45e2beee85c31744064a52f5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 4b56e93cdae346b0c56dcfa698bd285bc0102b4b
Message-Id: <179789720447.470419.5981062933033495034.pr-tracker-bot@kernel.org>
Date: Mon, 21 Dec 2026 23:53:24 +0000
To: Juergen Gross <jgross@suse.com>
Cc: torvalds@linux-foundation.org, linux-kernel@vger.kernel.org, xen-devel@lists.xenproject.org, sstabellini@kernel.org
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 15:51:05 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/xen/tip.git for-linus-7.5a-rc1-tag

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/4b56e93cdae346b0c56dcfa698bd285bc0102b4b

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
