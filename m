Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504250;
	b=IFcjPJR63Ii8jhnPuZKlgX3XEnRPxsnu5UMtVGv72PTXjiPquOgbAtPyzrnb8udaYTAf
	 6JgFwNAiFLIaTyBrRePJ6v29fjUvv3GEglISYXTnOl3a/A++Z8uZPsSV+a89IYiwYkesS
	 4keio3h+MY1qybLOUMeDuqt067yfG2DBXEUFFUTFVcIP/uMKrvBpOB1t5z1wQ/cw79r76
	 Homn0q+owq13MfPT8Qqws6yAICChuy8TBRvILJW0uPO4qEy4RrsDYFxS2NnaC8PsXZjU5
	 jpJ7bTRWQFyfDXP6xZKKvrY8NoEfNGH2IdNJzEkph0dCWwBas2BlCcet7n5c9ZBnISg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504250;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Bq+Hxp6T9OY4JkiF5CFoBSokqrE+j//h91WW8VG9k1I=;
	b=TiLVSZlHL/ystHSN1c6OfIbb4vDz1DQTzQFvaYzMEWQGzUnT1Usjziw4JjiA0jAh4S8u
	 Cpz+y7whPIvWh6H2E73mHreqWQcenUem6fnePD6nILuDMXW3FWiYHONlrGs/f0x7OTDSd
	 +N0DyNTPuF4GVn+S1BeoWXda3WPg54m2O3/DsHRkhuSsOsrBZTHmyrnBsSblzZw2W0Zl5
	 axIp1ch0Qdwc9MXcAnO65VD6QoAxOga+qXzsyRhek6gqAOXVN7ZKJsqgxJZA0FOnyjJ33
	 FAa2ELl4TUW1AO7XkAvFy7GDdugLKvp8+WNtml+C9YvNmqeJSkyegt4e0HATnOkgm3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=BVdlNtsr;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B62BD606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B62BD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=BVdlNtsr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1797504247;
	bh=cDSC8ReNOIJwVQyWvCRolpevjvFwg4TDA9q2uLZJDDg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=BVdlNtsrLA4eAdZcV8OHGdTMviDdd+ZTBCrvXC/KUc1CZd6Fw8P8nP/tHrzZmYgdo
	 kYdAxfZiVOYvs90+bMdm5PBRS+dBVJxA6Axero7tSJY5TJFk58+64Ma4H1u7+QyroW
	 oEmnWSorRAKbdsSTx0UmcDpw5oCnQZtT4V6DB+j0=
Date: Thu, 17 Dec 2026 11:44:06 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: Daniel Palmer <daniel@0x0f.com>
Cc: w@1wt.eu, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tools/nolibc: Add a subsection for the crt code
Message-ID: <df76f2bd-dbb8-4932-9374-67cecade2509@message-id.t-8ch.de>
References: <20261217100815.4117519-1-daniel@0x0f.com>
 <CAFr9PXkG1-WYtOEYAaWx1kXPxVL1wJfeJ2BOp6Nbkb1d7uqO3A@mail.gmail.com>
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
In-Reply-To: <CAFr9PXkG1-WYtOEYAaWx1kXPxVL1wJfeJ2BOp6Nbkb1d7uqO3A@mail.gmail.com>

On 2026-12-17 19:33:46+0900, Daniel Palmer wrote:
> On Thu, 17 Dec 2026 at 19:08, Daniel Palmer <daniel@0x0f.com> wrote:
> >
> > Sorry for the delay on the follow up for this. I keep going back
> > and checking if this is actually right or not and not actually sending it.
> >
> > This is a little spin on Thomas' idea to put the entry point and
> > _start_c() into .text.sorted. From what I can tell we only need
> > the "put it in a section" part and not the sorted part.
> 
> sashiko says to do the sorted part :).

I was about to ask the same thing :-)

> https://sashiko.dev/#/patchset/20261217100815.4117519-1-daniel%400x0f.com

Also:

> diff --git a/tools/include/nolibc/compiler.h b/tools/include/nolibc/compiler.h
> index 375c45ce81c8..849d42f40982 100644
> --- a/tools/include/nolibc/compiler.h
> +++ b/tools/include/nolibc/compiler.h
> @@ -21,11 +21,19 @@
>  #define __nolibc_aligned(alignment) __attribute__((aligned(alignment)))
>  #define __nolibc_aligned_as(type) __nolibc_aligned(__alignof__(type))
> 
> +/*
> + * This is a special section for entry code so that arch specific entry
> + * is always placed next to _start_c().
> + */
> +#define __nolibc_entry_section ".text.nolibc_entry"
> +#define __nolibc_entry __attribute__((section(__nolibc_entry_section)))

We don't need both macros. This should be enough for all users:

#define __nolibc_entry_section __attribute__((section(...)))

> diff --git a/tools/include/nolibc/crt.h b/tools/include/nolibc/crt.h
> index 714256228914..fd185cd875a8 100644
> --- a/tools/include/nolibc/crt.h
> +++ b/tools/include/nolibc/crt.h
> @@ -50,7 +50,7 @@ char *__nolibc_program_invocation_short_name(char *long_name)
>  }
>  #endif /* NOLIBC_IGNORE_ERRNO */
> 
> -void _start_c(long *sp);
> +void _start_c(long *sp) __nolibc_entry;
>  __attribute__((weak,used)) __nolibc_no_sanitize_undefined __nolibc_no_stack_protector
>  void _start_c(long *sp)
>  {

Can we put the __nolibc_entry on the definition instead of the
declaration for consistency?


 Thomas
