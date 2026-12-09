Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850552;
	b=qnTJa32OzxrJMYDICO/BEl6Vx01p/JeYTWBdYr80aWy5oJUOh5SBlYEHfIXHn41bimeI
	 EJOFYca/1Ejz/i2lwp4K28l1/xL9iIu05yS9tw23osBXcV2xhyt8wOkb8kOf4B+dwwFI7
	 bcdlYXyKkzlkIUeeDOld8bGz7rjPVI3ccFDdWkge6voGNR2GPZ16/SvacszJTAxfcYIBu
	 9OWBNfvnkFS6aSAhfeLpl5oUSSOb8+eUsGwDuYar832Ic2Ia6FzdSTNXI9MlncLpizvNr
	 J5yAoH9Z2zLoA6G5gsSeHZsQNR4IWSQo9yhf6TV7xT2G3fY3zSZ8FGZcRx3zMG/Io0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850552;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=7uURJGsp2hMwOX2v9qIcapdlLQ4GRJnDQb0l5XneYOI=;
	b=WmQFxJA/wCfEZ3kbKW3febB3aWU8pH0/t3/p8ipN+27dInbB9ET6f/lDKnk043pH82e9
	 IrCPohPnBRjPh0HkrdJwlgWVKqviVHCgXuO/s9fqT16S0QpKV1fBc+zowqTFc5e2yDaER
	 N1rCkACarjzveLfvBEClyINWi+ZUxY0HBSXeTpc01o83sWPQqDSmanqZTXLAW5jtvAw2G
	 RtXZzyHGqXReqGme8EdNAfLyNr3gz/8pvVOcags/A2BGNt2K9XiClg+uwsv0BKM6x/P0g
	 gFvmCg7yGmi05/Lfx5cjnQGSuMn2+awprKhdwfzPQ5Sfnz4AS+C8Ovz7Z4xjH081RpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfEBHfWw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFFB606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:09:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfEBHfWw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 720CF1F0092B;
	Wed,  9 Dec 2026 21:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850551;
	bh=7uURJGsp2hMwOX2v9qIcapdlLQ4GRJnDQb0l5XneYOI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OfEBHfWwy+pq6XC8jjmUP4vAxTdbWTxTdDeIFFKu+6IA9UX2UNXVxmBV6dTWwXg6a
	 OWBOA87iSJQbdJzdSb+IUQt37v1BatZ2V9oVk2Zx3B5grrj53qtUqTMNPsyciK/D3h
	 EQxleVzYOgNsuzQeI5CUTb7jKqGC4hE6uzT2XBWda4ICxwJospcJpzGrOXWNQkEyJn
	 VCoWk8AEJ3vo2hfv/7M/cu95J4BV27zU9DN2cjFNlcJlpY4kyPm8QD9xJcBavj60DX
	 4o4qLfLenpdecyXbWRsB4Ur//Y8lp2o28pNIRiPvNjlN1Lf1Ky8UK0+PpaVRw3rjC1
	 +KTFRv4C2t6Cw==
Date: Wed, 9 Dec 2026 22:09:07 +0100
From: Thorsten Blum <blum@kernel.org>
To: Anthony Iliopoulos <ailiop@suse.com>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] powerpc: remove unused profile.h includes
Message-ID: <axnDc2TSuKHJhwJe@kernel.org>
References: <20260820131225.13848-1-ailiop@suse.com>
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
In-Reply-To: <20260820131225.13848-1-ailiop@suse.com>

On Thu, Aug 20, 2026 at 03:12:22PM +0200, Anthony Iliopoulos wrote:
> None of the code in these files uses declarations provided by profile.h.
> Remove the unnecessary header includes across the various files to clean
> up dependencies and reduce include bloat.
> 
> Signed-off-by: Anthony Iliopoulos <ailiop@suse.com>
> ---
>  arch/powerpc/kernel/irq.c    | 1 -
>  arch/powerpc/kernel/irq_64.c | 1 -
>  arch/powerpc/kernel/smp.c    | 1 -
>  arch/powerpc/kernel/time.c   | 1 -
>  4 files changed, 4 deletions(-)

Reviewed-by: Thorsten Blum <blum@kernel.org>
