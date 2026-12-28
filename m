Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486347;
	b=Yxxxg/VRqL1tBHzpgRfyzNgVYuc3QRtYatWQ9smFsSviyNHQXhrs7AZ2WcJ0L/e25zsT
	 mndnH7Q1oTmnma2eoI/5oxmnSFTHRDqXhgy2kfUdysGtFoHQDakfaSv4I6z+8MALnF5ee
	 F+PDiBotBOUl8V4flBItrBGJFItw6uvDrAlAovdr5wPlx2IRD8Rnt4yneIssOKYGOmYfh
	 JXlZgEr6RKO1OgMBgT0NxJpoCEN+K8TbpvimtTeTdCx8RZRqZ9qLddppgDRZYEUGyXn7W
	 pz1yCgPq9KE4ufgfBP+yH22jSNWVrGQ2vIERf2/PYi4tRzpzD8TdresKPSOZsWjNZgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486347;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=KmFHS0h+hTaxvWMWsBQCgfIV9GLu8ywwQaWjTAl4zLg=;
	b=0PyPHxKpLRSbB53579Bl4RFp5znOVgLBgal2qAQ+hpQETJ1fX4k1j2h0XP0B3xszB8in
	 THKHqVNom429rOYA8g1H1Qlxa1X4fJxRDtm/yF9bAzaQgVWIS/17f0Tbn4XNoQtPm4svg
	 XDZaXY8LcLfl8fbbHGm14DvNVnebx3k6Hl9Tapot/wBVYwFjI/YkYSiNPiCj5vTpdZ1LR
	 NQw+ptRvy62Xq6PJPcmP2vjEWcIb92fW9M0Dj4lknkToYntYQLfhGFjuRZ19y5ZZLxzny
	 /oRx/ytqNHA2vjTZWZ6zs4wdB7Q3PfV/GifdejZJIPXrLzp9aRAp7o1B0BnLQs6ijVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcPLVYnc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30006606A697
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XcPLVYnc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C86D1F008B5;
	Mon, 28 Dec 2026 19:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486347;
	bh=KmFHS0h+hTaxvWMWsBQCgfIV9GLu8ywwQaWjTAl4zLg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=XcPLVYncwo5kyFgXUPNZcgB6o71vVgDODMdaF7KdNIoJNfhRoFwPGVE4eNOnUsq0c
	 489rwI5z2vxB/hXQv7hV4Wv/UkHUinjvUIgmsif/qOyQMX0x2R0eSs7sCrlsHEtFLs
	 SpJD4hCvlK7OiAAje7QCMQ6GwQAqUaC3dFsU2t/sn7pmjzFQTDr1m18B/a1hT5kbaY
	 5wpZGldFg8bG6zAp7Sp2qeiguRSsoJKRo8bpcvyxUgbIPd46CXp9zjjWIY66dP7bnt
	 tQA+0ZgrT50ZNL106SPbM/EtfuqDydO9JbtX6XhcAb7fly4IVFIoBpEPvjnykM/WbW
	 /jrPtuwWxE3OA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id F3D943931060;
	Mon, 28 Dec 2026 19:32:26 +0000 (UTC)
Subject: Re: [GIT PULL] f2fs for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <azAbL-7gBnrs0lfp@google.com>
References: <azAbL-7gBnrs0lfp@google.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <azAbL-7gBnrs0lfp@google.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs.git tags/f2fs-for-7.5-rc1
X-PR-Tracked-Commit-Id: 7b9e3243d8c3b553e14c283d111f274308f8975a
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 29cdc8230e135a3389a081d86a1a38c7af37b028
Message-Id: <179848634567.1943044.15647637042083787407.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:32:25 +0000
To: Jaegeuk Kim <jaegeuk@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux F2FS Dev Mailing List <linux-f2fs-devel@lists.sourceforge.net>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 26 Dec 2026 19:53:19 +0000:

> git://git.kernel.org/pub/scm/linux/kernel/git/jaegeuk/f2fs.git tags/f2fs-for-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/29cdc8230e135a3389a081d86a1a38c7af37b028

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
