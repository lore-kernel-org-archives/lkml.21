Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797177609;
	b=sKAWBhTugio/3Adim2iLs2gP5ly403nYWUFbSkHzZVyTwjW5gV79/orjRvE88PeY7ufL
	 lvpI4TK/dQlnLTh4k1CL+3tu3dhU/aeZ0r/iGB6G39wZqOdccHwKuDtlSuPTSbQK0bJpt
	 rkOLYcF4Wol6JJ5HEpUUc5cWBlmzIe6NypmFtvLTXEHl2Djwpv7dw7VpqDErBYG2wLkh2
	 Mq9kGXw53vpXX+3gewIeDHCF0IogjezOlHmMkhSi4x/TSTyjd8r2z4GiX+iwFujWa93FE
	 rFy9jpXNVpYJ6FWU16X8aUcQs2rjV5O44fhW8a7eexnPhA4rCh4/4iDGxf1UAtCNQaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797177609;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=4533l4gF+huwkNewMYT6RTDRK3nF0AZBfmkiONtU6Fo=;
	b=FCWWpOUCGr4hVkfTikQPKJUwIdgKjn8rBCzTUN8c83NuNP0z39Q6Pyv/Srw5lKSqxGXV
	 H9skC6fSZetYfVsQedMW7JumY3H3AfGMTiNqw1n2t2mJSDKUOX8SrJol+xiGBPa+6i9J8
	 Z3RRtNv0UDUgvJ40mvjHaVu8L/vEg1U8r+8pPALDW3dnXetzgZbe48C87vayB6mLsMidf
	 p6koZ8XnALIILGHdginipDQngCUtqyMwQtTbY4ctfbYdmraqPeB4dATexBzXCN0AzMfJS
	 Qajq5r7A2nZ01MXSnCjC5S7J0wIC3tPVK+whDuuOQbd6pnN2mN6p+VCVIoTUejV7DDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ogi5ymbB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1DE606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 16:00:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ogi5ymbB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 289471F00936;
	Sun, 13 Dec 2026 16:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797177608;
	bh=4533l4gF+huwkNewMYT6RTDRK3nF0AZBfmkiONtU6Fo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ogi5ymbBJLMXf8uX4hhYDcnvGqcMdxJ6zUBr0CPuWp+gQxtPzTGtSau71o05WPpyZ
	 m3C0PVAb1PeWa5VgRWIieh8V8Ev3pmXLIbkAh/ToMBIqVk2Q7oP5uF0gzwoS3Aqwai
	 AD8vd9pCZMHMqB/BE7SxveMJXk0ZCaAd7fP9N9I1nw5PG+kbHqlbqwlB9e63AsUsu7
	 EjqeQviY7kpk4QK8BBuC4XAgMHKovgAChRHww/weWM2oCl6+esslu85Id4v5dHBYbr
	 QUoE3r3wtodCf64CmMpz6ay/vvxWC84F5ygwXubBsScqFNPehYsMBbfcZLmQQsqSaH
	 2vamgFxAW9/6A==
Date: Sun, 13 Dec 2026 16:00:03 +0000
From: Will Deacon <will@kernel.org>
To: Thomas =?iso-8859-1?Q?Wei=DFschuh?= <thomas.weissschuh@linutronix.de>
Cc: Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64/vdso: Drop the special compat vgettimeofday.o
 handling
Message-ID: <ax7BA-HHsVfW_lWJ@willie-the-truck>
References: <20261207-vdso-arm64-build-simplification-v1-1-65146febc9d6@linutronix.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261207-vdso-arm64-build-simplification-v1-1-65146febc9d6@linutronix.de>

On Mon, Dec 07, 2026 at 10:40:42AM +0100, Thomas Weiﬂschuh wrote:
> With the removal of VDSO_CFLAGS_gettimeofday_o, the special build
> command has become become unnecessary.
> 
> Build the compat vgettimeofday.o object with the generic rules.
> 
> Signed-off-by: Thomas Weiﬂschuh <thomas.weissschuh@linutronix.de>
> ---
> Intended for the tip/timers/vdso tree.
> Follow-up to https://lore.kernel.org/lkml/20261204-vdso-generic-include-v1-2-8f4ed31bfbbd@linutronix.de/
> ---
>  arch/arm64/kernel/vdso32/Makefile | 12 +++---------
>  1 file changed, 3 insertions(+), 9 deletions(-)

Acked-by: Will Deacon <will@kernel.org>

Will
