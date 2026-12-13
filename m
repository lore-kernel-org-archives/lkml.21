Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192968;
	b=EUEU0Zk5zWn/Cgrc1k1D6iIAJ/LOeVWrYe099CroNqRHgE8YLL6XCbA+pbKr8k4JVi0v
	 Zs3M/Tuww6n4Bgo9pywZeFBsSN1aG6xFIsy9t3nCJOOtEjRyHPb/7iQ14LXFcVuc9ES8D
	 j5hLN2tUGEtDlAYFbFiYnyzgKRHCwDDXpWTsX7iGOb8DyuaAXFGXBfzj0doi9VzBluMfw
	 QA24dUyoZuibAnovFc4wKV391SbwCazkwNURrrU913Y6pqf/G9e3nYDpYX6i9Wf+2IxPh
	 dRFCSbWl7CK42fCJxY0Vm87vDzJW9HCFNnSYBb+DeE3FK3L+OGJFJO2E6bXaAQMlOKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QQNweqtEZmm4CLt62zYIfLKQc1KwlApGJm6eozyuO5U=;
	b=utdoF3rX4vbc3XuI+ar4E86/1Om5ouJdwNfWT79GJ++EGADdpEgUb9xP4MQKkZm7v50p
	 QUec3B+bUPAlf7TTLPh8apwNed0cv8/tPXsR45s7Zyfd8UiJFUaDrKuLOytTfJ4lkrQ2a
	 S55jW3UUIWCruJmBBUtruXODEY+kQQdyWfVqkD99Udaf5HvYVExSfkZSmjBfaEuvmRibN
	 QbST7/u7ZPHYkRc+40mhZGATjJdJqXQwUCb074eacsQ/0BYizoazHHVpE1qEP+fPWItbY
	 sIBThk1AgY9K7fjHfn8b6IU+tGZ7gp4okxRl641qTlLyHlM8bgCqunYkHad/ZryQTLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCppkmcW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE75B606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:16:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JCppkmcW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C5B1F00936;
	Sun, 13 Dec 2026 20:16:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797192968;
	bh=QQNweqtEZmm4CLt62zYIfLKQc1KwlApGJm6eozyuO5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JCppkmcW4JNxGSLcppuu7kVqA7paQanaNa8+bMkmvCVMdT+xoC+EurPjacCx5/uKm
	 qLe3ue3cgJGWBg++JhyicpY5CzMIcrkfc2WqQ5d8CBs+WL+L4wwR73ugmBCynBVFsy
	 ZV2KBtGZIxb+DqmmdIvmB0KQGyocnJSGFJE3BxFR4KCEH4f59BDgY2Zf3KNtNmsdlc
	 ibysQOQjN5yYNkE96smFcPsif9FZz+yu1uDtUCm/nwq5WD1dudHsCJ1q1w5iZcCaey
	 ncqK1o57Iaa+fzQ/f1ub5qY9xq5YbXO0yXXGA9lfSNxW2AKFP/gepxGpwda8HYIgxq
	 JH+TQriSjt9Lw==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	catalin.marinas@arm.com,
	Anshuman Khandual <anshuman.khandual@arm.com>
Cc: mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Daniel Cashman <dcashman@google.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH V2] arm64/mm: Limit ARCH_MMAP_RND_BITS_MAX to 23 for 42-bit VA
Date: Sun, 13 Dec 2026 20:15:28 +0000
Message-ID: <179717708881.1304689.16949579740498821694.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201034834.700673-1-anshuman.khandual@arm.com>
References: <20261201034834.700673-1-anshuman.khandual@arm.com>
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

On Tue, 01 Dec 2026 09:18:34 +0530, Anshuman Khandual wrote:
> Reduce ARCH_MMAP_RND_BITS_MAX from 27 to 23 for 42-bit VA configuration on
> 64K base page size, which ensures randomization range remains within total
> available user space.
> 
> It follows (ARCH_MMAP_RND_BITS_MAX = VA_BITS - PAGE_SHIFT - 3), established
> via the commit 8f0d3aa9de57 ("arm64: mm: support ARCH_MMAP_RND_BITS") which
> got changed later in commit 51ecb29f7a65 ("arm64/mm: Define PTDESC_ORDER"),
> rather erroneously. Revert back to that earlier comment but using the macro
> PTDESC_ORDER instead.
> 
> [...]

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64/mm: Limit ARCH_MMAP_RND_BITS_MAX to 23 for 42-bit VA
      https://git.kernel.org/arm64/c/50d2da764041

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
