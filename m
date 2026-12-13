Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168207;
	b=ChMotletPKoRPZPZfyrn1BRilZpUtMOOw3bhn8NXY/w5CEzt4aNzlYFvlKxUwgVP6Ytd
	 bKK2xL/y7iaYRIQwtByaBTyMFGOk/k1OlkNaGvUPlRROQMlpE+D5SHZcE0Ap9U6Szg662
	 J+wu5Vqh3DZ75xIVomP+ZWTBbj1ZI/x0dTP2gY0VzASyJErIiVul5ZGp4nuncME41lReA
	 yp36tiXz7X8zB9HsEq44MmkUQqcfHCTQR7H6Pp5PQtyMbumUIK2NNHK/1RZDkomWzOrVA
	 g9+qtx52ISv8q8kPTlGqSNy6alnJ80XEFnn8kiLxhHv72Z3inzguznicKBnDWsiq07g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168207;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=moy80Buw9tFmFfm80TmIh4hCfydDMyj2wqj32S+NB+o=;
	b=1ebDvHHqx8HYZLwsfs5BVZSbwXkmGmUD3swVJOBc51Z2/2QO6WqrZe+qcItK1phF5Si1
	 1XMcZv+z1KXy69aOJJ3v3JOu9YKzrPqkWEPacM+5MJwyZFTTK97bbowo5sU4cidMNhtg9
	 /FgEwLfYHH9RV9yJ/cvZO447apCVQTG3s5aQ32boLfPRsz50Dh97+wB3gLvkR8D1Hsdxq
	 vVp8cUGxQYkI6hk4Givje4pfa+mQuFkwLaafH9XMeFYcNRsm98uYG2DULZV/Ve2eqreMg
	 CALjTUYU8jdGyZX71wSUXBkBiPCrDtjJoTThz7+zs9uKVv0lFNWFVuG2iFVAbFayxOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5KiiXEz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9D6606A327;
	Sun, 13 Dec 2026 13:23:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D5KiiXEz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514D61F01569;
	Sun, 13 Dec 2026 13:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168207;
	bh=moy80Buw9tFmFfm80TmIh4hCfydDMyj2wqj32S+NB+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D5KiiXEzlGJEECpcelzEzGcCHMgDvbH9pxvjBpc5QeqwhTsBNJrCXEfo/jPVoAUMQ
	 i8MT9ha0wIbvtIcMtfkxcMAKBbOmQE2t5Q3w5v+BDQ4umjmsUG1bu/DESKQjEEZZq5
	 VkwgKPkIiaDpOPiuA158r5a8C7wwIDKqrDYpDeXDyU4h9pbjPyrhdDHMbHIwo72BrU
	 luPHTwCbeKTipPffYe3S15aG0d/iOHDSH7Xt4nwUwVBuRoUiXg/CXrdYB6eCkbaaAj
	 NXuvSq9Fkq6fc5iS/BjxE36/4bEl9u24m/bgBg24inh44eUdhbdH1XVsuEE8rmwb4z
	 bokHsGwLhecaQ==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Kevin Brodsky <kevin.brodsky@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Add boot requirements for POE + cleanup booting.rst
Date: Sun, 13 Dec 2026 13:22:41 +0000
Message-ID: <179711367092.3165855.16463983729509982399.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119-poe_booting_rst-v1-0-bbae0ab68498@arm.com>
References: <20261119-poe_booting_rst-v1-0-bbae0ab68498@arm.com>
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

On Thu, 19 Nov 2026 18:02:41 +0000, Kevin Brodsky wrote:
> Mark Brown pointed out [1] that my series enabling POE at EL1 does
> not update booting.rst. Turns out, we don't even have the
> requirements for using POE at EL0 in booting.rst - let's fix that.
> 
> While looking at booting.rst, I realised the formatting was broken
> in many places. Patch 1 attempts to fix that, while patch 2 actually
> adds POE boot requirements.
> 
> [...]

Applied to arm64 (for-next/docs), thanks!

[1/2] docs: arm64: Fix RST formatting in booting.rst
      https://git.kernel.org/arm64/c/ae3150801945
[2/2] docs: arm64: Document booting requirements for POE at EL0
      https://git.kernel.org/arm64/c/0380e1119860

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
