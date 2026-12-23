Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064263;
	b=iQSVSA3KW/c/jxu3JlSFT/jm2Od0QQoQVtUKgKMyS9Biq3X885DZKyWcHWRgHJvyyu5U
	 +hBXYDL9u4KFghJMWYUKj/Eu4A205/GeMg8OwISqwWcx1iCeBstUMW9+5RBPcrOcvLobv
	 yZFy/ZwrIrcXffYXFaJQMaXkn+q514sMoQInq1E69Vqj97tR/cHULGAaZEGXo0A3IiaXp
	 7HS3gKO/VDftZR6OEzna/k9G1LyCydiMBymp1cL/jk2ItMF3gv6/oP433BoqMPYm48UIY
	 LzwebdzEIRgbCPmzZYDzmNTYf2Lw4sjeWGXbg+ToWkwItmFs/EPRvFczmirZp0Ukg4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064263;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=9bD5ryn4W8j7xRO3gvJArj5mBlO3IANyj9BwGEsqi1U=;
	b=o7F+Z7VLUCUDe5sikJGDZYRMTe9pSoHZkacJojv2m1WVc/3x/dZclIeCo717ezALa7Mg
	 xzOBdVNxIz0E09RMuH1/n3tzF59jmBOCVOZbkPzHvnG/jFGIeCWARxhs14xd3xU1e0s5G
	 mebL2ySB7EBT+hYOAp6mNSZrIRG0X2G5OjYGVksefsZJ5TKzUnw6fipUR/KO7MHdatdR2
	 lF9NEey3HbtdziXJdZrB2XsCJO5zNj9zyHQUvO4Zv0UTsWc7WBi7T8xK6XEWvsQc3Gcok
	 Q4asCBj/V5lwSqDUmGjD2LmWmVORW8csWpicfIBxID2ORmVO5lxgcM63U8GKWgao/0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="L7LC20/Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F528606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 22:17:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7LC20/Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CCB51F000DA;
	Wed, 23 Dec 2026 22:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798064263;
	bh=9bD5ryn4W8j7xRO3gvJArj5mBlO3IANyj9BwGEsqi1U=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=L7LC20/YSS2HmYsU1as7dN1x1Wt2GGaWK6ejyn/Dtkzrk0Bhtu+qjxmAIlJY1EoxK
	 6y0IQ+r33H4NF6GQ4B54rD+Od741JBK8mi8H9+qQVwqa6S8E+XDjaaxq+k8K492LLe
	 1NAKDVyVlJuK3S6JT+g6mEMVBsfNNOfhdU0ZUVSgw9Nn63fKoUs8WFg2XP/AhHtL2t
	 nSroCP14NmFEu9k4j4w/msMjvJ73rVI7kD27pub5ssLW9Un1KX1nu0he4ZE3/IZ343
	 /p/eBd0fh17A37EmMY5iyO169EwlU/aeNsVtH0A+2dj/mFGeT9vwjBiMlzG8elw/9/
	 BNHAMRzS3z0Sw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32ABB3808236;
	Wed, 23 Dec 2026 22:17:43 +0000 (UTC)
Subject: Re: [GIT PULL] tracing user-events: Updates for v7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261221124758.6f7a8107@gandalf.local.home>
References: <20261221124758.6f7a8107@gandalf.local.home>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261221124758.6f7a8107@gandalf.local.home>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-user-events-v7.5
X-PR-Tracked-Commit-Id: 05013ed26d926b7950fd44d06d1e0431891069e5
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 896ac38c09cc89d110f9a342561b9e7edf965e65
Message-Id: <179806426190.2001529.13246227999098546630.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 22:17:41 +0000
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, LKML <linux-kernel@vger.kernel.org>, Beau Belgrave <beaub@linux.microsoft.com>, Danish Khateeb <danishkhateeb03@gmail.com>, Jeff Barnes <jeffbarnes@linux.microsoft.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Mon, 21 Dec 2026 12:47:58 -0500:

> git://git.kernel.org/pub/scm/linux/kernel/git/trace/linux-trace.git trace-user-events-v7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/896ac38c09cc89d110f9a342561b9e7edf965e65

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
