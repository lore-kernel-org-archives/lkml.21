Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193028;
	b=NKFOMnw75lLEAc9bvbI0R2s0sj9M87koLJTkvoSA7zcLYQMRkCpBgRW5dhepXWjjnqRA
	 85HnUnPMS1xPP83nN+TG3npOZd/po1ODHxbL9+RVPFnwtXD661DlWXQDHn1zim997Q1GE
	 7p+lDSuKh9mwJigt9yEOJMAnom3w+Bq1lLrNAvmS/jW77R68bQ7MYFRJmlVkK01lqOhAq
	 TFIpOIecGf7//6dZIOHZQ+hzJUIp9GhroJxRbd6eD3rrvKbmqHi9+K1SYH7xtdckGcjgt
	 pyIu1R+Bg+PnkbLgxk3RXJyJLo3d12p9yL9gkgCMm3uucl3UBf0ohbo8Y1meq+QWybQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=TMFAvAWDgUsBY1bF7N/DgtPLzzrueJ3JDh09u/9tcnY=;
	b=VsuFAy4qg1q2Kf9wVQYBHPpVb4bZYeHnfvFcMXrFXIDROIIPSoVoevIyvwX7aiyE9Z63
	 S8LF78JHiclFVlumARbqFyV0fQw/KiRQwrYDqrTPYe8v08wJdoIIDwQGUrpYX+ij2gPEZ
	 BfX0kbtcp08u1TFyIM20AtGrEdMyOcsaQmHPFqXj223ldBJ3QO4QHHd1moMbeGVv/H4Wt
	 ouH82Q8vlB2JVixtx9Lz+4AITJWCyknmeNs7rLbQOtGLna8XTIMiJ90aKewe3uXxUcHi7
	 FAQD3gB1fhlxcLcjhBGhtThVzJfImAdzzKMlOCdgDrsND0ReFjuMJ4Xr/dFXp7pyP6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6sQmsBF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111F9606A680
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6sQmsBF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 751BB1F01563;
	Sun, 13 Dec 2026 20:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797193027;
	bh=TMFAvAWDgUsBY1bF7N/DgtPLzzrueJ3JDh09u/9tcnY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J6sQmsBFb3lSKLKm5WwISh6Bdp+CNLmJ3qHTXi9w3vRuWKeq2GIb8f8DAWW1s4CCl
	 k5gLOlZhTUvU+ScgI7MeaoBJnbwFF22B5+LOrULJdYlmi7Ka/2FxJ5yaAPty9QiAaU
	 m5+XSkw3mExY6HOmscHrSxFRa/UpKTy+XgBuO+aZ10GeXI/QvPJZPNjQtsPRf29IWz
	 XmQmf1BQptw5MNdiQh7XASzX0B35VJ8BZfK5sW8L4dTz4CsVciv1srUlglS7MOQfvH
	 TrvdFlV4/hyEdwPqIylijdRnG2F1bn2A+iUelGecwcOnD+usF/zcxPefoRykvuStGH
	 BiXHG8sKw7sTw==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Tal Zussman <tz2294@columbia.edu>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] arm64: mte: use folios in __access_remote_tags()
Date: Sun, 13 Dec 2026 20:15:50 +0000
Message-ID: <179717335961.1222213.12628636193167651611.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261031-arm64-mte-folio-v1-0-a8bc2960d11e@columbia.edu>
References: <20261031-arm64-mte-folio-v1-0-a8bc2960d11e@columbia.edu>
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

On Sat, 31 Oct 2026 16:44:52 -0400, Tal Zussman wrote:
> The first patch converts __access_remote_tags() to use folios. This
> removes the last use of set_page_dirty_lock() in arm64. The second
> drops an is_huge_zero_folio() check from a branch the huge zero folio
> never takes.
> 

Applied to arm64 (for-next/mm), thanks!

[1/2] arm64: mte: use a folio in __access_remote_tags()
      https://git.kernel.org/arm64/c/b3620c09e13a
[2/2] arm64: mte: drop the huge zero folio check in __access_remote_tags()
      https://git.kernel.org/arm64/c/056040978a30

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
