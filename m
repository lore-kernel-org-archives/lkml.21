Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992289;
	b=v91hdomYqEABfUInEgA0odv25cXe9EUxffZJYW9ZuOk2ZmX/2B6pwTaIVUFvmN+iK4tZ
	 46sw7MbUyJS+MtS4pkSCxM8lWsfxWYIsEbK7xIhs7YQwtYczWUobofCSWcx9MM8wl+gS5
	 /keItezsqWQz62QKY+EsRuMv8eZE1b3BCKVUWzChtJoIOrykCtnnqZnco4KzD+ZFec6Ml
	 aTvFSm5M6nUj59E9/4YtiTlC7sGtSTUpMTYZ0dfDW4ymgI42S9WH/DgTr0IjuakvL/lO7
	 AwoOCB6fHW4rK7e6I6VujeIwD2VC7f+xYnjhtt/NfobXRtq7+j5+XFllJYTNs3gNfuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992289;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=+Wkml7xCYZWOlwJwtijlun4mKhxpFNcYai+twSNe3P4=;
	b=FvE2g/lnrnGAfes3uGnOxccCOCfeK7CrHx6jyLVQoXezx36WMCwqgQxb+NWViIcVJAgm
	 xO2/yrUj2mpIoBgLNqKTZRctTAXgNxp61UKgVgFDaJvt28P2qd7AAWyUXQQ+AVHdAbT2M
	 5voOtkiOVZplEwEotQeOR/psR6hGsn+RlCQaUI0Ht2XJl26jHOZTUEsOUli2QIQDCdbH6
	 8FX/hTAlVSSeOx4e8Lu7cnXT1l+n0b9osvxdVfFQO69ZCsHQiIxG9kNyO0N9zQNUqEEr7
	 V3fYV1Cm3zWvyuTGs0HOjLMkXluLL5kav05wld9IVTItV1QgwkGktRwas9tWtjes5AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHZdrZWc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5EF606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 12:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHZdrZWc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF121F0092B;
	Fri, 11 Dec 2026 12:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992288;
	bh=+Wkml7xCYZWOlwJwtijlun4mKhxpFNcYai+twSNe3P4=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=QHZdrZWcr7NYA2rAl6N7IQU7oyfVncczp8FBwWCJGj/+CEQTvYTG4MoyIztl2eKUF
	 SRFfRo0z0ZJcdMfYKO9wjHJPDroE/Rx/fkUpp8ObB8NgswAeQ2rYyTa3DtNsF7nR29
	 8B0I7dD1c6cQ/HRItIa4zmRr7wVH/BYS7dLT2YYEc5Xq2Y/jPU3oe9dHFMH9U8UzuS
	 qDL/PocK8yqYU/ofn1iF/LU6EKk4Nt2qCSe29pdeXuJZI66d4tpc3PyK+XT2JjjJl8
	 xbckbAJ2UOLS4l/Qdrc6NpJXGHm7PRnQCb5wfdYMJMXzjhtEs6VFQpZPrOkr6f0dGZ
	 JUDmedYpvr1Ug==
From: Christian Brauner <brauner@kernel.org>
To: Oleg Nesterov <oleg@redhat.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Bradley Morgan <bradley.morgan@linux.dev>
Cc: Thomas Gleixner <tglx@kernel.org>, 
 Andrea Calabrese <andrea.calabrese@amarulasolutions.com>, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201203145.299191-1-bradley.morgan@linux.dev>
References: <20261201203145.299191-1-bradley.morgan@linux.dev>
Subject: Re: [PATCH] signal: simplify next_signal()
Message-Id: <20261211-gelingen-ankaufen-logbuch-9ef449e68d86@brauner>
Date: Fri, 11 Dec 2026 13:31:25 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-79e7b

On Tue, 01 Dec 2026 20:31:45 +0000, Bradley Morgan wrote:
> Well, next_signal() has a switch over _NSIG_WORDS that special cases
> the 1 and 2 word signal sets, but the generic loop already handles
> both of them. The 2 word case is just the first iteration, and for 1
> word the loop never runs at all, so none of that is needed.
> 
> _NSIG_WORDS is a compile time constant, so the compiler unrolls the
> loop anyway and the switch is just duplicate code. Same thing commit
> b7a8d7589a632 ("kernel: refactor: shorten has_pending_signals")
> removed.
> 
> [...]

Applied to the kernel-7.5.misc branch of the vfs/vfs.git tree.
Patches in the kernel-7.5.misc branch should appear in linux-next soon.

Please report any outstanding bugs that were missed during review in a
new review to the original patch series allowing us to drop it.

It's encouraged to provide Acked-bys and Reviewed-bys even though the
patch has now been applied. If possible patch trailers will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. If in doubt, please check the listed branch.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git
branch: kernel-7.5.misc

[1/1] signal: simplify next_signal()
      https://git.kernel.org/vfs/vfs/c/945c7f1a1a09

