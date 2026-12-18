Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797622311;
	b=IgbPb1pStkvIJn2ffuYAEHsLmkBYn1GCSepeai2A1MJQhnIMVv2ozkZ2RZJsy5vTsgaO
	 eIjM0rqrz3yhTervmC9akREe8PjkEasvCddIUD2SqGoykTK0V1Cm2D5/5eixuVU8fvgkk
	 Wwd7QFQgQ8znUMgb9sdbDbG3uuDU/IdPnHdlViCqXz/p1Wghewun/Vq2/cf8HbERaZ2NX
	 nQxfpz6VRohW9Bc5ITs8ViJWRsWDN1a3jt2B7ZofjJBaTZNQdESBy/CyA17i6C9Sjc0x7
	 o8ioxE1jpJpvh4ZOf09FZaGfYimVJHZGJrMgV93XjTv14jwNBiH9NrdLXmG8dOpOwtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797622311;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=SU/oQyOhyK3d+PHEN0QMBd0cizuRUtiVLS4ykjMG1Og=;
	b=UdtRkkYOGMwY2aWNAAu5T31QdQ+vsLgpKIiuJYMkdyJf51Uitwx2Axe879GBlpZDdatS
	 XXxa+dM3LduFacRwq6hgolmJqgmXwTLSWuenjSTxMDcygPJTbEbW0PgZwtB7RogNdG5DA
	 LmcD36Wzbn8W3xrYrw/wqmNE+8oxdI21sH5QPa3dSYSUczR5+qHSvwt+utKkPGtxPjZ/f
	 iQJRtljIE+QgeNGzb2rA3/ZrF0iK34xNtEUonL+skXSkfTWtvncrvlZ2ZP5KUOzNVAhZH
	 4dMi756PHamUCwf7ls+g8+TYtLWZulRM77bpDjz5d7X7bQxLGNqAtpYUMmDheVgNZ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXrUISIH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157FD606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 19:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IXrUISIH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E619E1F031C3;
	Fri, 18 Dec 2026 19:31:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797622310;
	bh=SU/oQyOhyK3d+PHEN0QMBd0cizuRUtiVLS4ykjMG1Og=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=IXrUISIH66cX39SfQ7nemCxY2+clgpr07qikj+lVyH2/lLk4YDewrV//sr1skIPe0
	 mMQ8N8l8pjDWgAFXUN2ha4Nj9+HAa9ORoWO0+3RdnOERuR1DbCuHSn8j464H7qSPWs
	 gZ/0tm+o9ayyAwFaYwCEpsW4LLoG1DKIHGHNfSYoCJJJ2B3ePEr/aFpt0dcxY3by66
	 XxFC8EpCDbHc/Y/C8tOo6OuKE2DynunKKzlXnVIj27eTAWmybZ6flmOOLMWprdLhmt
	 vub0/z64y5ichdNeydqKlRFpxWiJnL/FBwzJaXSneqnX5/7/a/QVDNmU4bKdqU7PsC
	 b0X9F0qPWLZnw==
Date: Fri, 18 Dec 2026 11:31:50 -0800
From: Kees Cook <kees@kernel.org>
To: Raul E Rangel <rrangel@chromium.org>
Cc: Tony Luck <tony.luck@intel.com>,
	"Guilherme G . Piccoli" <gpiccoli@igalia.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] pstore/ram: Fix error-pointer cleanup and region
 bounds check wrap
Message-ID: <1797489673.d383a71ab1149b26@kernel.org>
References: <20261118223746.2251358-1-rrangel@chromium.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261118223746.2251358-1-rrangel@chromium.org>

On Wed, Nov 18, 2026 at 03:37:44PM -0700, Raul E Rangel wrote:
>   1. Clear *prz when persistent_ram_new() returns an ERR_PTR in
>      ramoops_init_prz() so the fail_init teardown path does not pass an
>      error pointer to persistent_ram_free().

Sorry for the slow reply! Andrea Parri got there first: this one is in
mainline already, as commit 70fec428c8452 ("pstore: don't leave an ERR_PTR
in the ramoops zone pointer").

>   2. Check remaining region space ahead of the record_size division in
>      ramoops_init_przs(), and subtract from cxt->size instead of adding
>      to *paddr [...]

This one still applies and looks right to me, so I'm going to take it.

Thanks!

-Kees

-- 
Kees Cook
