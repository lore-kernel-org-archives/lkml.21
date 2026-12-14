Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280675;
	b=np+HrYNeMkB1wpNuE1MlzN3LigFeKTOc7vN6bGLkkxZfTy16sN6IP1as7bMiz0V9H4Q/
	 AwLfLWuO7yi6hldkWbiIwP+7+B+2/bnCfEUfqlKmtF6u2dp/3Jt2g6wltk1010lzLFWMD
	 OqhIq06jjizuJIDcbyATdtohl0u5t3LC0ZDfU9Sc23xHPpsl9zDgpEENCvEDExIGHbJY/
	 SbSmehlcEMnmEQnF6L5tUZ5eEdCx/xSygAohclqkhJnvslY6L9fu9eLlqmxFKEhP+i4p7
	 olfO/qpk+9+U6WYnxhbds0ygeYqUitzONyvMztvz/IudlLHTN55WqirczsPaBo1Qszg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280675;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NB/NM+8w3Hj89Tn8mb26M7Jv+iH0gLmWfiXQezPpiKA=;
	b=gbwzGF78pS3cwRQIFTHLV5vve5wMHLpVA/nDi1lbji0Fo987R7cXtSyqgJQb5OMoywYZ
	 TpY0ubZcHh01ZGft1lI4etwJBEpkK24cW4pT6cLn6bws2ceCBkCVtCuYO+7g/O/K6G0D6
	 wupW0YsoB6FVAvFT/47LR8kx8ZLOEHgRB2QezqvrT8uGw5Ej5jHM+mQj5NKGYZN+OxdP8
	 YB0oVDwwHHpHy5Fp/UEelkvt8utmRrJNIIyd158yDRN2E2hcR3aRFKI1dAnPNh5ReI425
	 GaKQsQcqoGZJNGX6PRqOdBKoHNuxxocafg5+++k15o22rRbHgiCD17tpZAbHSibg6Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpUNHwoL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6123E606A33C
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpUNHwoL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30CC61F01565;
	Mon, 14 Dec 2026 20:37:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280675;
	bh=NB/NM+8w3Hj89Tn8mb26M7Jv+iH0gLmWfiXQezPpiKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EpUNHwoLi0E110JdziwzIjALCtKZJUJYcrzlN3sHfG9xr8SSN2Zt0K0+8UtotlfL9
	 8vcV38ucsyE5A5W3Jg9DWw1YaLgFB0T0tq3O1yJDBgAjQhUaGZgL85ktdp8GmzKmmB
	 RawcSouxY0BUd1KeovQ9hsUHEFpg2iMsb5pttdrItXd4AMEw3ql4bhYKX9G+37RqP/
	 L2BNyHioHQ2B/o2FPNcWANcHflJ3+yn1Epx3Jgt0NQdnkfLML8Bvf1mtJ+nP33AgW6
	 yqYetcel/KXmpSjnwQY3tCX43ywf/SZJM5syRS2i1PU72PfIfKFaloAtxOJu4gu0h4
	 VSzRlEOzAZZIQ==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Peter Collingbourne <peter@pcc.me.uk>
Subject: Re: [PATCH 0/8] arm64: Optimize PSTATE.TCO-guarded sections
Date: Mon, 14 Dec 2026 20:37:27 +0000
Message-ID: <179727100452.4167726.3611479214517149330.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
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

On Tue, 08 Dec 2026 15:56:46 +0100, Pierre-Clément Tosi wrote:
> This series is a collection of changes around PSTATE.TCO, aimed to
> increase the runtime performance, simplify generated code, and improve
> readability and maintainability of the MTE support & KASAN integration.
> 
> It is extracted from my previous series [1], which I'll abandon in its
> current state. There are a few more changes (patches 4-5) and [6] was
> split up to simplify the review process:
> 
> [...]

Applied to arm64 (for-next/mm), thanks!

[1/8] arm64: Clear PSTATE.TCO when enabling user MTE
      https://git.kernel.org/arm64/c/09981d35219b
[2/8] arm64: Skip TCO toggle on uaccess with EL1 MTE off
      (no commit info)
[3/8] arm64: Skip redundant TCO clear post-kernel entry
      (no commit info)
[4/8] arm64: Flatten __{get,put}_kernel_nofault()
      (no commit info)
[5/8] arm64: Limit nofault TCO section to single access
      (no commit info)
[6/8] arm64: Check MTE state only once in nofault access
      (no commit info)
[7/8] arm64: Introduce set_pstate_tco() helper macro
      (no commit info)
[8/8] arm64: Move arch_suppress_tag_checks*() to kasan.h
      (no commit info)

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
