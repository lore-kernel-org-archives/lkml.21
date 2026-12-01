Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127869;
	b=K1g9JtxHVGvOHMjf9piuNKo2hDK1dtZ2188FeQODu0WaBk4SP0WTT556J4Xb9kVvalLG
	 tkKDbF0Q7gR0ZPQ1f81pFP4R/fTOjB5MTOmbuZ3vkE7oq5tBNqOE5gKqZO4+VXvmfnXLn
	 jz1JHGQ9qWqS2uXCQGeCRwUdx6A1V2AmOVAYz5gz7WntjvKDTlFNYIZCmN3MLtGZqrmYb
	 hJt3pwJ8LK4lRSwIcOIqWvmbJcREYXxGsW4571OffUgLA688WB73/awJ/4Hvg2NGTxMLB
	 khEalFolUW8fcEUVLVnBKYBnocqmtAu8Xb9I1YIMrCzABlFCK6lrHIZqLHq5kfo3ZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=93kgkvF0TgGgwrqT53fw5ErVtX35FvtX6b81QMxXWiU=;
	b=Q4/BqxZHb4hQ6/A/21lxD288+PKqZuSdThrXg9jrJxVgOv+kWLw+iNtP6iROY3XkpFf8
	 HPxw3p0A5OOauI6kHZJQndRYFEut3WgGr6U5dQnLsZXTX2KZUY0UNkHtOVYMNwn3A+jkM
	 dxar9hG6d5VPF1TYuiLXoY4csYMjzhF94JuMbxCYlcpQSnexCNPrF+1UscaEE5agWodI/
	 4WQ4jChQaEJ5TgM+x3mG/v6U0T3cYYC9etU2RPWWT+KyvEdSOQoLHi+riOn5hLXaocLor
	 8v0+jYV3vj41fzxpYcKJTtOVsg52QA4fCzp4TMR1mqZzdC1/3iwcsYT9zdnyo2QnEaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoCmFlVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A659606A32C
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 12:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IoCmFlVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AD3E1F00A02;
	Tue,  1 Dec 2026 12:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127868;
	bh=93kgkvF0TgGgwrqT53fw5ErVtX35FvtX6b81QMxXWiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IoCmFlVlDk11hH4anCCN9Geo0hLomYgN7AGGzUt9AzBCnhfJSYgkeEZmW2fOp1ErG
	 qYPhsXzJPzkKpVAohcSf9b4RtfoHql2OmJoUG3UcXY87Niw2v86RVZrBAOCTIcYIh2
	 2JNhrT0LcMDVXvjIeXGJxYUcYVIPJnhhy4SmSgwnjvfcgP396WITxrH/N0UOFqbEhS
	 qHWW2nkHyfheWDMzYCb3IFmf673JGtv7hQQed88JbjiNUi9HtE7RrCp08wtRa85ZAk
	 SYcj7nS35v8g6PsteG35OnKhBhyVwq6tczwW8aV2fFI/ki5/iHEjVOWPCuHN8URda7
	 dYQJ9h4iHA/Kg==
From: Will Deacon <will@kernel.org>
To: Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clocksource/drivers/arm_arch_timer: Make the read_sched_clock_is_arch_counter() stub inline
Date: Tue,  1 Dec 2026 12:24:20 +0000
Message-ID: <179612660184.2133296.4585279591883425707.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130012925.921019-1-sashal@kernel.org>
References: <20261130012925.921019-1-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Sun, 29 Nov 2026 20:29:25 -0500, Sasha Levin wrote:
> The !CONFIG_ARM_ARCH_TIMER stub of read_sched_clock_is_arch_counter() is
> a plain static function in a header. A file that includes
> <clocksource/arm_arch_timer.h> without the arch timer enabled and does
> not call it gets an unused function, which breaks x86_64 allmodconfig
> (COMPILE_TEST builds of rpmh-rsc.c and qcom_stats.c with CONFIG_WERROR):
> 
>   In file included from drivers/soc/qcom/rpmh-rsc.c:30:
>   include/clocksource/arm_arch_timer.h:113:13: error: 'read_sched_clock_is_arch_counter' defined but not used [-Werror=unused-function]
> 
> [...]

Applied to arm64 (for-next/perf), thanks!

[1/1] clocksource/drivers/arm_arch_timer: Make the read_sched_clock_is_arch_counter() stub inline
      https://git.kernel.org/arm64/c/f7d880a40325

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
