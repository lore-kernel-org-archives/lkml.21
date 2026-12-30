Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593681;
	b=a8wY1qA8Cjxm/8Y0s3V8ej4tCM+8B0bH7f/2AKO5/evP6vTOc6xrDoJdKMulgAA6jrIW
	 K5n7PwQR7S94DuoGYdoe+w1QzBMSXYOB52Vs3uesSFhFLAz1oggc0y8RXWs7Kb/yxnj03
	 QiwX4UbS76/FmhphLa1tzb0TH1hTKHTXZC4qhGc5+jjB3+sHNumVxZVRea8uTk2rve7Ov
	 8HF/+5v/SM17Kd+h4AxaHWc6tO0futlmYB5fDKEenjviYHXsBoeOrNJnu9lrD0qbO/O7M
	 TM6/cJbt0NUmtFA8lsjEhPv2ZFnJkh5dpTU7kYg+tINhmDfo+mYOULjk1yIJiKRmOog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593681;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=4d93nW/YJg9ri9vg7nwqir5kFQD4nmPbYyA3Oz1lmOg=;
	b=Dc2HaAvqaDuCvS/gkxsb0QmmTS9HD94OWrxEFXP1UoJgJIVVvhCo1ZAIwO0Qhh9zU0KV
	 x4cKkayW7M4ytfYev6HtagbMDr/sxoYxYGTSQQ75TW2h+o0VqJmWsDZCLBRVNHlSjiOVS
	 D67AJqb/hVIfKLY1ofD9XfW5c6fg03318WjtZyZLIyC5gvIJif40Ip8yrqNVqBLTdMnAK
	 SGUvpbmOBvRcqcPK8wxlFy5eEFepAYqDVXXXENLj02fJl60I7kumwXFTRcg/F0mgmcBs2
	 y7EIeHpkC2BoQh7yAZkBVp1i6f6V/eNji7gdA87TBG2PWaw9R0rS4z8ar/FanhrJdAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvgMdC3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B70F606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 01:21:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QvgMdC3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4863A1F000D9;
	Wed, 30 Dec 2026 01:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593681;
	bh=4d93nW/YJg9ri9vg7nwqir5kFQD4nmPbYyA3Oz1lmOg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=QvgMdC3IgCTXTlPD5O2buPM1hZMQv9FlIsoGJ81dBj+B4p77/N7ZkdgFIZADsYu8h
	 TOnCcAfrHJHZyKoO5HwFkQNxjYNrOq7pZJ/DTIlabM8G1k18edpT61Dn0FISHtQ4hA
	 dTVv8KcNRVzC+kDk3ZCf9GDEsJa25DRTSV51qWcvbnSdseNiLuXzmJkFPTQfZwTXyQ
	 7iZgbKpQJcdxhyosgALM9oXQkT0abFUYtVnPABJZ6YK9kqze4aiUHCNxlCLpdL3Jus
	 iAvUS8t+0JUmfRPzMaHrOIlITJcVv+nLQn1L+ZfqjRODLYoc1YzZ6Oj5/yuIvtt5RR
	 pQXgHjHe2CjGQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 3D8AC380820F;
	Wed, 30 Dec 2026 01:21:21 +0000 (UTC)
Subject: Re: [GIT PULL]: Soundwire subsystem updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <azOBdQROmpvtWhfO@parshuram>
References: <azOBdQROmpvtWhfO@parshuram>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <azOBdQROmpvtWhfO@parshuram>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/soundwire.git tags/soundwire-7.5-rc1
X-PR-Tracked-Commit-Id: ecf6182f815ea328d89d31a0c918b0f0165bf6f5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: a0bbc65addc2bb60ac75c5b179c638b60c026c43
Message-Id: <179859367975.3146953.7596365916690706928.pr-tracker-bot@kernel.org>
Date: Wed, 30 Dec 2026 01:21:19 +0000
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

The pull request you sent on Tue, 29 Dec 2026 15:16:29 +0530:

> git://git.kernel.org/pub/scm/linux/kernel/git/vkoul/soundwire.git tags/soundwire-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/a0bbc65addc2bb60ac75c5b179c638b60c026c43

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
