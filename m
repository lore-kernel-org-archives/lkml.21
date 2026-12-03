Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321810;
	b=3PhohFDY+ck81X71e/Vn62nWqNnPbnW7H7iEIFTKv/xo3hOhja+KrlerLLlGFq1ZLyyD
	 8F/1Hr8/9X3+IAp38bjKoOOZ0/QzD3lht0WdNO9CNvDEcufQop4kBzOzFZNsihKL1QRqK
	 qWD7bg3n8A5Gl8deq1sEZbdRkTPS7SIDfuMrv4dsrVP7i7O6gKjI75aC/erfMs5Rn/XXn
	 /0P/fe0GYck2ucscudKZP1vrn2GXQwnM61sX/x24d2cjfQqeZg6h/YGjvw3FxR2efOkdb
	 t1E7eFshisEkd1qC8RJVM0cWyZNosTbtDNKcRNqYjeRUX9K9/SlBcd61b0FRw765Brw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321810;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=MrtUvdQcdfe0Mj254sfmyjOZ4cF44VwdqUqgSH7TRF8=;
	b=0kGW3hzsaq3WdRbjAkvndOqheoo/fT6qWU92A7h2jDY+4qrKxSzX1NVVqz6lnTGMsL0O
	 9GMqs8J1vGFHvQhjQmIqldxhDNi0x8ssoryc3ITGSTLXrt9b5eLSmrDhT21VQ1snZY4/C
	 NsxP0b2VKbqDTVgJnRxoHDa00EDzTzPwwSDgUv8JS9TY7NSnWwvanC5S2mUcM0xUjG6SA
	 8FwcdfHPksErR4wEzCaUNLqpsuvLSfOdPb2zoBGLHPXdj35m4EQN+gZfrxRNs6npAKcJj
	 aYT2GWVTCRwPGpuuAEJO39Oagt1L3cQ3qrVnkE9sMrIfvtCndSfNwijUyAV2naimpdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyLBoKjL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20EB7606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AyLBoKjL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23F61F008A0;
	Thu,  3 Dec 2026 18:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321809;
	bh=MrtUvdQcdfe0Mj254sfmyjOZ4cF44VwdqUqgSH7TRF8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=AyLBoKjL90DLo6iWHh2TMXxzJC5hz2Awk8ekv6ugqbVGeYX5yHNBZU7seUWBn7Ai/
	 FFt6TaDhF9YOFzmmOjGLLslkYkMDuBbYE6IM4/0VSTNzkPs8NxWlhx6lazsO/Nh5H3
	 xHSUCPhypYGrCwThXfst07Gya4kjUfhDYeBNNccg8iFC/1menAlo3ZDGoNs2iKi3wO
	 4Yoqm7InZ6/fjbUSbNpT5I/7Wz1wJEKpdbIEOVcLH5+SPeFJEKDMOjw1Tdw3CQL5mj
	 RR5BRnU2erBusL/bbegxZw6V345hVSpFxIKDQx15QDnFRXWSotK3pPIilQ0zZEyjxE
	 eMjrzpy7r6XmQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96AC6380DBFD;
	Thu,  3 Dec 2026 18:16:49 +0000 (UTC)
Subject: Re: [GIT PULL] slab fixes for 7.4-rc6
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261203134945.222052-1-harry@kernel.org>
References: <20261203134945.222052-1-harry@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261203134945.222052-1-harry@kernel.org>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.4-rc6
X-PR-Tracked-Commit-Id: 0983f88e2d6d734dc35cd9ba4f4c3b4082555024
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: b51cf74eaf619ad60b5334d112c12e40eb6eb664
Message-Id: <179632180829.109876.14579175801673692123.pr-tracker-bot@kernel.org>
Date: Thu, 03 Dec 2026 18:16:48 +0000
To: "Harry Yoo (Meta)" <harry@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, kernel-team@meta.com, Vlastimil Babka <vbabka@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, LKML <linux-kernel@vger.kernel.org>, Zhan Xusheng <zhanxusheng@xiaomi.com>, Uladzislau Rezki <urezki@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Thu,  3 Dec 2026 13:49:41 +0000:

> git://git.kernel.org/pub/scm/linux/kernel/git/mm/slab.git tags/slab-for-7.4-rc6

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/b51cf74eaf619ad60b5334d112c12e40eb6eb664

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
