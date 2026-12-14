Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280688;
	b=OG/kgiLgiBpyB0BdLiYAhkKuS4dTJydIYqhx11Qkr8DM5kf3ucBQzJLBUtoylQrt7qFE
	 hxkzMsXwdmpAqmJ2zZGwxDV2nUuM45jbvF2J7dwvVoYGiv4glYFiykck84i7iSIwYkUsi
	 rpRtCv3U91v2Mx4Ghts0+7Lo0sxyC4likDBwcOTSpY1hDPcSvqI/U9yEuYHaZE6HgXkZb
	 z/oidwtgEVaeaQMbXlcQRHEQ4krhbQYe40mlmv+1frAYAH4cXTEvQON8/PO3sc5T4z4fQ
	 qjjLQPIsT/K2oZhhl+JIALkv6jnkARfauQgOj0j2RkWhenK7piv3J13um0bneS6/rJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZsbYxaE2AoB+5ktylgxa0x3qrj8db6i9MR5sWmPfyXg=;
	b=gBzjVEFZ+mm/JM/zBz6/Gt45G/6GhTWzSU/JbgzrulwHk7gRRa4uova5Ulz9OHfT8DbR
	 MUDEpsyMUCCJgX9avjVCgUC9RG4vLlx+IWLEaVXvTP4XiY5SP4BNW6aQDQhYKZIm3N0bh
	 WFz3Qy+e7WZhofNBmKo01rep0N3deHxD2n0LquhsvabElJ6HsTupkFKvJDRKkD2xa30Yl
	 Wf+sbtF+qQAs+GbL+MXa8NaiO7BZHptgI8ykm4GFRSHwU93ch8XwMqvjzoCPwfAkAP3jy
	 Kv0SmMEI2Wt5/WMZsPScZC9Qy2PSXBGJnuXy5BRafGzYwQ96v1bk0PTQLGJ3nkB/lhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBQ6B+sF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4602606A337
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 20:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PBQ6B+sF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85E71F01565;
	Mon, 14 Dec 2026 20:38:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280687;
	bh=ZsbYxaE2AoB+5ktylgxa0x3qrj8db6i9MR5sWmPfyXg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PBQ6B+sFxuP2pl2QmRFtBRf/W6tAogBgq+2yrPrkrHODDaPLACLX2isMvEZKpMJrO
	 XiErUEPJw6ssTZ8HzRggX7UqfT3x8uQawipLikaiT4x5qv8bGkcpL+kAQdK1PhcfjO
	 EGEvNpXHXHqMqds9gACtD1IhzOG7dI0k4j2Dl1yIszP3jHPnBjZlkUSGxQrwPnwbF3
	 zOHI9mdDQ+X6XsIDhU8fKTEYi99kBVhj0KtrAFV7G12rP9lpaysYHVK9DWbDtQ4exw
	 TRsk2x+eNYRpp79pJeUoibCmkrrlLCmA0qT0qcHJ5HdZOopKVUMn9g12J0U1P4Tbvr
	 UcNqS0y1ZEy7w==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Linu Cherian <linu.cherian@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/3] BBML3 cleanups and additions
Date: Mon, 14 Dec 2026 20:37:30 +0000
Message-ID: <179727143516.4173772.17849369110287441922.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127151157.406111-1-ryan.roberts@arm.com>
References: <20261127151157.406111-1-ryan.roberts@arm.com>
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

On Fri, 27 Nov 2026 15:11:53 +0000, Ryan Roberts wrote:
> This series updates the BBML3 allow list following a review of Arm CPU errata
> and implementation support. Add a comment to track why 13 CPUs are not in the
> BBML3 allow list, and enable BBML3 for Cortex-A320, A520 and A720.
> 
> Applies on top of v7.4-rc4.
> 
> 
> [...]

Applied to arm64 (for-next/stragglers), thanks!

[1/3] arm64: cputype: Add Cortex-A320 definitions
      https://git.kernel.org/arm64/c/7106131320d6
[2/3] arm64: cpufeature: Document BBML3 exclusions
      https://git.kernel.org/arm64/c/35c93d6e9c08
[3/3] arm64: cpufeature: Enable BBML3 on Cortex-A320, A520 and A720
      https://git.kernel.org/arm64/c/9f25400f93d7

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
