Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796952292;
	b=glo9Mawvy4Zle9gN/2K4+oQH99+KpDaDagJxMJbQwSp+xnAo3UtgIHGcALCJHsRuym67
	 S8fH7Uzh/lEcB04liikBq52nvywS6pH0xfzD3uGME0V6479RlBKOR+FwYtpxgd2p2Qj7G
	 U/oXV4cWspi/AZioCH3twtBvpaazIWFI8HrbahjSfr54AQuiOtG9n919u28DdLxY+jrS3
	 galk84eYvYo7iP/ohG9R+sbRVbqKCLxDwSfGwxTRHd21Mxgbc9XIOYw7Wbm+Hv4eF6cLh
	 qvnzc/2wnnCjcIxTRJqftXqUQ3qlHCuTkYZwLaO5SDAMDNPNrGCGy9SDc91eUxIwRBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796952292;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=1dughUo8xt+Sx9rMLwCBNoDwB5MWug+c5UVO/Q1WXXU=;
	b=YkzvmEJ7plfYlzclTUHZN+Uxw2s37XTfR8/udaTnjgmbL4rfRqxhiuVog+p+EZkHMlfL
	 vmBtdkDkLrMCf2El21tGnLHcy7TmZ+yP/MWYrBbS2L1zmFgQNWjmSwW/TnIr48YeIaKPX
	 1qIh4vAlGnSjJSs9ZX4BotQFUmD5YPJmXVyJ/GwSZdye9e8pHuBd44pxLg5bFTyjh6Ofv
	 PpVzZK5YUBHh/SriLCusG8m3qLO/BQ5rit/JKP4LFby83SQKjgYdHqdT7cW6jT26HMtCP
	 59D2yix4EMcAl5Sg9Etozxt1nIL/2WRHnjPpL364YyiGJXM9Pd0oJzJXnK/kjHYLr3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="N/22vyR2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6636F606A331
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 01:24:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N/22vyR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0711F00A06;
	Fri, 11 Dec 2026 01:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796952292;
	bh=1dughUo8xt+Sx9rMLwCBNoDwB5MWug+c5UVO/Q1WXXU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=N/22vyR2UtuDJT29mgU2db5E0TtdeZkTiCNAdCeHOYMzHNFtrohTtDjI0bpJp3Cp8
	 4uj99IXDCWrWRDkr/hNVvMODu/X5NiQewRS9RVRZrt/GJp1gPMRdi1HbHrQXW8ASuq
	 dk68N6yGXPSF2cd4aCdhVGKe7dlgam/zsaV6AZmjSacECbdlbJ9pr+qszAp7MkQmvB
	 +Dmv05yqj6FR/G/md87AOEBa1iQVt7vuf6e1PQ/teGZHi6Ii1PioQqbhWYBnthlYb7
	 qz/FSibU4iePublkKkJWdZWt+yfW6syyuPYSiPaCSWjNuyDrvSRSZ6xMJnW6G4MoDn
	 dMN2+AVhk1B1Q==
Date: Thu, 10 Dec 2026 18:24:50 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Karl Mehltretter <kmehltretter@gmail.com>
cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
    Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
    Aleksa Paunovic <aleksa.paunovic@htecgroup.com>, 
    Djordje Todorovic <djordje.todorovic@htecgroup.com>, 
    Michael Neuling <mikey@neuling.org>, 
    Raj Vishwanathan4 <rvishwanathan@mips.com>, 
    Aleksandar Rikalo <arikalo@gmail.com>, linux-riscv@lists.infradead.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] riscv: errata: mips: Skip vendor extension lookup during
 early alternatives
In-Reply-To: <20261119024310.37980-1-kmehltretter@gmail.com>
Message-ID: <aa2fa7fc-41b2-cfd5-6656-688e10bcba0a@kernel.org>
References: <20261119024310.37980-1-kmehltretter@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Thu, 19 Nov 2026, Karl Mehltretter wrote:

> When an enabled erratum selects RISCV_ALTERNATIVE_EARLY,
> apply_early_boot_alternatives() calls the MIPS errata callback from
> setup_vm() with the MMU disabled. Each enabled P8700 probe calls
> riscv_isa_vendor_extension_available() before rejecting
> RISCV_ALTERNATIVES_EARLY_BOOT, although neither workaround is applied in
> that stage.
> 
> KASAN instrumentation in __riscv_isa_vendor_extension_available() reads
> shadow memory with satp=0. On QEMU's mips-p8700 model and on a Boston
> board with a MIPS P8700 CPU under KASAN_INLINE, this faults during early
> boot before console output starts.
> 
> Move the existing early-stage rejection before the extension lookup in both
> probes. All later stages retain their existing lookup and patch selection.
> 
> Fixes: 0b0ca959d206 ("riscv: errata: Fix the PAUSE Opcode for MIPS P8700")
> Fixes: 2cf0b2992203 ("riscv: Add ERRATA_MIPS_P8700_WFI to replace WFI with mips.pause")
> Tested-by: Aleksa Paunovic <aleksa.paunovic@htecgroup.com>
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>

Thanks, queued for v7.5.


- Paul

