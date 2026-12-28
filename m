Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486358;
	b=UcgMyQpLjD1BP7rTfvB6yLh1RbfyOncXP6Vu5AYlTRDJbFlKL+EKJI4pgVc0xaD0iUof
	 +iE0j0NHAGNS75+hlDhYcEBkYm6bWEGuWeHG6Z0n+qK33JUJfg1cJofYGPMR9kAVBlzoP
	 qp2kGkUgL/dIc4hgpxbisDblyBJeY5f81UPcaTUnUsMPQ3AyJLjHzGJBtqWfrM0jy4ulG
	 yEVXBpVMH5M+9OLgwcmqeCtuC762QUnIx0vtkmRJ76btx1HuFVQHL//eyHsSJ0GMEhAb3
	 63D2AmEa/XI+48rBhgU4ujgOaytycYAF9df6xZWHuTrYhdHEe7grvq/keyqkcIKJkWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486358;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=0Lcrbbjy4txTA/Fi8c2ESyTtGOQOaYKBof+sckVQrHE=;
	b=W5DM0hkf6e5tKqI572iUohmx561SpvV85b8cVDINf1f6luaNopYZ//nC05M8XwVcZmG3
	 v00kZgVb2NjVAp8gnccplmxbt3NsC7TZRe+bS+boB6R59aNKGRSJ4iYdVRzOcOES40eh7
	 SxJbR7E4vxUda5dk2FRkx7R9C+GiGZp0Go3iL2oKckgb6X9OwiZo2JQpM17sWQ8DmI/0d
	 o364lQ4HHvi9CvdiMCoecp6gNblQyXRTX1KUNRL9PYnrg6uRGvi03BdgoW0AX7nrUf4Mj
	 FiOd8jqnl4bfbSpyEwQ5m2YaHq8oO6eH0SSu2IPis7oUq7S0Z/C71vCJ8RAZHTpQQEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMX1oIqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D64606A6BD
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMX1oIqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0F1C1F000D9;
	Mon, 28 Dec 2026 19:32:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486357;
	bh=0Lcrbbjy4txTA/Fi8c2ESyTtGOQOaYKBof+sckVQrHE=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=MMX1oIqIjQpvJSvqJaf4We5SwLaN8STaSGqxmnQDXuqqcLXrnMAw7MOluWccEkBjN
	 E/72wYuutcDHrJvsJjZpVkvPI4a/LZjRQQHcOGApk9ITJa2duQpn80vB/sM4RQLCSk
	 jEuLayonI39q/CIdMBV05X0S/tRLhmIZhZf92fxxwgN+H5xjEqd8H8VYy/fTXj+her
	 vMd9mvbFqDvRQquLdgc9R7AHh42ZaVaNFAgTv01scdOhKUNE5ro0MsHoZlDqGMLmpX
	 eXXQEwZWU53uWArOFGxJk77+F/sEOZOfF/fNdaV1JN/P8aJHVN2MJS59VzvBt/FcEr
	 Hv0VKpB0C3bVw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id C845C3931061;
	Mon, 28 Dec 2026 19:32:37 +0000 (UTC)
Subject: Re: [GIT PULL] Char/Misc/IIO driver changes for 7.5-rc1
From: pr-tracker-bot@kernel.org
In-Reply-To: <azJhO2yF7pV5nz-l@kroah.com>
References: <azJhO2yF7pV5nz-l@kroah.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <azJhO2yF7pV5nz-l@kroah.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git tags/char-misc-7.5-rc1
X-PR-Tracked-Commit-Id: 56eb0eec6fcfae309096f144903b85a7923352bd
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 9308e13ca6c9c3dd7ca9e566f8fc613bf2200032
Message-Id: <179848635666.1943044.6839795829000445617.pr-tracker-bot@kernel.org>
Date: Mon, 28 Dec 2026 19:32:36 +0000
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

The pull request you sent on Mon, 28 Dec 2026 14:16:43 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/char-misc.git tags/char-misc-7.5-rc1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/9308e13ca6c9c3dd7ca9e566f8fc613bf2200032

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
